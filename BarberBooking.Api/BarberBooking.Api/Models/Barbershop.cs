namespace BarberBooking.Api.Models
{
    public class Barbershop
    {
        public string Id { get; set; }
        public string Name { get; set; }
        public string Address { get; set; }
        public string? ImageUrl { get; set; }
        public double? Rating { get; set; }  // nullable double
    }

}
