import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';
import 'package:audingo/modules/home/domain/repository/education_repository.dart';
import 'package:audingo/modules/home/domain/usecases/get_education_items_by_category_usecase.dart';
import 'package:injectable/injectable.dart';

/// Implementation of GetEducationItemsByCategoryUseCase
@Injectable(as: GetEducationItemsByCategoryUseCase)
class GetEducationItemsByCategoryUseCaseImpl
    implements GetEducationItemsByCategoryUseCase {
  final EducationRepository _repository;

  GetEducationItemsByCategoryUseCaseImpl(this._repository);

  @override
  Result<List<EducationItem>> call(String category) {
    return _repository.getEducationItemsByCategory(category);
  }
}
