namespace Nexus.Api.Endpoints;

using Microsoft.AspNetCore.Mvc;
using MiniValidation;
using Nexus.Application.DTOs;
using Nexus.Application.Services;
using Nexus.Domain.Entities;

public static class ProductionEntryEndpoints
{
    public static void MapProductionEntryEndpoints(this WebApplication app)
    {
        var group = app.MapGroup("/api/production-entries").WithTags("ProductionEntries").WithOpenApi();

        group.MapGet("/", async ([AsParameters] RequestParams requestParams, [FromServices] ProductionEntryService service) =>
        Results.Ok(await service.GetAllPagedAsync(requestParams)))
        .WithName("GetAllPageProductionEntries")
        .RequireAuthorization(Permissions.ViewProduction);

        group.MapGet("/{id:int}", async ([FromServices] ProductionEntryService service, int id) =>
        {
            var entry = await service.GetByIdAsync(id);
            return Results.Ok(entry);
        })
        .WithName("GetProductionEntryById")
        .RequireAuthorization(Permissions.ViewProduction);

        group.MapPost("/", async ([FromServices] ProductionEntryService service, [FromBody] CreateProductionEntryRequest request) =>
        {
            if (!MiniValidator.TryValidate(request, out var errors))
            {
                var detail = string.Join(" ", errors.SelectMany(err => err.Value));
                return Results.Problem(statusCode: StatusCodes.Status400BadRequest, title: "Validation Error", detail: detail);
            }

            var newEntryDto = await service.CreateEntryAsync(request);
            return Results.CreatedAtRoute("GetProductionEntryById", new { id = newEntryDto.Id }, newEntryDto);
        })
        .WithName("CreateProductionEntry")
        .RequireAuthorization(Permissions.ManageProduction);

        group.MapPut("/{id:int}", async ([FromServices] ProductionEntryService service, int id, [FromBody] UpdateProductionEntryRequest request) =>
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

            await service.UpdateEntryAsync(id, request);
            return Results.NoContent();
        })
        .WithName("UpdateProductionEntry")
        .RequireAuthorization(Permissions.ManageProduction);

        group.MapDelete("/{id:int}", async ([FromServices] ProductionEntryService service, int id) =>
        {
            await service.DeleteEntryAsync(id);
            Results.NoContent();
        })
        .WithName("DeleteProductionEntry")
        .RequireAuthorization(Permissions.ManageProduction);
    }
}