import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';
import 'package:audingo/modules/home/domain/repository/education_repository.dart';
import 'package:audingo/modules/home/domain/usecases/get_education_items_by_category_and_level_usecase.dart';
import 'package:injectable/injectable.dart';

/// Implementation of GetEducationItemsByCategoryAndLevelUseCase
@Injectable(as: GetEducationItemsByCategoryAndLevelUseCase)
class GetEducationItemsByCategoryAndLevelUseCaseImpl
    implements GetEducationItemsByCategoryAndLevelUseCase {
  final EducationRepository _repository;

  GetEducationItemsByCategoryAndLevelUseCaseImpl(this._repository);

  @override
  Result<List<EducationItem>> call(String category, String levelTag) {
    return _repository.getEducationItemsByCategoryAndLevel(category, levelTag);
  }
}
