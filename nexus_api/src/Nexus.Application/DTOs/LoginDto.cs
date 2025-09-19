using System.ComponentModel.DataAnnotations;

namespace Nexus.Application.DTOs;

public record LoginDto([Required] string UserName, [Required] string Password);