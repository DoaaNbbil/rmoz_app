import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:rmoz_app/core/resources/assets_manager.dart';
import 'package:rmoz_app/core/resources/color_manager.dart';
import 'package:rmoz_app/core/resources/font_manager.dart';
import 'package:rmoz_app/core/resources/styles_manager.dart';
import 'package:rmoz_app/core/resources/values_manager.dart';
import 'package:rmoz_app/core/routes/app_routes.dart';
import 'package:rmoz_app/core/theme/app_theme.dart';
import 'package:rmoz_app/core/utils/validator.dart';
import 'package:rmoz_app/core/widgets/custom_elevated_button.dart';
import 'package:rmoz_app/core/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen();

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Insets.s20.sp),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: Sizes.s40.h),
                  Center(
                    child: Image.asset(
                      'assets/images/Rmoz.png',
                      height: Sizes.s135.h,
                      width: Sizes.s250.w,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                  SizedBox(height: Sizes.s40.h),
                  Text(
                    'تسجيل دخول ',
                    style: getBoldStyle(
                      color: AppColors.textDark,
                    ).copyWith(fontSize: FontSize.s24),
                  ),

                  SizedBox(height: Sizes.s28.h),
                  CustomTextField(
                    backgroundColor: ColorManager.white,
                    hint: 'البريد الإلكتروني',

                    textInputType: TextInputType.emailAddress,
                    validation: Validator.validateEmail,
                    controller: _emailController,
                  ),
                  SizedBox(height: Sizes.s28.h),
                  CustomTextField(
                    hint: 'كلمة المرور',
                    backgroundColor: ColorManager.white,

                    validation: Validator.validatePassword,
                    isObscured: true,
                    textInputType: TextInputType.text,
                    controller: _passwordController,
                  ),
                  SizedBox(height: Sizes.s8.h),
                  Row(
                    children: [
                      const Spacer(),
                      GestureDetector(
                        onTap: () {},
                        child: Text(
                          'نسيت كلمة المرور؟',
                          style: getMediumStyle(
                            color: AppColors.textDark,
                          ).copyWith(fontSize: FontSize.s18),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: Sizes.s60.h),
                  Center(
                    child: SizedBox(
                      child: CustomElevatedButton(
                        label: 'تسجيل الدخول',
                        backgroundColor: AppColors.primary,

                        isStadiumBorder: false,
                        textStyle: getBoldStyle(
                          color: ColorManager.white,
                          fontSize: FontSize.s18,
                        ),
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            Navigator.pushReplacementNamed(
                              context,
                              AppRoutes.categories,
                            );
                          }
                        },
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "ليس لديك حساب ؟",
                        style: getSemiBoldStyle(
                          color: AppColors.textDark,
                        ).copyWith(fontSize: FontSize.s16),
                      ),
                      SizedBox(width: Sizes.s8.w),
                      GestureDetector(
                        onTap: () => Navigator.of(
                          context,
                        ).pushReplacementNamed(AppRoutes.register),
                        child: Text(
                          'إنشاء حساب ',
                          style: getSemiBoldStyle(color: AppColors.primary)
                              .copyWith(
                                fontSize: FontSize.s16,
                                decoration: TextDecoration.underline,
                              ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
