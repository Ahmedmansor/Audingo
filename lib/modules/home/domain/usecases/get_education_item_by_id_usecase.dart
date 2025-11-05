import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';

/// Use case interface for getting a single education item by ID
abstract class GetEducationItemByIdUsecase {
  Result<EducationItem> call(String id);
}
