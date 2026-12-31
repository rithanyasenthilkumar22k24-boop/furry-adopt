class AdoptionApplication {
  const AdoptionApplication({
    required this.id,
    required this.userId,
    required this.applicantName,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.dogId,
    required this.dogName,
    required this.dogBreed,
    required this.livingEnvironment,
    required this.previousPetExperience,
    required this.reasonForAdoption,
    required this.createdAt,
    this.status = 'Pending',
  });

  final String id;
  final String userId;
  final String applicantName;
  final String email;
  final String phoneNumber;
  final String address;
  final String dogId;
  final String dogName;
  final String dogBreed;
  final String livingEnvironment;
  final String previousPetExperience;
  final String reasonForAdoption;
  final DateTime createdAt;
  final String status;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userId': userId,
      'applicantName': applicantName,
      'email': email,
      'phoneNumber': phoneNumber,
      'address': address,
      'dogId': dogId,
      'dogName': dogName,
      'dogBreed': dogBreed,
      'livingEnvironment': livingEnvironment,
      'previousPetExperience': previousPetExperience,
      'reasonForAdoption': reasonForAdoption,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
