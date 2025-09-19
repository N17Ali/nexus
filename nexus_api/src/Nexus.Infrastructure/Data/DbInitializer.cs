using System.Security.Claims;
using Microsoft.AspNetCore.Identity;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Logging;
using Nexus.Domain.Entities;

namespace Nexus.Infrastructure.Data;

public static class DbInitializer
{
    public static async Task InitializeAsync(IServiceProvider services, IConfiguration configuration)
    {
        var logger = services.GetRequiredService<ILogger<ApplicationDbContext>>();
        // var context = services.GetRequiredService<ApplicationDbContext>();
        var userManager = services.GetRequiredService<UserManager<ApplicationUser>>();
        var roleManager = services.GetRequiredService<RoleManager<IdentityRole>>();

        try
        {
            // // Apply any pending migrations
            // if ((await context.Database.GetPendingMigrationsAsync()).Any())
            // {
            //     await context.Database.MigrateAsync();
            //     logger.LogInformation("Applied database migrations.");
            // }

            // Seed roles and permissions
            await SeedRolesAsync(roleManager, logger);

            // Seed the admin user
            await SeedAdminUserAsync(userManager, roleManager, logger, configuration);
        }
        catch (Exception ex)
        {
            logger.LogError(ex, "An error occurred while initializing the database.");
            throw;
        }
    }

    private static async Task SeedRolesAsync(RoleManager<IdentityRole> roleManager, ILogger logger)
    {
        const string adminRoleName = "Admin";
        if (!await roleManager.RoleExistsAsync(adminRoleName))
        {
            var adminRole = new IdentityRole(adminRoleName);
            await roleManager.CreateAsync(adminRole);
            logger.LogInformation("'{roleName}' role created.", adminRoleName);

            // Grant all permissions to the Admin role
            foreach (var permission in Permissions.AllPermissions)
            {
                var claim = new Claim("Permission", permission);
                await roleManager.AddClaimAsync(adminRole, claim);
            }
            logger.LogInformation("All permissions granted to '{roleName}' role.", adminRoleName);
        }
    }

    private static async Task SeedAdminUserAsync(UserManager<ApplicationUser> userManager, RoleManager<IdentityRole> roleManager, ILogger logger, IConfiguration configuration)
    {
        const string adminUserName = "admin";
        string adminPassword = configuration["SEED_ADMIN_PASSWORD"] ?? throw new InvalidOperationException("SEED_ADMIN_PASSWORD is not set in configuration.");

        // Find user by UserName instead of Email
        if (await userManager.FindByNameAsync(adminUserName) == null)
        {
            var adminUser = new ApplicationUser
            {
                UserName = adminUserName,
                EmailConfirmed = true
            };

            var result = await userManager.CreateAsync(adminUser, adminPassword);

            if (result.Succeeded)
            {
                await userManager.AddToRoleAsync(adminUser, "Admin");
                logger.LogInformation("Admin user created and assigned to Admin role.");
            }
            else
            {
                logger.LogError("Failed to create admin user: {errors}", string.Join(", ", result.Errors.Select(e => e.Description)));
            }
        }
    }
}