import 'package:bloc/bloc.dart';
import 'package:collector_app/common/bloc/data_state.dart';
import 'package:collector_app/common/http/response.dart';
import 'package:collector_app/common/models/users.dart';
import 'package:collector_app/feature/auth/resources/user_repository.dart';

class PullDataCubit extends Cubit<CommonState> {
  PullDataCubit({required this.userRepository}) : super(CommonInitial());

  UserRepository userRepository;

  pullData() async {
    emit(CommonLoading());
    final res = await userRepository.pullData();
    if (res.status == Status.Success && res.data != null) {
      emit(CommonStateSuccess<User>(data: res.data!));
    } else {
      emit(
        CommonError(
          message: res.message ?? "Error logging in.",
          statusCode: res.statusCode,
        ),
      );
    }
  }
}
