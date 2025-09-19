namespace Nexus.Application.Services;

using AutoMapper;
using Nexus.Application.DTOs;
using Nexus.Application.Exceptions;
using Nexus.Domain.Entities;
using Nexus.Domain.Repositories;

public class SiteService(IUnitOfWork unitOfWork, IMapper mapper)
{
    private readonly IUnitOfWork _unitOfWork = unitOfWork;
    private readonly IMapper _mapper = mapper;

    public async Task<IEnumerable<SiteDto>> GetAllSitesAsync()
    {
        var sites = await _unitOfWork.Sites.GetAllAsync();
        return sites == null ? throw new NotFoundException($"No Site was found") : _mapper.Map<IEnumerable<SiteDto>>(sites);
    }

    public async Task<SiteDto?> GetSiteByIdAsync(int id)
    {
        var site = await _unitOfWork.Sites.GetAsync(e => e.Id == id);
        return site == null ? throw new NotFoundException($"Site with ID {id} not found.") : _mapper.Map<SiteDto>(site);
    }

    public async Task<SiteDto> CreateSiteAsync(CreateSiteRequest request)
    {
        var site = new Site(request.Name);
        await _unitOfWork.Sites.AddAsync(site);
        await _unitOfWork.SaveChangesAsync();
        return _mapper.Map<SiteDto>(site);
    }

    public async Task UpdateSiteAsync(int id, UpdateSiteRequest request)
    {
        var existingSite = await _unitOfWork.Sites.GetAsync(e => e.Id == id) ?? throw new NotFoundException($"Site with ID {id} not found.");
        existingSite.UpdateName(request.Name);

        await _unitOfWork.SaveChangesAsync();
    }
}