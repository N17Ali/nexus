namespace Nexus.Api.Middleware;

using Microsoft.AspNetCore.Diagnostics;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Microsoft.Data.SqlClient;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using Nexus.Application.Exceptions;
using System;
using System.Net;
using System.Threading;
using System.Threading.Tasks;

public class GlobalExceptionHandler(ILogger<GlobalExceptionHandler> logger) : IExceptionHandler
{
    private readonly ILogger<GlobalExceptionHandler> _logger = logger;

    public async ValueTask<bool> TryHandleAsync(
        HttpContext httpContext,
        Exception exception,
        CancellationToken cancellationToken)
    {
        _logger.LogError(exception, "An unhandled exception has occurred: {Message}", exception.Message);

        var problemDetails = CreateProblemDetails(exception, httpContext);

        httpContext.Response.StatusCode = problemDetails.Status ?? (int)HttpStatusCode.InternalServerError;

        await httpContext.Response.WriteAsJsonAsync(problemDetails, cancellationToken);

        return true;
    }

    private static ProblemDetails CreateProblemDetails(Exception exception, HttpContext httpContext)
    {
        var problemDetails = new ProblemDetails
        {
            Status = (int)HttpStatusCode.InternalServerError,
            Title = "An internal server error has occurred.",
            Detail = "Please try again later.",
            Type = "https://tools.ietf.org/html/rfc7231#section-6.6.1",
        };

        problemDetails.Extensions["traceId"] = httpContext.TraceIdentifier;

        switch (exception)
        {
            case NotFoundException notFoundException:
                problemDetails.Status = (int)HttpStatusCode.NotFound;
                problemDetails.Title = "Resource Not Found";
                problemDetails.Detail = notFoundException.Message;
                problemDetails.Type = "https://tools.ietf.org/html/rfc7231#section-6.5.4";
                break;

            case DbUpdateException dbUpdateException when dbUpdateException.InnerException is SqlException sqlException:
                problemDetails.Title = "Database Update Error";
                switch (sqlException.Number)
                {
                    case 2627: // Unique key violation
                    case 2601: // Unique index violation
                        problemDetails.Status = (int)HttpStatusCode.Conflict;
                        problemDetails.Detail = "A record with the same unique value already exists.";
                        problemDetails.Type = "https://tools.ietf.org/html/rfc7231#section-6.5.8";
                        break;
                    case 547: // Foreign key constraint violation
                        problemDetails.Status = (int)HttpStatusCode.BadRequest;
                        problemDetails.Detail = "The operation failed because a related record does not exist or is in use.";
                        problemDetails.Type = "https://tools.ietf.org/html/rfc7231#section-6.5.2";
                        break;
                    default:
                        problemDetails.Detail = "A database error occurred during the update operation.";
                        problemDetails.Type = "https://tools.ietf.org/html/rfc7231#section-6.6.1";
                        break;
                }
                break;

            case ArgumentException argumentException:
                problemDetails.Status = (int)HttpStatusCode.BadRequest;
                problemDetails.Title = "Invalid Argument";
                problemDetails.Detail = argumentException.Message;
                problemDetails.Type = "https://tools.ietf.org/html/rfc7231#section-6.5.1";
                break;

            default:
                break;
        }

        return problemDetails;
    }
}