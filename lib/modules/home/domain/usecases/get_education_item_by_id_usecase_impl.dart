import 'package:audingo/core/typedefs/base_usecase.dart';
import 'package:audingo/modules/home/domain/entity/education_item.dart';
import 'package:audingo/modules/home/domain/repository/education_repository.dart';
import 'package:audingo/modules/home/domain/usecases/get_education_item_by_id_usecase.dart';
import 'package:injectable/injectable.dart';

/// Implementation of GetEducationItemByIdUsecase
@Injectable(as: GetEducationItemByIdUsecase)
class GetEducationItemByIdUsecaseImpl implements GetEducationItemByIdUsecase {
  final EducationRepository _repository;

  GetEducationItemByIdUsecaseImpl(this._repository);

  @override
  Result<EducationItem> call(String id) {
    return _repository.getEducationItemById(id);
  }
}
