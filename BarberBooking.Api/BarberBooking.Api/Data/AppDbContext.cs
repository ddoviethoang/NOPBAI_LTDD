using Microsoft.EntityFrameworkCore;
using BarberBooking.Api.Models;

namespace BarberBooking.Api.Data
{
    public class AppDbContext : DbContext
    {
        public AppDbContext(DbContextOptions<AppDbContext> options)
            : base(options)
        {
        }

        public DbSet<User> Users { get; set; }
        public DbSet<Booking> Bookings { get; set; }
        public DbSet<Service> Services { get; set; }
        public DbSet<Barbershop> Barbershops { get; set; }
        public DbSet<Barber> Barbers { get; set; }
    }
}
