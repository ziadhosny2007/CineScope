import 'package:cinema_scope/core/routes/app_router.dart';
import 'package:cinema_scope/core/utlis.dart';
import 'package:cinema_scope/core/helper/validator.dart';
import 'package:cinema_scope/core/widget/btn.dart';
import 'package:cinema_scope/core/widget/dark_btn.dart';
import 'package:cinema_scope/core/widget/loading_btn.dart';
import 'package:cinema_scope/core/widget/textfield.dart';
import 'package:cinema_scope/features/auth/presentation/view_model/auth_cubit_cubit.dart';
import 'package:cinema_scope/features/auth/presentation/view_model/auth_cubit_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:rive/rive.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final GlobalKey<FormState> form = GlobalKey<FormState>();
  final FocusNode emailFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();

  late final FileLoader fileLoader;

  // State Machine inputs
  BooleanInput? isChecking;
  BooleanInput? isHandsUp;
  NumberInput? numLook;
  TriggerInput? trigSuccess;
  TriggerInput? trigFail;

  @override
  void initState() {
    super.initState();
    fileLoader = FileLoader.fromAsset(
      'assets/animations/login.riv',
      riveFactory: Factory.rive,
    );

    email.addListener(_onEmailChanged);
    emailFocus.addListener(_onEmailFocusChanged);
    passwordFocus.addListener(_onPasswordFocusChanged);
  }

  void _onRiveLoaded(RiveLoaded state) {
    final sm = state.controller.stateMachine;

    isChecking = sm.boolean('isChecking');
    isHandsUp = sm.boolean('isHandsUp');
    numLook = sm.number('numLook');
    trigSuccess = sm.trigger('trigSuccess');
    trigFail = sm.trigger('trigFail');

    debugPrint('rive inputs -> success=$trigSuccess fail=$trigFail');
  }

  void _onEmailFocusChanged() {
    isChecking?.value = emailFocus.hasFocus;
    if (emailFocus.hasFocus) _onEmailChanged();
  }

  void _onEmailChanged() {
    numLook?.value = (email.text.length * 2.0).clamp(0, 100).toDouble();
  }

  void _onPasswordFocusChanged() {
    isHandsUp?.value = passwordFocus.hasFocus;
  }

  void _login() {
    if (!form.currentState!.validate()) {
      trigFail?.fire();
      return;
    }
    FocusScope.of(context).unfocus();
    context.read<AuthCubit>().signInWithEmail(email.text.trim(), password.text);
  }

  Future<void> _onAuthState(BuildContext context, AuthState state) async {
    if (state is AuthSuccess) {
      TextInput.finishAutofillContext();
      trigSuccess?.fire();
      // مدة أنيميشن النجاح، ظبطها حسب ملف الـ .riv
      await Future.delayed(const Duration(milliseconds: 1500));
      if (!context.mounted) return;
      context.go(
        state.user.emailVerified ? AppRouter.appSection : AppRouter.verifyEmail,
      );
    } else if (state is AuthFailure) {
      trigFail?.fire();
      TextInput.finishAutofillContext(shouldSave: false);
      // لو اليوزر لغى تسجيل الدخول بجوجل منظهرش رسالة
      if (state.message == 'Sign in cancelled') return;
      Utlis.showMessage(state.message, context);
    }
  }

  @override
  void dispose() {
    email.removeListener(_onEmailChanged);
    emailFocus.removeListener(_onEmailFocusChanged);
    passwordFocus.removeListener(_onPasswordFocusChanged);

    emailFocus.dispose();
    passwordFocus.dispose();
    email.dispose();
    password.dispose();
    fileLoader.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
      fontSize: 15.sp,
      fontWeight: FontWeight.w300,
    );

    return BlocListener<AuthCubit, AuthState>(
      listenWhen: (prev, curr) => curr is AuthSuccess || curr is AuthFailure,
      listener: _onAuthState,
      child: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    5.verticalSpace,

                    // App Logo
                    Row(
                      spacing: 8,
                      children: [
                        Container(
                          height: 36.h,
                          width: 36.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            color: Theme.of(context).highlightColor,
                          ),
                          child: const Icon(Icons.play_arrow_outlined),
                        ),
                        Text(
                          "Cinema Scope",
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),

                    25.verticalSpace,

                    // Rive Animation
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20.r),
                      child: SizedBox(
                        height: 200.h,
                        child: RiveWidgetBuilder(
                          fileLoader: fileLoader,
                          stateMachineSelector: StateMachineSelector.byName(
                            'Login Machine',
                          ),
                          onLoaded: _onRiveLoaded,
                          builder: (context, state) {
                            if (state is RiveLoaded) {
                              return RiveWidget(
                                controller: state.controller,
                                fit: Fit.cover,
                              );
                            }
                            if (state is RiveFailed) {
                              debugPrint('rive failed: ${state.error}');
                              return const Center(
                                child: Icon(Icons.movie_outlined),
                              );
                            }
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          },
                        ),
                      ),
                    ),

                    25.verticalSpace,

                    Text(
                      "Welcome back.",
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(fontSize: 30.sp),
                    ),

                    5.verticalSpace,

                    Text(
                      "Good stories are waiting for you.",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),

                    25.verticalSpace,

                    AutofillGroup(
                      child: Form(
                        key: form,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Email address", style: titleStyle),
                            10.verticalSpace,
                            TextFiledWidget(
                              hint: "alex@email.com",
                              controller: email,
                              focusNode: emailFocus,
                              validator: Validators.email,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              onFieldSubmitted: (_) =>
                                  passwordFocus.requestFocus(),
                              autofillHints: const [AutofillHints.email],
                            ),
                            10.verticalSpace,
                            Text("Password", style: titleStyle),
                            10.verticalSpace,
                            TextFiledWidget(
                              hint: "Enter your password",
                              isSecure: true,
                              controller: password,
                              focusNode: passwordFocus,
                              validator: Validators.requiredPassword,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) => _login(),
                              autofillHints: const [AutofillHints.password],
                            ),
                            5.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: () {
                                    context.push(AppRouter.forgotPassword);
                                  },
                                  child: Text(
                                    "Forgot password?",
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontSize: 13.sp,
                                          color: Theme.of(
                                            context,
                                          ).highlightColor,
                                        ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Login button
                    Center(
                      child: BlocBuilder<AuthCubit, AuthState>(
                        builder: (context, state) {
                          return state is AuthLoading
                              ? LoadingBtn()
                              : Btn(title: "Login", onPressed: _login);
                        },
                      ),
                    ),
                    8.verticalSpace,

                    Row(
                      children: [
                        Expanded(child: Divider(height: 1.h)),
                        Expanded(
                          child: Text(
                            " or continue with",
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                        Expanded(child: Divider(height: 1.h)),
                      ],
                    ),
                    8.verticalSpace,

                    // Google button
                    Center(
                      child: DarkBtn(
                        title: "Google",
                        onPressed: () =>
                            context.read<AuthCubit>().signInWithGoogle(),
                      ),
                    ),
                    20.verticalSpace,
                    Center(
                      child: TextButton(
                        onPressed: () => context.push(AppRouter.signUp),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "New to Cinema scope?  ",
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(fontSize: 13.sp),
                            ),
                            Text(
                              "Create an account",
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontSize: 13.sp,
                                    color: Theme.of(context).highlightColor,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
