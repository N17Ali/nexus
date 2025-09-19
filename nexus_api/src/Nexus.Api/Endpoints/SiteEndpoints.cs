namespace Nexus.Api.Endpoints;

using Microsoft.AspNetCore.Mvc;
using MiniValidation;
using Nexus.Application.DTOs;
using Nexus.Application.Services;
using Nexus.Domain.Entities;

public static class SiteEndpoints
{
    public static void MapSiteEndpoints(this WebApplication app)
    {
        var group = app.MapGroup("/api/sites").WithTags("Sites").WithOpenApi();

        group.MapGet("/", async ([FromServices] SiteService service) => Results.Ok(await service.GetAllSitesAsync())).RequireAuthorization(Permissions.ViewSites);

        group.MapGet("/{id:int}", async ([FromServices] SiteService service, int id) =>
        {
            var site = await service.GetSiteByIdAsync(id);
            return site is not null ? Results.Ok(site) : Results.NotFound();
        }).WithName("GetSiteById").RequireAuthorization(Permissions.ViewSites);

        group.MapPost("/", async ([FromServices] SiteService service, [FromBody] CreateSiteRequest request) =>
        {
            if (!MiniValidator.TryValidate(request, out var errors))
            {
                var detail = string.Join(" ", errors.SelectMany(err => err.Value));
                return Results.Problem(statusCode: StatusCodes.Status400BadRequest, title: "Validation Error", detail: detail);
            }

            var newSiteDto = await service.CreateSiteAsync(request);
            return Results.CreatedAtRoute("GetSiteById", new { id = newSiteDto.Id }, newSiteDto);
        }).WithName("CreateSite").RequireAuthorization(Permissions.ManageSites);

        group.MapPut("/{id:int}", async ([FromServices] SiteService service, int id, [FromBody] UpdateSiteRequest request) =>
        {
            if (id != request.Id)
            {
                return Results.Problem(
                    statusCode: StatusCodes.Status400BadRequest,
                    title: "Bad Request",
                    detail: "ID in the request URL must match the ID in the request body."
                );
            }

            if (!MiniValidator.TryValidate(request, out var errors))
            {
                var detail = string.Join(" ", errors.SelectMany(err => err.Value));
                return Results.Problem(statusCode: StatusCodes.Status400BadRequest, title: "Validation Error", detail: detail);
            }

            await service.UpdateSiteAsync(id, request);
            return Results.NoContent();
        }).WithName("UpdateSite").RequireAuthorization(Permissions.ManageSites);
    }
}