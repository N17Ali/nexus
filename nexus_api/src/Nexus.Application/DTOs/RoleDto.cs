namespace Nexus.Application.DTOs;

public record RoleDto(int Id, string Name, IEnumerable<string> Permissions);