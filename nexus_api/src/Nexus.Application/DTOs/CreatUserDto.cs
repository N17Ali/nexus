using System.ComponentModel.DataAnnotations;

namespace Nexus.Application.DTOs;

public record CreateUserDto(
    [Required] string UserName,
    [Required] string Password,
    [Required] List<string> Permissions
);