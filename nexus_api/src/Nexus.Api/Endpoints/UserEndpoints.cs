using Microsoft.AspNetCore.Mvc;
using Nexus.Application.DTOs;
using Nexus.Application.Services;
using Nexus.Domain.Entities;

namespace Nexus.Api.Endpoints;

public static class UserEndpoints
{
    public static void MapUserEndpoints(this IEndpointRouteBuilder app)
    {
        var group = app.MapGroup("/api/users").WithTags("Users");

        // GET all users
        group.MapGet("/", async (UserService userService) => Results.Ok(await userService.GetAllUsersAsync()))
            .RequireAuthorization(Permissions.ViewUsers);

        // POST to create a new user
        group.MapPost("/", async ([FromBody] CreateUserDto userDto, UserService userService) =>
        {
            var (success, userId, errors) = await userService.CreateUserAsync(userDto);
            if (!success) return Results.ValidationProblem(new Dictionary<string, string[]> { { "Errors", errors.ToArray() } });
            return Results.Created($"/api/users/{userId}", new { UserId = userId });
        }).RequireAuthorization(Permissions.ManageUsers);

        // GET all possible permissions
        group.MapGet("/permissions", () => Results.Ok(Permissions.AllPermissions))
            .RequireAuthorization(Permissions.ViewRoles);

        // GET a single user's details
        group.MapGet("/{userId}", async (string userId, UserService userService) =>
        {
            var user = await userService.GetUserByIdAsync(userId);
            return user is not null ? Results.Ok(user) : Results.NotFound();
        }).RequireAuthorization(Permissions.ViewUsers);

        group.MapPut("/{userId}", async (string userId, [FromBody] UpdateUserDto dto, UserService userService) =>
        {
            var (success, errors) = await userService.UpdateUserAsync(userId, dto);
            if (!success) return Results.Problem(string.Join(", ", errors));
            return Results.NoContent();
        }).RequireAuthorization(Permissions.ManageUsers);
    }
}