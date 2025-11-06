import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';

/// Use case interface for getting education items filtered by category and level tag
abstract class GetEducationItemsByCategoryAndLevelUseCase {
  Result<List<EducationItem>> call(String category, String levelTag);
}
