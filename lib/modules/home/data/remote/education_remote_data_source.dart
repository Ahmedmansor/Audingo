import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/home/data/models/education_item_dto.dart';

/// Remote data source interface for education items
abstract class EducationRemoteDataSource {
  /// Get all education items from Supabase
  Result<List<EducationItemDto>> getEducationItems();

  /// Get a single education item by ID from Supabase
  Result<EducationItemDto> getEducationItemById(String id);
}
