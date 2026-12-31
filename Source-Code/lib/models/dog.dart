import 'package:material_ui/material_ui.dart';

class Dog {
  const Dog({
    required this.id,
    required this.name,
    required this.breed,
    required this.age,
    required this.gender,
    required this.size,
    required this.location,
    required this.description,
    required this.isVaccinated,
    required this.accentColor,
    this.imageUrl,
    this.isAvailable = true,
    this.isFavorite = false,
  });

  final String id;
  final String name;
  final String breed;
  final String age;
  final String gender;
  final String size;
  final String location;
  final String description;
  final bool isVaccinated;
  final Color accentColor;
  final String? imageUrl;
  final bool isAvailable;
  final bool isFavorite;

  Dog copyWith({bool? isFavorite, bool? isAvailable}) {
    return Dog(
      id: id,
      name: name,
      breed: breed,
      age: age,
      gender: gender,
      size: size,
      location: location,
      description: description,
      isVaccinated: isVaccinated,
      accentColor: accentColor,
      imageUrl: imageUrl,
      isAvailable: isAvailable ?? this.isAvailable,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'breed': breed,
      'age': age,
      'gender': gender,
      'size': size,
      'location': location,
      'description': description,
      'isVaccinated': isVaccinated,
      'imageUrl': imageUrl,
      'isAvailable': isAvailable,
    };
  }

  factory Dog.fromMap(Map<String, dynamic> map) {
    return Dog(
      id: (map['id'] as String?) ?? '',
      name: (map['name'] as String?) ?? '',
      breed: (map['breed'] as String?) ?? '',
      age: (map['age'] as String?) ?? '',
      gender: (map['gender'] as String?) ?? '',
      size: (map['size'] as String?) ?? 'Medium',
      location: (map['location'] as String?) ?? '',
      description: (map['description'] as String?) ?? '',
      isVaccinated: (map['isVaccinated'] as bool?) ?? false,
      accentColor: const Color(0xFFE07A5F),
      imageUrl: map['imageUrl'] as String?,
      isAvailable: (map['isAvailable'] as bool?) ?? true,
    );
  }
}

const sampleDogs = <Dog>[
  Dog(
    id: 'dog-1',
    name: 'Milo',
    breed: 'Golden Retriever',
    age: '2 yrs',
    gender: 'Male',
    size: 'Large',
    location: 'Coimbatore',
    description: 'Gentle, playful, and loves long morning walks and playing fetch in the park.',
    isVaccinated: true,
    isAvailable: true,
    accentColor: Color(0xFFE07A5F),
  ),
  Dog(
    id: 'dog-2',
    name: 'Bella',
    breed: 'Beagle',
    age: '8 mos',
    gender: 'Female',
    size: 'Puppy',
    location: 'Chennai',
    description: 'Curious little explorer who gets along wonderfully with kids and other pets.',
    isVaccinated: true,
    isAvailable: true,
    accentColor: Color(0xFF3D8B85),
  ),
  Dog(
    id: 'dog-3',
    name: 'Rocky',
    breed: 'Indie Mix',
    age: '3 yrs',
    gender: 'Male',
    size: 'Medium',
    location: 'Bengaluru',
    description: 'Loyal, calm indoors, and quick to learn commands. Fully house-trained.',
    isVaccinated: true,
    isAvailable: false,
    accentColor: Color(0xFF6B705C),
  ),
  Dog(
    id: 'dog-4',
    name: 'Daisy',
    breed: 'Pomeranian',
    age: '1 yr',
    gender: 'Female',
    size: 'Small',
    location: 'Kochi',
    description: 'Cheerful lap dog with a fluffy coat and plenty of affection to share.',
    isVaccinated: true,
    isAvailable: true,
    accentColor: Color(0xFFB56576),
  ),
  Dog(
    id: 'dog-5',
    name: 'Max',
    breed: 'Labrador Retriever',
    age: '6 mos',
    gender: 'Male',
    size: 'Puppy',
    location: 'Hyderabad',
    description: 'Energetic puppy who adores water, belly rubs, and learning new tricks.',
    isVaccinated: true,
    isAvailable: true,
    accentColor: Color(0xFF457B9D),
  ),
  Dog(
    id: 'dog-6',
    name: 'Luna',
    breed: 'Cocker Spaniel',
    age: '2.5 yrs',
    gender: 'Female',
    size: 'Medium',
    location: 'Mysuru',
    description: 'Sweet-natured companion who enjoys quiet evenings and gentle cuddles.',
    isVaccinated: true,
    isAvailable: true,
    accentColor: Color(0xFF9C6644),
  ),
];
