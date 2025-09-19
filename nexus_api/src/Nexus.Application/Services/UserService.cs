using System.Security.Claims;
using AutoMapper;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Nexus.Application.DTOs;
using Nexus.Domain.Entities;

namespace Nexus.Application.Services;

public class UserService(UserManager<ApplicationUser> userManager, RoleManager<IdentityRole> roleManager, IMapper mapper)
{
    public async Task<(bool Success, string UserId, IEnumerable<string> Errors)> CreateUserAsync(CreateUserDto dto)
    {
        var user = mapper.Map<ApplicationUser>(dto);
        var result = await userManager.CreateAsync(user, dto.Password);
        if (!result.Succeeded) return (false, string.Empty, result.Errors.Select(e => e.Description));

        await UpdateUserPermissionsInternalAsync(user, dto.Permissions);
        return (true, user.Id, Enumerable.Empty<string>());
    }

    public async Task<IEnumerable<UserDto>> GetAllUsersAsync()
    {
        var users = await userManager.Users.ToListAsync();
        var userDtos = new List<UserDto>();
        foreach (var user in users)
        {
            var userDto = mapper.Map<UserDto>(user);
            userDto.Permissions = await GetUserPermissionsAsync(user);
            userDto.IsActive = user.LockoutEnd == null || user.LockoutEnd <= DateTimeOffset.UtcNow;
            userDtos.Add(userDto);
        }
        return userDtos;
    }

    public async Task<UserDto?> GetUserByIdAsync(string userId)
    {
        var user = await userManager.FindByIdAsync(userId);
        if (user == null) return null;

        var userDto = mapper.Map<UserDto>(user);
        userDto.Permissions = await GetUserPermissionsAsync(user);
        userDto.IsActive = user.LockoutEnd == null || user.LockoutEnd <= DateTimeOffset.UtcNow;
        return userDto;
    }

    public async Task<(bool Success, IEnumerable<string> Errors)>
    UpdateUserAsync(string userId, UpdateUserDto dto)
    {
        var user = await userManager.FindByIdAsync(userId);
        if (user is null)
            return (false, new[] { "User not found." });

        var errs = new List<IdentityError>();
        bool isAdmin = await userManager.IsInRoleAsync(user, "Admin");

        // --- Security Checks for Admin ---
        if (isAdmin)
        {
            if (dto.Permissions is { Count: > 0 })
                return (false, new[] { "Cannot modify permissions for the primary admin user." });
            if (dto.IsActive == false)
                return (false, new[] { "Cannot deactivate the primary admin user." });
        }

        // ─── Password update (allowed for everyone) ───
        if (!string.IsNullOrWhiteSpace(dto.Password))
        {
            var pwResult = await ChangeUserPasswordInternalAsync(user, dto.Password);
            if (!pwResult.Succeeded) errs.AddRange(pwResult.Errors);
        }

        // ─── Permissions update (skip completely for admin) ───
        if (!isAdmin && dto.Permissions is not null)
        {
            var permResult = await UpdateUserPermissionsInternalAsync(user, dto.Permissions);
            if (!permResult.Succeeded) errs.AddRange(permResult.Errors);
        }

        // --- Active/Deactivate User ---
        if (dto.IsActive.HasValue)
        {
            var activeResult = await SetUserActiveStatus(user, dto.IsActive.Value);
            if (!activeResult.Succeeded) errs.AddRange(activeResult.Errors);
        }

        return (errs.Count == 0, errs.Select(e => e.Description));
    }

    private async Task<IdentityResult> SetUserActiveStatus(ApplicationUser user, bool isActive)
    {
        DateTimeOffset? lockoutEnd = isActive == false ? DateTimeOffset.MaxValue : null;
        return await userManager.SetLockoutEndDateAsync(user, lockoutEnd);
    }

    private async Task<IdentityResult> ChangeUserPasswordInternalAsync(ApplicationUser user, string newPassword)
    {
        var token = await userManager.GeneratePasswordResetTokenAsync(user);
        return await userManager.ResetPasswordAsync(user, token, newPassword);
    }

    private async Task<IdentityResult> UpdateUserPermissionsInternalAsync(ApplicationUser user, List<string> newPermissions)
    {
        // Get the user's current direct permission claims
        var currentClaims = await userManager.GetClaimsAsync(user);
        var currentPermissionClaims = currentClaims.Where(c => c.Type == "Permission").ToList();
        var currentPermissionsSet = currentPermissionClaims.Select(c => c.Value).ToHashSet();

        // Sanitize and validate the incoming new permissions into a set for efficient comparison.
        var newPermissionsSet = newPermissions
            .Where(p => !string.IsNullOrEmpty(p) && Permissions.AllPermissions.Contains(p))
            .ToHashSet();

        // If the set of permissions hasn't changed, there's nothing to do.
        if (currentPermissionsSet.SetEquals(newPermissionsSet))
        {
            return IdentityResult.Success;
        }

        // Remove the old permissions
        if (currentPermissionClaims.Count != 0)
        {
            var removeResult = await userManager.RemoveClaimsAsync(user, currentPermissionClaims);
            if (!removeResult.Succeeded) return removeResult;
        }

        // Add the new valid permissions
        if (newPermissionsSet.Count != 0)
        {
            var claimsToAdd = newPermissionsSet.Select(p => new Claim("Permission", p));
            var addResult = await userManager.AddClaimsAsync(user, claimsToAdd);
            if (!addResult.Succeeded) return addResult;
        }

        return IdentityResult.Success;
    }

    private async Task<IEnumerable<string>> GetUserPermissionsAsync(ApplicationUser user)
    {
        var userClaims = await userManager.GetClaimsAsync(user);
        var roles = await userManager.GetRolesAsync(user);
        var allClaims = new List<Claim>(userClaims);

        foreach (var roleName in roles)
        {
            var role = await roleManager.FindByNameAsync(roleName);
            if (role != null)
            {
                var roleClaims = await roleManager.GetClaimsAsync(role);
                allClaims.AddRange(roleClaims);
            }
        }

        return allClaims
            .Where(c => c.Type == "Permission")
            .Select(c => c.Value)
            .Distinct();
    }
}