
namespace Nexus.Application.DTOs;

public record PaginatedResponseDto<T>
{
    public IEnumerable<T> Data { get; init; } = [];

    public PaginationMetadata Meta { get; init; } = new PaginationMetadata();
}

public record PaginationMetadata
{
    public int TotalItems { get; init; }
    public int TotalPages { get; init; }
    public int CurrentPage { get; init; }
    public int PageSize { get; init; }
}