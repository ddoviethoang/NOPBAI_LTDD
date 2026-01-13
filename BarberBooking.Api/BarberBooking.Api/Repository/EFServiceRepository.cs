// Repositories/EFServiceRepository.cs
using BarberBooking.Api.Data;
using BarberBooking.Api.Models;
using Microsoft.EntityFrameworkCore;

public class EFServiceRepository : IServiceRepository
{
    private readonly AppDbContext _context;

    public EFServiceRepository(AppDbContext context)
    {
        _context = context;
    }

    public async Task<List<Service>> GetAllAsync() =>
        await _context.Services.ToListAsync();

    public async Task<Service?> GetByIdAsync(string id) =>
        await _context.Services.FindAsync(id);

    public async Task<Service> AddAsync(Service service)
    {
        _context.Services.Add(service);
        await _context.SaveChangesAsync();
        return service;
    }
}
