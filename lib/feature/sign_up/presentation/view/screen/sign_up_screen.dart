import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:online_exam_app/config/di/di.dart';
import 'package:online_exam_app/core/constants/app_text_constants.dart';
import 'package:online_exam_app/core/widgets/loading_indicator_widget.dart';
import 'package:online_exam_app/feature/sign_up/presentation/view/view_model/sign_up_event.dart';
import 'package:online_exam_app/feature/sign_up/presentation/view/view_model/sign_up_state.dart';
import 'package:online_exam_app/feature/sign_up/presentation/view/view_model/sign_up_cubit.dart';
@injectable
class SignUpScreen extends StatelessWidget {
  static const String routename = "";
  
  SignUpScreen({super.key});

  final SignUpCubit signUpCubit = getIt<SignUpCubit>();
  final _formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final firstnameController = TextEditingController();
  final lastnameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => signUpCubit,
      child: BlocConsumer<SignUpCubit, SignUpState>(
        listener: (context, state) {
          final signUpState=state.signUpBaseState;
          if (signUpState.data!= null) {
            context.pop();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text(AppTextConstants.successMessage)),
            );
            Navigator.pop(context);
          } 
           if (signUpState.errorMessage != null) {
            context.pop();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(signUpState.errorMessage!)),
            );
          }
          if(signUpState.isLoading){
              showDialog(
              context: context,
              builder: (context) =>
                  const Center(child: LoadingIndicator(size: 220)),
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<SignUpCubit>();
          
          return Scaffold(
            appBar: AppBar(title: const Text(AppTextConstants.appBarTitle)),
            body: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: ListView(
                  children: [
                    TextFormField(
                      controller: usernameController,
                      decoration: const InputDecoration(
                          labelText: AppTextConstants.usernameLabel),
                      validator: (value) =>
                          value!.isEmpty ? AppTextConstants.usernameError : null,
                    ),
                    TextFormField(
                      controller: firstnameController,
                      decoration: const InputDecoration(
                          labelText: AppTextConstants.firstnameLabel),
                      validator: (value) =>
                          value!.isEmpty ? AppTextConstants.firstnameError : null,
                    ),
                    TextFormField(
                      controller: lastnameController,
                      decoration: const InputDecoration(
                          labelText: AppTextConstants.lastnameLabel),
                      validator: (value) =>
                          value!.isEmpty ? AppTextConstants.lastnameError : null,
                    ),
                    TextFormField(
                      controller: emailController,
                      decoration: const InputDecoration(
                          labelText: AppTextConstants.emailLabel),
                      validator: (value) =>
                          value!.isEmpty ? AppTextConstants.emailError : null,
                    ),
                    TextFormField(
                      controller: phoneController,
                      decoration: const InputDecoration(
                          labelText: AppTextConstants.phoneLabel),
                      validator: (value) =>
                          value!.isEmpty ? AppTextConstants.phoneError : null,
                    ),
                    TextFormField(
                      controller: passwordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                          labelText: AppTextConstants.passwordLabel),
                      validator: (value) =>
                          value!.isEmpty ? AppTextConstants.passwordError : null,
                    ),
                    TextFormField(
                      controller: confirmPasswordController,
                      obscureText: true,
                      decoration: const InputDecoration(
                          labelText: AppTextConstants.confirmPasswordLabel),
                      validator: (value) => value != passwordController.text
                          ? AppTextConstants.confirmPasswordError
                          : null,
                    ),
                    const SizedBox(height: 20),
                   ElevatedButton(
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                cubit.doIntent(
                                  SubmitSignUpEvent(
                                    username: usernameController.text,
                                    firstname: firstnameController.text,
                                    lastname: lastnameController.text,
                                    email: emailController.text,
                                    phone: phoneController.text,
                                    password: passwordController.text,
                                    passwordConfirmation:
                                        confirmPasswordController.text,
                                  ),
                                );
                              }
                            },
                            child: const Text(AppTextConstants.signUpButton),
                          ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}