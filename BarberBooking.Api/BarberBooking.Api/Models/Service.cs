// Models/Service.cs
using System.ComponentModel.DataAnnotations;

namespace BarberBooking.Api.Models
{
    public class Service
    {
        [Key]
        public string Id { get; set; } = Guid.NewGuid().ToString();

        [Required]
        public string Name { get; set; } = null!;

        public string? Description { get; set; }

        public double Price { get; set; }

        public int DurationMinutes { get; set; }
    }
}
