import 'package:injectable/injectable.dart';
import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';
import 'package:audingo/modules/home/domain/repository/education_repository.dart';
import 'package:audingo/modules/home/data/remote/education_remote_data_source.dart';

@Injectable(as: EducationRepository)
class EducationRepositoryImpl implements EducationRepository {
  final EducationRemoteDataSource _remoteDataSource;

  EducationRepositoryImpl(this._remoteDataSource);

  @override
  Result<List<EducationItem>> getEducationItems() async {
    final result = await _remoteDataSource.getEducationItems();
    
    return result.fold(
      (failure) => Left(failure),
      (dtos) => Right(dtos.map((dto) => dto.toDomain()).toList()),
    );
  }

  @override
  Result<EducationItem> getEducationItemById(String id) async {
    final result = await _remoteDataSource.getEducationItemById(id);
    
    return result.fold(
      (failure) => Left(failure),
      (dto) => Right(dto.toDomain()),
    );
  }

  @override
  Result<List<EducationItem>> getEducationItemsByCategory(
      String category) async {
    final result = await _remoteDataSource.getEducationItemsByCategory(category);
    
    return result.fold(
      (failure) => Left(failure),
      (dtos) => Right(dtos.map((dto) => dto.toDomain()).toList()),
    );
  }

  @override
  Result<List<EducationItem>> getEducationItemsByCategoryAndLevel(
    String category,
    String levelTag,
  ) async {
    final result = await _remoteDataSource.getEducationItemsByCategoryAndLevel(
      category,
      levelTag,
    );
    
    return result.fold(
      (failure) => Left(failure),
      (dtos) => Right(dtos.map((dto) => dto.toDomain()).toList()),
    );
  }
}

