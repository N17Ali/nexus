
using System.ComponentModel.DataAnnotations;

namespace Nexus.Application.DTOs;

public record UpdateUserDto(string? Password, List<string>? Permissions, bool? IsActive);