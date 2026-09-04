class GreetingHelper {
  GreetingHelper._();

  static String getGreeting() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) return 'Good morning';
    if (hour >= 12 && hour < 17) return 'Good afternoon';
    if (hour >= 17 && hour < 21) return 'Good evening';
    return 'Good night';
  }

  static String getGreetingWithUser(String? fullName) {
    final greeting = getGreeting();
    final String? firstName = (fullName != null && fullName.trim().isNotEmpty)
        ? fullName.trim().split(' ').first
        : null;

    if (firstName != null && firstName.isNotEmpty) {
      return '$greeting, $firstName!';
    }
    return '$greeting! 👋';
  }
}
