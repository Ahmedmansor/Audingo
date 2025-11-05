import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';
import 'package:audingo/modules/home/domain/repository/education_repository.dart';
import 'package:audingo/modules/home/domain/usecases/get_education_items_usecase.dart';
import 'package:injectable/injectable.dart';

/// Implementation of GetEducationItemsUsecase
@Injectable(as: GetEducationItemsUsecase)
class GetEducationItemsUsecaseImpl implements GetEducationItemsUsecase {
  final EducationRepository _repository;

  GetEducationItemsUsecaseImpl(this._repository);

  @override
  Result<List<EducationItem>> call() {
    return _repository.getEducationItems();
  }
}
