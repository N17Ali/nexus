namespace Nexus.Domain.Entities;

public class ProductionEntry : BaseEntity
{
    private ProductionEntry() { }
    private ProductionEntry(int siteId, int year, int month, decimal production, decimal productionPlan, decimal feed, decimal feedPlan)
    {
        if (siteId <= 0) throw new ArgumentOutOfRangeException(nameof(siteId), "Site ID must be positive.");
        if (year < 1300 || year > 1499) throw new ArgumentOutOfRangeException(nameof(year), "Year is out of valid range.");
        if (month < 1 || month > 12) throw new ArgumentOutOfRangeException(nameof(month), "Month is out of valid range.");
        SiteId = siteId;
        Year = year;
        Month = month;
        Production = production;
        ProductionPlan = productionPlan;
        Feed = feed;
        FeedPlan = feedPlan;
    }
    public int SiteId { get; private set; }
    public Site Site { get; private set; } = null!;
    public int Year { get; private set; }
    public int Month { get; private set; }
    public decimal Production { get; private set; }
    public decimal ProductionPlan { get; private set; }
    public decimal Feed { get; private set; }
    public decimal FeedPlan { get; private set; }
    public static ProductionEntry Create(int siteId, int year, int month, decimal production, decimal productionPlan, decimal feed, decimal feedPlan)
    {
        return new ProductionEntry(siteId, year, month, production, productionPlan, feed, feedPlan);
    }
    public void Update(int? newSiteId, int? newYear, int? newMonth, decimal? newProduction, decimal? newProductionPlan, decimal? newFeed, decimal? newFeedPlan)
    {
        if (newSiteId.HasValue)
        {
            if (newSiteId.Value <= 0) throw new ArgumentOutOfRangeException(nameof(newSiteId), "Site ID must be positive.");
            SiteId = newSiteId.Value;
        }

        if (newYear.HasValue)
        {
            if (newYear.Value < 1300 || newYear.Value > 1499) throw new ArgumentOutOfRangeException(nameof(newYear), "Year is out of valid range.");
            Year = newYear.Value;
        }

        if (newMonth.HasValue)
        {
            if (newMonth.Value < 1 || newMonth.Value > 12) throw new ArgumentOutOfRangeException(nameof(newMonth), "Month is out of valid range.");
            Month = newMonth.Value;
        }
        if (newProduction.HasValue) Production = newProduction.Value;
        if (newProductionPlan.HasValue) ProductionPlan = newProductionPlan.Value;
        if (newFeed.HasValue) Feed = newFeed.Value;
        if (newFeedPlan.HasValue) FeedPlan = newFeedPlan.Value;
    }
}