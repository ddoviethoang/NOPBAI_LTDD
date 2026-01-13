namespace BarberBooking.Api.Models
{
    public class Booking
    {
        public string Id { get; set; } = Guid.NewGuid().ToString();

        public string UserId { get; set; }
        public string BarbershopId { get; set; }
        public string BarberId { get; set; }
        public string ServiceId { get; set; }

        public DateTime BookingTime { get; set; }

        public string Status { get; set; } = "pending";
        public string? AiHairstyleSuggestion { get; set; }

        // ===== Navigation properties =====
        public User? User { get; set; }
        public Barber? Barber { get; set; }
        public Service? Service { get; set; }
        public Barbershop? Barbershop { get; set; }
    }
}
