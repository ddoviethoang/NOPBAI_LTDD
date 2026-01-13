namespace BarberBooking.Api.Models
{
    public class User
    {
        public string Id { get; set; } = null!;
        public string Email { get; set; } = null!;
        public string PasswordHash { get; set; } = null!;
        public string Name { get; set; } = null!;

        public bool IsBarbershop { get; set; }

        // 🔥 THÊM
        public string Role { get; set; } = "User";

        public Barber? Barber { get; set; }
    }
}
