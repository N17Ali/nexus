using System.IdentityModel.Tokens.Jwt;
using System.Security.Claims;
using System.Text;
using Microsoft.AspNetCore.Identity;
using Microsoft.AspNetCore.Mvc;
using Microsoft.IdentityModel.Tokens;
using Nexus.Application.DTOs;
using Nexus.Domain.Entities;

namespace Nexus.Api.Endpoints;

public static class AuthEndpoints
{
    public static void MapAuthEndpoints(this IEndpointRouteBuilder app)
    {
        var group = app.MapGroup("/api/auth").WithTags("Auth");

        group.MapPost("/login", async (
            [FromBody] LoginDto loginDto,
            UserManager<ApplicationUser> userManager,
            RoleManager<IdentityRole> roleManager,
            IConfiguration configuration) =>
        {
            var user = await userManager.FindByNameAsync(loginDto.UserName);
            if (user is null || !await userManager.CheckPasswordAsync(user, loginDto.Password))
            {
                return Results.Problem("Invalid credentials", statusCode: 401);
            }

            // Fetch claims directly on the user
            var userClaims = await userManager.GetClaimsAsync(user);
            // Fetch the user's roles
            var roles = await userManager.GetRolesAsync(user);

            var claims = new List<Claim>
            {
                new(ClaimTypes.NameIdentifier, user.Id),
                new(ClaimTypes.Name, user.UserName!),
            };

            // Add direct user claims
            claims.AddRange(userClaims);
            // Add role names
            claims.AddRange(roles.Select(role => new Claim(ClaimTypes.Role, role)));

            foreach (var roleName in roles)
            {
                var role = await roleManager.FindByNameAsync(roleName);
                if (role != null)
                {
                    var roleClaims = await roleManager.GetClaimsAsync(role);
                    claims.AddRange(roleClaims);
                }
            }

            var jwtKey = configuration["JWTSETTINGS:SECRETKEY"];
            if (string.IsNullOrEmpty(jwtKey))
            {
                throw new InvalidOperationException("JWT Key is not configured.");
            }

            var key = new SymmetricSecurityKey(Encoding.UTF8.GetBytes(jwtKey));
            var creds = new SigningCredentials(key, SecurityAlgorithms.HmacSha256);

            var token = new JwtSecurityToken(
                issuer: configuration["JWTSETTINGS:Issuer"],
                audience: configuration["JWTSETTINGS:Audience"],
                claims: claims,
                expires: DateTime.UtcNow.AddHours(1),
                signingCredentials: creds
            );

            var tokenHandler = new JwtSecurityTokenHandler();
            return Results.Ok(new
            {
                accessToken = tokenHandler.WriteToken(token)
            });
        });
    }
}