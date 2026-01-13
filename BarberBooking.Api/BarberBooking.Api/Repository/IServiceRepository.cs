// Repositories/IServiceRepository.cs
using BarberBooking.Api.Models;

public interface IServiceRepository
{
    Task<List<Service>> GetAllAsync();
    Task<Service?> GetByIdAsync(string id);
    Task<Service> AddAsync(Service service);
}
