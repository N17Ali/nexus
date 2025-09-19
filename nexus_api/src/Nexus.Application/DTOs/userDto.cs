namespace Nexus.Application.DTOs;

public record UserDto
{
    public string Id { get; init; } = string.Empty;
    public string UserName { get; init; } = string.Empty;
    public IEnumerable<string> Permissions { get; set; } = [];
    public bool IsActive { get; set; }
}