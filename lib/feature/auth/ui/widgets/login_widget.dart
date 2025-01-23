import 'package:collector_app/common/app/navigation_service.dart';
import 'package:collector_app/common/bloc/data_state.dart';
import 'package:collector_app/common/models/users.dart';
import 'package:collector_app/common/shared_pref.dart';
import 'package:collector_app/common/widget/custom_text_field.dart';
import 'package:collector_app/feature/auth/cubit/login_cubit.dart';
import 'package:collector_app/views/dashboard.dart';
import 'package:collector_app/views/settingPage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginWidget extends StatefulWidget {
  const LoginWidget({super.key});

  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}

class _LoginWidgetState extends State<LoginWidget> {
  bool _rememberMe = false;
  bool _isLoading = false; // Add a loading state

  final TextEditingController staffIdController =
      TextEditingController(text: "BIMALALAMA3");
  final TextEditingController clientAliasController =
      TextEditingController(text: "demo");
  final TextEditingController urlController = TextEditingController(
    text: "https://internal.balancecbs.com/api/collector",
  );
  final TextEditingController passwordController =
      TextEditingController(text: "Admin@123");

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, CommonState>(
      listener: (context, state) {
        if (state is CommonStateSuccess<User>) {
          setState(() => _isLoading = false);
          SharedPref.setUsername(staffIdController.text);
          SharedPref.setPassword(passwordController.text);
          SharedPref.setAlias(clientAliasController.text);
          SharedPref.setUrl(urlController.text);
          NavigationService.push(target: const DashboardWidget());
        } else if (state is CommonStateError) {
          setState(() => _isLoading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message ?? 'Login failed')),
          );
        }
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 46, 168, 13),
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(
                Icons.settings,
                color: Colors.white,
              ),
              onPressed: () {
                NavigationService.push(target: const MySettingScreen());
              },
            ),
          ],
        ),
        body: SafeArea(
          child: Container(
            color: const Color.fromARGB(255, 46, 168, 13),
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.4,
                  width: double.infinity,
                  child: Center(
                    child: Image.asset(
                      'assets/icons/balance.png',
                      height: 180,
                      width: 180,
                    ),
                  ),
                ),
                const SizedBox(height: 0.1),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50.0),
                      child: Container(
                        padding: const EdgeInsets.all(25.0),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE6F1FF),
                          borderRadius: BorderRadius.circular(12.0),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 10),
                            CustomTextField(
                              hintText: "URL",
                              controller: urlController,
                            ),
                            const SizedBox(height: 15),
                            CustomTextField(
                              hintText: "Client Alias",
                              controller: clientAliasController,
                            ),
                            const SizedBox(height: 15),
                            CustomTextField(
                              hintText: "Staff Id",
                              controller: staffIdController,
                            ),
                            const SizedBox(height: 15),
                            CustomTextField(
                              obscureText: true,
                              hintText: "Password",
                              controller: passwordController,
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                Checkbox(
                                  value: _rememberMe,
                                  onChanged: (value) {
                                    setState(() {
                                      _rememberMe = value!;
                                    });
                                  },
                                ),
                                const Text(' Agree Terms ans Conditions'),
                              ],
                            ),
                            const SizedBox(height: 15),
                            Center(
                              child: SizedBox(
                                width: 145,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        const Color.fromARGB(255, 46, 168, 13),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                  onPressed: _isLoading
                                      ? null
                                      : () async {
                                          if (_rememberMe) {
                                            setState(() => _isLoading = true);
                                            context
                                                .read<LoginCubit>()
                                                .loginUser(
                                                  username:
                                                      staffIdController.text,
                                                  password:
                                                      passwordController.text,
                                                  clientAlias:
                                                      clientAliasController
                                                          .text,
                                                );
                                          } else {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              const SnackBar(
                                                content: Text(
                                                    'Please agree to the terms to proceed.'),
                                                duration: Duration(seconds: 2),
                                              ),
                                            );
                                          }
                                        },
                                  child: _isLoading
                                      ? const CircularProgressIndicator(
                                          color: Colors.white,
                                          strokeWidth: 2,
                                        )
                                      : const Text('Login'),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.all(20.0),
                  child: Center(
                    child: Text(
                      'Info brain technologies Pvt. Ltd.',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CommonStateError extends CommonState {
  final String? message;
  final dynamic error;

  const CommonStateError({this.message, this.error});
}
