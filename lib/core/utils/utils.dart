// Placeholder for small utility helpers. Add functions here as you need them.

class Utils {
  static String initials(String name) {
    final parts = name.split(' ');
    if (parts.isEmpty) return '';
    return parts.map((p) => p.isNotEmpty ? p[0] : '').take(2).join();
  }
}
