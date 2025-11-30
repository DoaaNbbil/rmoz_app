import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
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

class RegisterScreen extends StatefulWidget {
  const RegisterScreen();

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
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
                      height: Sizes.s250.h,
                      width: Sizes.s250.w,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                  Text(
                    'إنشاء حساب',
                    style: getBoldStyle(
                      color: AppColors.textDark,
                    ).copyWith(fontSize: FontSize.s24),
                  ),

                  SizedBox(height: Sizes.s40.h),
                  CustomTextField(
                    backgroundColor: ColorManager.white,
                    hint: 'الاسم كامل',

                    textInputType: TextInputType.name,
                    validation: Validator.validateFullName,
                    controller: _nameController,
                  ),
                  SizedBox(height: Sizes.s18.h),

                  CustomTextField(
                    hint: ' الايميل',
                    backgroundColor: ColorManager.white,

                    validation: Validator.validateEmail,
                    textInputType: TextInputType.emailAddress,
                    controller: _emailController,
                  ),
                  SizedBox(height: Sizes.s18.h),
                  CustomTextField(
                    hint: 'كلمة المرور',
                    backgroundColor: ColorManager.white,

                    validation: Validator.validatePassword,
                    isObscured: true,
                    textInputType: TextInputType.text,
                    controller: _passwordController,
                  ),
                  SizedBox(height: Sizes.s50.h),
                  Center(
                    child: SizedBox(
                      height: Sizes.s60.h,
                      width: MediaQuery.sizeOf(context).width * .9,
                      child: CustomElevatedButton(
                        label: 'إنشاء حساب',
                        backgroundColor: AppColors.primary,
                        isStadiumBorder: false,
                        textStyle: getBoldStyle(
                          color: ColorManager.white,
                          fontSize: FontSize.s20,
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
                        'ْهل لديك حساب ؟',
                        style: getSemiBoldStyle(
                          color: AppColors.textDark,
                        ).copyWith(fontSize: FontSize.s16),
                      ),
                      SizedBox(width: Sizes.s8.w),
                      GestureDetector(
                        onTap: () => Navigator.of(
                          context,
                        ).pushReplacementNamed(AppRoutes.login),
                        child: Text(
                          'تسجيل الدخول',
                          style: getSemiBoldStyle(
                            color: AppColors.primary,
                          ).copyWith(fontSize: FontSize.s16),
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
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
