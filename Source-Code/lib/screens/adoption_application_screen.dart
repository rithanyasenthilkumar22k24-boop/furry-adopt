import 'package:material_ui/material_ui.dart';

import '../auth/services/auth_service.dart';
import '../models/adoption_application.dart';
import '../models/dog.dart';
import '../services/adoption_service.dart';

class AdoptionApplicationScreen extends StatefulWidget {
  const AdoptionApplicationScreen({super.key, this.selectedDog});

  final Dog? selectedDog;

  @override
  State<AdoptionApplicationScreen> createState() => _AdoptionApplicationScreenState();
}

class _AdoptionApplicationScreenState extends State<AdoptionApplicationScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  final _addressController = TextEditingController();
  final _experienceController = TextEditingController();
  final _reasonController = TextEditingController();

  static const _environments = [
    'Apartment',
    'House with Yard',
    'Farm / Large Property',
    'Shared Home',
  ];

  late Dog _selectedDog;
  String _livingEnvironment = _environments.first;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    final user = AuthService.instance.currentUser;
    _nameController = TextEditingController(text: user?.fullName ?? '');
    _emailController = TextEditingController(text: user?.email ?? '');
    _phoneController = TextEditingController(text: user?.phoneNumber ?? '');
    _selectedDog = widget.selectedDog ?? sampleDogs.first;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _experienceController.dispose();
    _reasonController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isSubmitting = true);

    final application = AdoptionApplication(
      id: 'req-${DateTime.now().millisecondsSinceEpoch}',
      userId: AuthService.instance.currentUser?.uid ?? 'guest',
      applicantName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      address: _addressController.text.trim(),
      dogId: _selectedDog.id,
      dogName: _selectedDog.name,
      dogBreed: _selectedDog.breed,
      livingEnvironment: _livingEnvironment,
      previousPetExperience: _experienceController.text.trim(),
      reasonForAdoption: _reasonController.text.trim(),
      createdAt: DateTime.now(),
    );

    await AdoptionService.instance.submitApplication(application);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Adoption application submitted for ${_selectedDog.name}!')),
    );
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final availableDogs = sampleDogs.where((d) => d.isAvailable).toList();
    if (!availableDogs.any((d) => d.id == _selectedDog.id)) {
      availableDogs.insert(0, _selectedDog);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Adoption Application')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: _selectedDog.id,
                      decoration: const InputDecoration(
                        labelText: 'Selected Dog',
                        prefixIcon: Icon(Icons.pets_rounded),
                      ),
                      items: availableDogs
                          .map(
                            (d) => DropdownMenuItem<String>(
                              value: d.id,
                              child: Text('${d.name} (${d.breed})'),
                            ),
                          )
                          .toList(),
                      onChanged: (id) {
                        if (id == null) return;
                        setState(() {
                          _selectedDog = availableDogs.firstWhere((d) => d.id == id);
                        });
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _nameController,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Applicant Name',
                        prefixIcon: Icon(Icons.person_outline_rounded),
                      ),
                      validator: (v) =>
                          (v == null || v.trim().length < 2) ? 'Enter your full name' : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        labelText: 'Email Address',
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      validator: (v) =>
                          (v == null || !v.contains('@')) ? 'Enter a valid email' : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        prefixIcon: Icon(Icons.phone_outlined),
                      ),
                      validator: (v) {
                        final digits = (v ?? '').replaceAll(RegExp(r'\D'), '');
                        if (digits.length < 10) return 'Enter a valid 10-digit phone number';
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _addressController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Home Address',
                        alignLabelWithHint: true,
                        prefixIcon: Icon(Icons.home_outlined),
                      ),
                      validator: (v) =>
                          (v == null || v.trim().length < 5) ? 'Enter your full address' : null,
                    ),
                    const SizedBox(height: 14),
                    DropdownButtonFormField<String>(
                      initialValue: _livingEnvironment,
                      decoration: const InputDecoration(
                        labelText: 'Living Environment',
                        prefixIcon: Icon(Icons.apartment_rounded),
                      ),
                      items: _environments
                          .map((e) => DropdownMenuItem<String>(value: e, child: Text(e)))
                          .toList(),
                      onChanged: (v) {
                        if (v != null) setState(() => _livingEnvironment = v);
                      },
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _experienceController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Previous Pet Experience',
                        alignLabelWithHint: true,
                        hintText: 'Share any experience caring for dogs or other pets...',
                      ),
                      validator: (v) => (v == null || v.trim().length < 5)
                          ? 'Please describe your pet experience'
                          : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _reasonController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Reason for Adoption',
                        alignLabelWithHint: true,
                        hintText: 'Tell us why you would like to adopt this dog...',
                      ),
                      validator: (v) => (v == null || v.trim().length < 10)
                          ? 'Please share a brief reason (min 10 chars)'
                          : null,
                    ),
                    const SizedBox(height: 24),
                    FilledButton.icon(
                      onPressed: _isSubmitting ? null : _submit,
                      icon: _isSubmitting
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.send_rounded),
                      label: const Text('Submit Application'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
