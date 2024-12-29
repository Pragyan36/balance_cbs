import 'package:bloc/bloc.dart';
import 'package:collector_app/common/bloc/data_state.dart';
import 'package:collector_app/common/http/response.dart';
import 'package:collector_app/feature/auth/resources/user_repository.dart';

class LoginCubit extends Cubit<CommonState> {
  LoginCubit({required this.userRepository}) : super(CommonInitial());

  UserRepository userRepository;

  loginUser({
    required String username,
    required String password,
    required String deviceUUID,
    String? otpCode,
  }) async {
    emit(CommonLoading());
    final res = await userRepository.loginUser(
      username: username,
      password: password,
      deviceUUID: deviceUUID,
      otpCode: otpCode,
    );
    if (res.status == Status.Success && res.data != null) {
      emit(CommonStateSuccess<bool>(data: res.data!));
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
