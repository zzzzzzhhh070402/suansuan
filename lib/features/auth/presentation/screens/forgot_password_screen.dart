import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _phoneController = TextEditingController();
  final _codeController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _codeController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('忘记密码')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Text('重置密码', style: theme.textTheme.displayLarge),
              const SizedBox(height: 8),
              Text(
                '输入手机号和验证码设置新密码',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),
              AppTextField(
                label: '手机号',
                hint: '请输入注册手机号',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                prefixIcon: const Icon(Icons.phone_android_outlined),
              ),
              const SizedBox(height: AppSpacing.xxl),
              AppTextField(
                label: '验证码',
                hint: '请输入验证码',
                controller: _codeController,
                keyboardType: TextInputType.number,
                prefixIcon: const Icon(Icons.pin_outlined),
                suffixIcon: TextButton(
                  onPressed: _isLoading ? null : () {},
                  child: const Text('获取验证码'),
                ),
              ),
              const SizedBox(height: AppSpacing.xxl),
              AppTextField(
                label: '新密码',
                hint: '请设置新密码（至少8位）',
                controller: _passwordController,
                obscureText: true,
                prefixIcon: const Icon(Icons.lock_outlined),
              ),
              const SizedBox(height: AppSpacing.xxxl),
              AppButton.primary(
                label: '重置密码',
                loading: _isLoading,
                onPressed: _isLoading ? null : _handleReset,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleReset() async {
    setState(() => _isLoading = true);
    try {
      await Future.delayed(const Duration(seconds: 1)); // Simulate
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('密码重置成功，请登录')),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
