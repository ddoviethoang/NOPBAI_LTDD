using System.ComponentModel.DataAnnotations.Schema;

namespace BarberBooking.Api.Models
{
    public class Barber
    {
        public string Id { get; set; } = null!;
        public string Name { get; set; } = null!;
        public string? ImageUrl { get; set; }
        public double? Rating { get; set; }

        public string? BarbershopId { get; set; } = null!;
        [ForeignKey("BarbershopId")]
        public Barbershop? Barbershop { get; set; } = null!;

        // 🔥 QUAN TRỌNG: GẮN VỚI USER
        public string? UserId { get; set; }
        [ForeignKey("UserId")]
        public User? User { get; set; }

        [NotMapped]
        public List<string> Specialties { get; set; } = new();
    }
}
