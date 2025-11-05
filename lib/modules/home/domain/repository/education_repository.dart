import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';

/// Repository interface for education items
/// This is part of the domain layer and should not depend on data sources
abstract class EducationRepository {
  /// Get all education items
  Result<List<EducationItem>> getEducationItems();

  /// Get a single education item by ID
  Result<EducationItem> getEducationItemById(String id);
}
