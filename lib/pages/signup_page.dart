import 'package:material_ui/material_ui.dart';
import 'package:repair_connect/pages/login_page.dart';
import 'package:repair_connect/pages/mobile_onboarding_page.dart';
import 'package:repair_connect/widgets/app_button_widget.dart';
import 'package:repair_connect/widgets/app_text_form_field_widget.dart';

const _pageBackground = Color(0xFFF5F7FB);
const _primaryBlue = Color(0xFF246BFD);
const _navy = Color(0xFF102542);
const _mutedText = Color(0xFF718096);

enum UserRole { customer, technician }

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _cityController = TextEditingController();

  UserRole _selectedRole = UserRole.customer;
  bool _acceptedTerms = false;

  static const _fieldGap = SizedBox(height: 12);

  String get _roleLabel =>
      _selectedRole == UserRole.customer ? 'customer' : 'technician';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _cityController.dispose();
    super.dispose();
  }

  Widget _roleOption(UserRole role, String label) {
    final isSelected = _selectedRole == role;
    return Expanded(
      child: Material(
        color: isSelected ? const Color(0xFFEDF4FF) : Colors.white,
        borderRadius: BorderRadius.circular(10),
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () => setState(() => _selectedRole = role),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected ? _primaryBlue : _mutedText,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _createAccount() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please agree to the Terms of Service and Privacy Policy.',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Account registration is not connected yet.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => const MobilOnboardingPage(),
            ),
          ),
        ),
        title: const Text(
          'Create account',
          style: TextStyle(
            color: _navy,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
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
              decoration: const BoxDecoration(color: _pageBackground),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Let's get connected.",
                    style: TextStyle(
                      color: _navy,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Join your local repair community.',
                    style: TextStyle(color: _mutedText, fontSize: 13),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        _roleOption(UserRole.customer, 'Customer'),
                        _roleOption(UserRole.technician, 'Technician'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppTextFormFieldWidget(
                    label: 'Full name *',
                    controller: _nameController,
                    height: 44,
                    labelGap: 4,
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Enter your full name'
                        : null,
                  ),
                  _fieldGap,
                  AppTextFormFieldWidget(
                    label: 'Email address *',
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
                    label: 'Mobile number *',
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    height: 44,
                    labelGap: 4,
                    prefixIcon: const Padding(
                      padding: EdgeInsets.only(left: 12, right: 8),
                      child: Text('+977'),
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Enter your mobile number'
                        : null,
                  ),
                  _fieldGap,
                  AppTextFormFieldWidget(
                    label: 'Password *',
                    controller: _passwordController,
                    obscureText: true,
                    height: 44,
                    labelGap: 4,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Enter a password';
                      }
                      if (!RegExp(r'^(?=.*\d)(?=.*[^A-Za-z0-9]).{8,}$')
                          .hasMatch(value)) {
                        return 'Use 8+ characters with a number and a symbol';
                      }
                      return null;
                    },
                  ),
                  const Padding(
                    padding: EdgeInsets.only(top: 5),
                    child: Text(
                      'Use 8+ characters with a number and a symbol.',
                      style: TextStyle(color: _mutedText, fontSize: 11),
                    ),
                  ),
                  _fieldGap,
                  AppTextFormFieldWidget(
                    label: 'City *',
                    controller: _cityController,
                    height: 44,
                    labelGap: 4,
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Enter your city'
                        : null,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Checkbox(
                        value: _acceptedTerms,
                        onChanged: (value) =>
                            setState(() => _acceptedTerms = value ?? false),
                        activeColor: _primaryBlue,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: const VisualDensity(
                          horizontal: -4,
                          vertical: -4,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Expanded(
                        child: Text.rich(
                          TextSpan(
                            style: TextStyle(color: _mutedText, fontSize: 11),
                            children: [
                              TextSpan(text: 'I agree to the '),
                              TextSpan(
                                text: 'Terms of Service',
                                style: TextStyle(color: _primaryBlue),
                              ),
                              TextSpan(text: ' and '),
                              TextSpan(
                                text: 'Privacy Policy.',
                                style: TextStyle(color: _primaryBlue),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  AppButtonWidget(
                    label: 'Create $_roleLabel account',
                    onPressed: _createAccount,
                    height: 44,
                    borderRadius: 9,
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDF4FF),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.info_outline,
                          color: _primaryBlue,
                          size: 18,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _selectedRole == UserRole.customer
                                ? 'Joining as a technician?\nSelect Technician to add your skills, service areas and verification details.'
                                : 'Joining as a customer?\nSelect Customer to find trusted repair services in your area.',
                            style: const TextStyle(
                              color: _mutedText,
                              fontSize: 11,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppButtonWidget(
                    label: 'Already registered? Sign in',
                    variant: AppButtonVariant.secondary,
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const LoginPage(),
                      ),
                    ),
                    height: 44,
                    borderRadius: 9,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
