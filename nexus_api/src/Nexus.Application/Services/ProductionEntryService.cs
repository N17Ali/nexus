namespace Nexus.Application.Services;

using AutoMapper;
using Nexus.Application.DTOs;
using Nexus.Application.Exceptions;
using Nexus.Domain.Entities;
using Nexus.Domain.Repositories;

public class ProductionEntryService(IUnitOfWork unitOfWork, IMapper mapper)
{
    private readonly IUnitOfWork _unitOfWork = unitOfWork;
    private readonly IMapper _mapper = mapper;

    public async Task<PaginatedResponseDto<ProductionEntryDto>> GetAllPagedAsync(RequestParams requestParams)
    {
        var includes = new List<string> { nameof(ProductionEntry.Site) };

        var (items, totalCount) = await _unitOfWork.ProductionEntries.GetPagedListAsync(requestParams.PageNumber, requestParams.PageSize, includes);
        if (items == null) throw new NotFoundException($"No ProductionEntry was found");

        var itemsDto = _mapper.Map<IList<ProductionEntryDto>>(items);

        var totalPages = (int)Math.Ceiling((double)totalCount / requestParams.PageSize);
        totalPages = totalPages == 0 && totalCount > 0 ? 1 : totalPages == 0 && totalCount == 0 ? 1 : totalPages;

        // Alternative (simpler):
        // var totalPages = (int)Math.Ceiling((double)totalCount / requestParams.PageSize);
        // if (totalCount > 0 && totalPages == 0) totalPages = 1; // Or just if (totalCount == 0) totalPages = 1;

        var metadata = new PaginationMetadata
        {
            TotalItems = totalCount,
            TotalPages = totalPages,
            CurrentPage = requestParams.PageNumber,
            PageSize = requestParams.PageSize
        };

        return new PaginatedResponseDto<ProductionEntryDto>
        {
            Data = itemsDto,
            Meta = metadata
        };
    }

    public async Task<ProductionEntryDto?> GetByIdAsync(int id)
    {
        var entry = await _unitOfWork.ProductionEntries.GetAsync(e => e.Id == id, [nameof(ProductionEntry.Site)]);
        return entry == null ? throw new NotFoundException($"ProductionEntry with ID {id} not found.") : _mapper.Map<ProductionEntryDto>(entry);
    }

    public async Task<ProductionEntryDto> CreateEntryAsync(CreateProductionEntryRequest request)
    {
        var entry = ProductionEntry.Create(request.SiteId, request.Year, request.Month, request.Production, request.ProductionPlan, request.Feed, request.FeedPlan);
        await _unitOfWork.ProductionEntries.AddAsync(entry);
        await _unitOfWork.SaveChangesAsync();
        var createdEntry = await _unitOfWork.ProductionEntries.GetAsync(e => e.Id == entry.Id, [nameof(ProductionEntry.Site)]);
        return _mapper.Map<ProductionEntryDto>(createdEntry);
    }

    public async Task UpdateEntryAsync(int id, UpdateProductionEntryRequest request)
    {
        var existingEntry = await _unitOfWork.ProductionEntries.GetAsync(e => e.Id == id) ?? throw new NotFoundException($"ProductionEntry with ID {id} not found.");

        existingEntry.Update(request.SiteId, request.Year, request.Month, request.Production, request.ProductionPlan, request.Feed, request.FeedPlan);
        await _unitOfWork.SaveChangesAsync();
    }

    public async Task DeleteEntryAsync(int id)
    {
        await _unitOfWork.ProductionEntries.RemoveAsync(id);
        await _unitOfWork.SaveChangesAsync();
    }
}