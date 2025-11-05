import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';

/// Use case interface for getting all education items
abstract class GetEducationItemsUsecase {
  Result<List<EducationItem>> call();
}
