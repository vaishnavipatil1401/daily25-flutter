abstract final class ProfileMockHelper {
  static const _jobs = [
    'Fashion Designer',
    'Product Designer',
    'Architect',
    'Photographer',
    'Creative Director',
  ];
  static const _bios = [
    'Building products by day, planning my next trek by night. Looking for someone equally driven and equally curious.',
    'Coffee, long walks and honest conversations. Here to find something meaningful.',
    'Curious soul with a soft spot for art, travel and Sunday brunches.',
  ];

  static int seedFor(String id) =>
      id.codeUnits.fold<int>(0, (sum, codeUnit) => sum + codeUnit);
  static String job(int seed) => _jobs[seed % _jobs.length];
  static String bio(int seed) => _bios[seed % _bios.length];
}
