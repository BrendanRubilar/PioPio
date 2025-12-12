class UserProfile {
  final String name;
  final String username;
  final String avatarUrl;
  final String statsBirds;
  final String statsRecordings;
  final String statsContrib;
  final List<Map<String, String>> recentBirds; //Simple list for record History.

  UserProfile({
    required this.name,
    required this.username,
    required this.avatarUrl,
    required this.statsBirds,
    required this.statsRecordings,
    required this.statsContrib,
    required this.recentBirds,
  });

  //When we have the backend, Gemini says to add a UserProfile.fromJson(json) factory, whatever that means.
}
