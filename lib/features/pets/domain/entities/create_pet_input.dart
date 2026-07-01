class CreatePetInput {
  const CreatePetInput({
    required this.body,
    this.imagePath,
  });

  final Map<String, dynamic> body;
  final String? imagePath;
}
