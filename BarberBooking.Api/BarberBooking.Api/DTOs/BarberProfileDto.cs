namespace BarberBooking.Api.DTOs
{
    public class BarberProfileDto
    {
        public string Id { get; set; } = null!;
        public string Name { get; set; } = null!;
        public string? ImageUrl { get; set; }
        public double? Rating { get; set; }
        public string? BarbershopId { get; set; }
        public string? BarbershopName { get; set; }
        public List<string> Specialties { get; set; } = new();
    }
}
