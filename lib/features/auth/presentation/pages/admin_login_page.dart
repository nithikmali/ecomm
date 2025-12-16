import 'package:ecomm/config/theme/theme.dart';
import 'package:ecomm/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:ecomm/utils/widgets/text_field_component.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../../../../utils/enums/enums.dart';
import '../../../../utils/widgets/custom_button_widget.dart';

class AdminLoginPage extends HookWidget {
  const AdminLoginPage({super.key});

  // 2. The entire logic is now in the build method
  @override
  Widget build(BuildContext context) {
    // 3. Replace state variables and controllers with hooks
    final emailController = useTextEditingController();
    final otpController = useTextEditingController();
    final formKey = useMemoized(() => GlobalKey<FormState>(), []);
    final emailFocusNode = useFocusNode();
    final otpFocusNode = useFocusNode();
    // Replace StatefulWidget's local state (_isLoading) with useState
    final isLoading = useState(false);

    // 4. Wrap _handleSubmit with useCallback to prevent unnecessary rebuilds
    // and recreate it only when its dependencies change.
    final handleSubmit = useCallback((AuthState state) {
      // Use the .value property for TextEditingController and useState
      final emailText = emailController.text.trim();
      final otpText = otpController.text.trim();

      // Validate based on current state
      if (state.loginRequested) {
        // Verify OTP flow - validate both fields
        if (emailText.isEmpty) {
          Fluttertoast.showToast(
            msg: "Email is required",
            backgroundColor: Colors.red,
          );
          return;
        }
        if (otpText.isEmpty) {
          Fluttertoast.showToast(
            msg: "OTP is required",
            backgroundColor: Colors.red,
          );
          return;
        }

        // Update state using .value
        isLoading.value = true;
        context.read<AuthBloc>().add(
          VerifyEvent(
            email: emailText,
            otp: otpText,
          ),
        );
      } else {
        // Login flow - validate only email
        if (emailText.isEmpty) {
          Fluttertoast.showToast(
            msg: "Email is required",
            backgroundColor: Colors.red,
          );
          return;
        }

        final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
        if (!emailRegex.hasMatch(emailText)) {
          Fluttertoast.showToast(
            msg: "Enter a valid email address",
            backgroundColor: Colors.red,
          );
          return;
        }

        // Update state using .value
        isLoading.value = true;
        context.read<AuthBloc>().add(
          LoginEvent(email: emailText),
        );
      }
    }, [emailController, otpController]);


    // 5. Use BlocConsumer as before
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (BuildContext context, AuthState state) {
        // Stop loading when state changes
        // Access state using .value
        if (isLoading.value) {
          isLoading.value = false;
        }

        // Handle OTP sent successfully
        if (state.loginRequested) {
          // Focus on OTP field after login request
          Future.delayed(const Duration(milliseconds: 100), () {
            otpFocusNode.requestFocus();
          });
        }

        // Handle authentication success (uncommented for conversion completeness)
        // state.userEntity?.maybeWhen(
        //   success: (data) {
        //     createLog("User role is ${data.role}");
        //     if (data.role?.toLowerCase() == 'admin' || data.role?.toLowerCase() == 'superadmin') {
        //       context.go('/admin/dashboard');
        //     } else {
        //       Fluttertoast.showToast(
        //         msg: "Access denied. Admin role required.",
        //         backgroundColor: Colors.orange,
        //       );
        //       context.go('/home');
        //     }
        //   },
        //   error: (message, code) {
        //     ScaffoldMessenger.of(context).showSnackBar(
        //       SnackBar(
        //         content: Text(message),
        //         backgroundColor: Colors.red,
        //         behavior: SnackBarBehavior.floating,
        //         margin: const EdgeInsets.all(16),
        //         shape: RoundedRectangleBorder(
        //           borderRadius: BorderRadius.circular(8),
        //         ),
        //       ),
        //     );
        //   },
        //   orElse: () {},
        // );
      },
      builder: (BuildContext context, AuthState state) {
        return Scaffold(
          backgroundColor: Colors.grey[50],
          appBar: AppBar(
            title: const Text("Admin Login"),
            centerTitle: true,
            elevation: 0,
          ),
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Container(
                constraints: const BoxConstraints(maxWidth: 500),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Header
                      Icon(
                        Icons.admin_panel_settings_outlined,
                        size: 64,
                        color: AppColors.colorPrimary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        state.loginRequested
                            ? "Verify OTP"
                            : "Welcome Back",
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        state.loginRequested
                            ? "Enter the OTP sent to ${emailController.text.trim()}"
                            : "Enter your email to receive OTP",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Email Field
                      CustomTextField(
                        hint: 'admin@example.com',
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: state.loginRequested
                            ? TextInputAction.next
                            : TextInputAction.done,
                        borderColor: AppColors.secondaryText,
                        focusedBorderColor: AppColors.colorPrimary,
                        validationType: ValidationType.email,
                        label: "Email Address",
                        enabled: !state.loginRequested, // Disable email field after OTP sent
                        isEnabled: !state.loginRequested,
                        focusNode: emailFocusNode,
                        // Call _handleSubmit with the current state
                        onSubmitted: !state.loginRequested
                            ? (_) => handleSubmit(state)
                            : null,
                        leading: Icon(
                          Icons.email_outlined,
                          color: state.loginRequested
                              ? Colors.grey
                              : AppColors.colorPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // OTP Field - Only visible when login requested
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: state.loginRequested ? null : 0,
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 300),
                          opacity: state.loginRequested ? 1.0 : 0.0,
                          child: state.loginRequested
                              ? Column(
                            children: [
                              CustomTextField(
                                hint: 'Enter 6-digit OTP',
                                controller: otpController,
                                keyboardType: TextInputType.number,
                                textInputAction: TextInputAction.done,
                                borderColor: AppColors.secondaryText,
                                focusedBorderColor: AppColors.colorPrimary,
                                validationType: ValidationType.required,
                                label: "OTP",
                                enabled: true,
                                isEnabled: true,
                                focusNode: otpFocusNode,
                                maxLength: 6,
                                onSubmitted: (_) => handleSubmit(state), // Call _handleSubmit
                                leading: const Icon(
                                  Icons.lock_outline,
                                  color: AppColors.colorPrimary,
                                ),
                              ),
                              const SizedBox(height: 12),
                              // Resend OTP option
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  TextButton.icon(
                                    // Use .value to check isLoading
                                    onPressed: isLoading.value
                                        ? null
                                        : () {
                                      otpController.clear();
                                      // Update state using .value
                                      isLoading.value = true;
                                      context.read<AuthBloc>().add(
                                        LoginEvent(
                                          email: emailController.text.trim(),
                                        ),
                                      );
                                    },
                                    icon: const Icon(Icons.refresh, size: 18),
                                    label: const Text("Resend OTP"),
                                    style: TextButton.styleFrom(
                                      foregroundColor: AppColors.colorPrimary,
                                    ),
                                  ),
                                  TextButton.icon(
                                    // Use .value to check isLoading
                                    onPressed: isLoading.value
                                        ? null
                                        : () {
                                      emailController.clear();
                                      otpController.clear();
                                      context.read<AuthBloc>().add(
                                        LoginEvent(email: ""),
                                      );
                                    },
                                    icon: const Icon(Icons.edit, size: 18),
                                    label: const Text("Change Email"),
                                    style: TextButton.styleFrom(
                                      foregroundColor: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                            ],
                          )
                              : const SizedBox.shrink(),
                        ),
                      ),

                      // Submit Button
                      const SizedBox(height: 8),
                      CustomButton(
                        // Use .value for isLoading
                        isLoading: isLoading.value,
                        // Call _handleSubmit with the current state
                        onPressed: isLoading.value
                            ? null
                            : () => handleSubmit(state),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              state.loginRequested ? 'Verify OTP' : 'Send OTP',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(
                              state.loginRequested
                                  ? Icons.check_circle_outline
                                  : Icons.arrow_forward,
                              size: 20,
                            ),
                          ],
                        ),
                      ),

                      // Info message
                      if (!state.loginRequested) ...[
                        const SizedBox(height: 24),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.blue[200]!,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                color: Colors.blue[700],
                                size: 20,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  "We'll send a 6-digit OTP to your email address",
                                  style: TextStyle(
                                    color: Colors.blue[700],
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}