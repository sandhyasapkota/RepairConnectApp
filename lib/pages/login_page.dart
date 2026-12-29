import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/pages/dashboard_page.dart';
import 'package:repair_connect/pages/signup_page.dart';
import 'package:repair_connect/theme/theme_data.dart';
import 'package:repair_connect/widgets/app_button_widget.dart';
import 'package:repair_connect/widgets/app_text_form_field_widget.dart';

enum _AccountType { customer, technician }

class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
    this.onBack,
    this.onSignIn,
    this.onForgotPassword,
    this.onCreateAccount,
  });

  final VoidCallback? onBack;
  final VoidCallback? onSignIn;
  final VoidCallback? onForgotPassword;
  final VoidCallback? onCreateAccount;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  _AccountType _accountType = _AccountType.customer;
  bool _rememberMe = true;

  static const _gap = SizedBox(height: 16);
  static const _fieldGap = SizedBox(height: 12);

  String get _accountName =>
      _accountType == _AccountType.customer ? 'customer' : 'technician';

  void _signIn() {
    if (!_formKey.currentState!.validate()) return;
    if (widget.onSignIn != null) {
      widget.onSignIn!();
      return;
    }

    Navigator.of(context)
        .push(MaterialPageRoute(builder: (context) => const DashboardPage()));
  }

  void _selectAccount(_AccountType accountType) {
    setState(() {
      _accountType = accountType;
    });
  }

  void _setRememberMe(bool? value) {
    setState(() {
      _rememberMe = value ?? false;
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          onPressed: widget.onBack ?? () => Navigator.of(context).maybePop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Sign in'),
      ),
      body: SafeArea(
        top: false,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(14),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(color: AppColors.background),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/images/logo.png',
                        width: 36,
                        height: 36,
                      ),
                      const SizedBox(width: 9),
                      const Text(
                        'RepairConnect',
                        style: TextStyle(
                          color: AppColors.navy,
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  _gap,
                  const Text(
                    'Welcome back.',
                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Your repairs, all in one place.',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 13,
                    ),
                  ),
                  _gap,
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        _accountButton('Customer', _AccountType.customer),
                        _accountButton('Technician', _AccountType.technician),
                      ],
                    ),
                  ),
                  _gap,
                  Text(
                    'Signing in to your $_accountName account',
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 13,
                    ),
                  ),
                  _fieldGap,
                  AppTextFormFieldWidget(
                    label: 'Email address',
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    height: 44,
                    labelGap: 4,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Enter your email address';
                      }
                      if (!value.contains('@')) return 'Enter a valid email';
                      return null;
                    },
                  ),
                  _fieldGap,
                  AppTextFormFieldWidget(
                    label: 'Password',
                    controller: _passwordController,
                    obscureText: true,
                    height: 44,
                    labelGap: 4,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter your password';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          children: [
                            Checkbox(
                              value: _rememberMe,
                              onChanged: _setRememberMe,
                              activeColor: AppColors.secondaryText,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                              visualDensity: const VisualDensity(
                                horizontal: -4,
                                vertical: -4,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Flexible(
                              child: Text(
                                'Remember me',
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: AppColors.secondaryText,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: widget.onForgotPassword,
                        style: TextButton.styleFrom(
                          minimumSize: Size.zero,
                          padding: EdgeInsets.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text('Forgot password?'),
                      ),
                    ],
                  ),
                  _gap,
                  AppButtonWidget(
                    label: 'Sign in as $_accountName',
                    variant: AppButtonVariant.primary,
                    onPressed: _signIn,
                    height: 44,
                    borderRadius: 9,
                  ),
                  _gap,
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.selectedSurface,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.info_outline,
                          color: AppColors.primary,
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            'Here to offer repairs? Choose Technician above to '
                            'access your jobs and quotations.',
                            style: TextStyle(
                              color: AppColors.secondaryText,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _gap,
                  AppButtonWidget(
                    label: 'Create an account',
                    variant: AppButtonVariant.secondary,
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => const SignupPage(),
                        ),
                      );
                    },
                    height: 44,
                    borderRadius: 9,
                  ),
                  const SizedBox(height: 16),
                  const Center(
                    child: Text(
                      'Secure access for customers and local experts.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _accountButton(String title, _AccountType accountType) {
    final selected = _accountType == accountType;

    return Expanded(
      child: Material(
        color: selected ? AppColors.selectedSurface : AppColors.surface,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => _selectAccount(accountType),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Center(
              child: Text(
                title,
                style: TextStyle(
                  color: selected ? AppColors.primary : AppColors.secondaryText,
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
