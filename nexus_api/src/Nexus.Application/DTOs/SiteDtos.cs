namespace Nexus.Application.DTOs;


using System.ComponentModel.DataAnnotations;

public record SiteDto(int Id, string Name, DateTime CreatedAt, DateTime UpdatedAt);
public record CreateSiteRequest([Required, StringLength(100)] string Name);
public record UpdateSiteRequest([Required] int Id, [Required, StringLength(100)] string Name);