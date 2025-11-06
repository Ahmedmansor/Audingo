import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';

/// Use case interface for getting education items filtered by category
abstract class GetEducationItemsByCategoryUseCase {
  Result<List<EducationItem>> call(String category);
}
