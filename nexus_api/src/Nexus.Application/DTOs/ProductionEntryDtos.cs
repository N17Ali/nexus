namespace Nexus.Application.DTOs;


using System.ComponentModel.DataAnnotations;

public record ProductionEntryDto(int Id, int SiteId, string SiteName, int Year, int Month, decimal Production, decimal ProductionPlan, decimal Feed, decimal FeedPlan, DateTime CreatedAt, DateTime UpdatedAt);
public record CreateProductionEntryRequest([Required] int SiteId, [Required] int Year, [Required] int Month, [Required] decimal Production, [Required] decimal ProductionPlan, [Required] decimal Feed, [Required] decimal FeedPlan);
public record UpdateProductionEntryRequest([Required] int Id, int? SiteId, int? Year, int? Month, decimal? Production, decimal? ProductionPlan, decimal? Feed, decimal? FeedPlan);