
import 'package:cinema_scope/core/utlis.dart';
import 'package:cinema_scope/core/helper/validator.dart';
import 'package:cinema_scope/core/widget/btn.dart';
import 'package:cinema_scope/core/widget/dark_btn.dart';
import 'package:cinema_scope/core/widget/loading_btn.dart';
import 'package:cinema_scope/core/widget/textfield.dart';
import 'package:cinema_scope/core/routes/app_router.dart';
import 'package:cinema_scope/features/auth/presentation/view_model/auth_cubit_cubit.dart';
import 'package:cinema_scope/features/auth/presentation/view_model/auth_cubit_state.dart';
import 'package:cinema_scope/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

// أضف import ملف S من المسار الموجود عندك.

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final fullName = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final cPassword = TextEditingController();
  final GlobalKey<FormState> form = GlobalKey<FormState>();

  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();
  final cPasswordFocus = FocusNode();

  List<bool> flage = [false, false, false, false];

  int passwordStrength = 0;
  String passwordStrengthText = '';

  @override
  void initState() {
    super.initState();
    password.addListener(_onPasswordChanged);
  }

  void _onPasswordChanged() {
    final text = password.text;
    final s = S.of(context);

    final hasNumber = RegExp(r'[0-9]').hasMatch(text);
    final hasUppercase = RegExp(r'[A-Z]').hasMatch(text);
    final hasLowercase = RegExp(r'[a-z]').hasMatch(text);
    final hasSpecialChar = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(text);
    final hasMinLength = text.length >= 8;

    final conditions = [
      hasLowercase,
      hasUppercase,
      hasNumber,
      hasMinLength,
      hasSpecialChar,
    ];

    final completedConditions = conditions.where((e) => e).length;

    setState(() {
      passwordStrength = (completedConditions * 4 / 5).ceil();

      flage = List.generate(4, (index) => index < passwordStrength);

      if (text.isEmpty) {
        passwordStrengthText = '';
      } else if (passwordStrength <= 1) {
        passwordStrengthText = s.weakStrength;
      } else if (passwordStrength == 2) {
        passwordStrengthText = s.fairStrength;
      } else if (passwordStrength == 3) {
        passwordStrengthText = s.mediumStrength;
      } else {
        passwordStrengthText = s.strongStrength;
      }
    });
  }

  @override
  void dispose() {
    password.removeListener(_onPasswordChanged);
    fullName.dispose();
    email.dispose();
    password.dispose();
    cPassword.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    cPasswordFocus.dispose();
    super.dispose();
  }

  void _signUp() {
    if (!form.currentState!.validate()) return;

    FocusScope.of(context).unfocus();
    context.read<AuthCubit>().signUpWithEmail(
      fullName.text.trim(),
      email.text.trim(),
      password.text,
    );
  }

  void _onAuthState(BuildContext context, AuthState state) {
    if (state is AuthSuccess) {
      TextInput.finishAutofillContext();

      context.go(
        state.user.emailVerified ? AppRouter.appSection : AppRouter.verifyEmail,
      );
    } else if (state is AuthFailure) {
      TextInput.finishAutofillContext(shouldSave: false);
      if (state.message == 'Sign in cancelled') return;
      Utlis.showMessage(state.message, context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);

    final labelStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
      fontSize: 15,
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
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    5.verticalSpace,

                    Row(
                      spacing: 8,
                      children: [
                        Container(
                          height: 36,
                          width: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            color: Theme.of(context).highlightColor,
                          ),
                          child: const Icon(Icons.play_arrow_outlined),
                        ),
                        Text(
                          s.appName,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),

                    25.verticalSpace,

                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        "assets/images/o1.jpg",
                        fit: BoxFit.cover,
                        height: 200.h,
                        width: double.infinity,
                      ),
                    ),

                    25.verticalSpace,

                    Text(
                      s.startYourStory,
                      style: Theme.of(
                        context,
                      ).textTheme.titleMedium?.copyWith(fontSize: 30),
                    ),

                    5.verticalSpace,

                    Text(
                      s.cinemaTailoredToYou,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),

                    25.verticalSpace,

                    AutofillGroup(
                      child: Form(
                        key: form,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(s.fullName, style: labelStyle),
                            10.verticalSpace,
                            TextFiledWidget(
                              hint: s.fullName,
                              controller: fullName,
                              validator: Validators.name,
                              keyboardType: TextInputType.name,
                              textInputAction: TextInputAction.next,
                              onFieldSubmitted: (_) =>
                                  emailFocus.requestFocus(),
                              autofillHints: const [AutofillHints.name],
                            ),
                            10.verticalSpace,

                            Text(s.emailAddress, style: labelStyle),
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

                            Text(s.password, style: labelStyle),
                            10.verticalSpace,
                            TextFiledWidget(
                              hint: s.enterYourPassword,
                              isSecure: true,
                              controller: password,
                              focusNode: passwordFocus,
                              validator: Validators.newPassword,
                              textInputAction: TextInputAction.next,
                              onFieldSubmitted: (_) =>
                                  cPasswordFocus.requestFocus(),
                              autofillHints: const [AutofillHints.newPassword],
                            ),
                            15.verticalSpace,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: List.generate(4, (index) {
                                return AnimatedContainer(
                                  duration: const Duration(milliseconds: 250),
                                  width: 78.w,
                                  height: 4.h,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(2.r),
                                    color: flage[index]
                                        ? Theme.of(context).indicatorColor
                                        : Theme.of(context).disabledColor,
                                  ),
                                );
                              }),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 8.h),
                              child: AnimatedSwitcher(
                                duration: const Duration(milliseconds: 200),
                                child: Text(
                                  passwordStrengthText,
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                    color: passwordStrength <= 1
                                        ? Colors.red
                                        : passwordStrength == 2
                                        ? Colors.orange
                                        : passwordStrength == 3
                                        ? Colors.amber
                                        : Colors.green,
                                  ),
                                ),
                              ),
                            ),
                            10.verticalSpace,

                            Text(s.confirmPassword, style: labelStyle),
                            10.verticalSpace,
                            TextFiledWidget(
                              hint: s.confirmYourPassword,
                              isSecure: true,
                              controller: cPassword,
                              focusNode: cPasswordFocus,
                              validator: Validators.confirmPassword(password),
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) => _signUp(),
                              autofillHints: const [AutofillHints.newPassword],
                            ),
                            8.verticalSpace,
                            Text(
                              s.passwordRequirements,
                              style: Theme.of(
                                context,
                              ).textTheme.titleSmall?.copyWith(fontSize: 13),
                            ),
                            14.verticalSpace,
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                s.prototypePrivacySecurity,
                                style: Theme.of(
                                  context,
                                ).textTheme.titleSmall?.copyWith(fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    16.verticalSpace,
                    Center(
                      child: BlocBuilder<AuthCubit, AuthState>(
                        builder: (context, state) {
                          return state is AuthLoading
                              ? LoadingBtn()
                              : Btn(
                                  title: s.createAnAccount,
                                  onPressed: _signUp,
                                );
                        },
                      ),
                    ),
                    8.verticalSpace,

                    Row(
                      children: [
                        const Expanded(child: Divider(height: 1)),
                        Expanded(
                          child: Text(
                            s.orContinueWith,
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ),
                        const Expanded(child: Divider(height: 1)),
                      ],
                    ),
                    8.verticalSpace,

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
                        onPressed: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go(AppRouter.login);
                          }
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              s.alreadyHaveAnAccount,
                              style: Theme.of(
                                context,
                              ).textTheme.titleMedium?.copyWith(fontSize: 13),
                            ),
                            Text(
                              s.logInWithSpacing,
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    fontSize: 13,
                                    color: Theme.of(context).highlightColor,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    10.verticalSpace,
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
