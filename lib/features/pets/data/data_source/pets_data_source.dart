import 'dart:io';

import 'package:dio/dio.dart';
import 'package:path/path.dart' as p;

import '../../../../config/api_path.dart';
import '../../../../core/service/webservice/dio_helper.dart';
import '../../domain/entities/pet_entity.dart';
import '../../domain/entities/pet_types_entity.dart';
import '../../domain/entities/pets_page_entity.dart';

abstract class PetsDataSource {
  Future<PetTypesEntity> getPetTypes();

  Future<PetsPageEntity> getPets({int page = 1, int limit = 50});

  Future<PetEntity> createPet(
    Map<String, dynamic> body, {
    String? imagePath,
  });
}

class PetsDataSourceImpl implements PetsDataSource {
  PetsDataSourceImpl(this.apiService);

  final ApiService apiService;

  @override
  Future<PetTypesEntity> getPetTypes() async {
    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.petTypes,
      returnDataOnly: true,
    );
    return PetTypesEntity.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<PetsPageEntity> getPets({int page = 1, int limit = 50}) async {
    final res = await apiService.get<Map<String, dynamic>>(
      url: ApiPath.pets,
      queryParameters: {'page': page, 'limit': limit},
      returnDataOnly: false,
    );
    return PetsPageEntity.fromJson(Map<String, dynamic>.from(res));
  }

  @override
  Future<PetEntity> createPet(
    Map<String, dynamic> body, {
    String? imagePath,
  }) async {
    final hasImage = imagePath != null && imagePath.trim().isNotEmpty;

    dynamic requestBody = body;
    Map<String, dynamic>? header;

    if (hasImage) {
      final file = File(imagePath);
      requestBody = FormData.fromMap({
        ...body.map((key, value) => MapEntry(key, value.toString())),
        'photoFile': await MultipartFile.fromFile(
          file.path,
          filename: p.basename(file.path),
        ),
      });
      header = apiService.multipartHeaders;
    }

    final res = await apiService.post<Map<String, dynamic>>(
      url: ApiPath.pets,
      requestBody: requestBody,
      header: header,
      returnDataOnly: true,
    );
    return PetEntity.fromJson(Map<String, dynamic>.from(res));
  }
}
