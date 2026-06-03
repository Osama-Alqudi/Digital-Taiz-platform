import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_state.dart';
import '../core/app_theme.dart';
import '../core/mock_data.dart';
import '../core/appprovider.dart';

class Routes {
  static const welcome = '/';
  static const login = '/login';
  static const createAccount = '/create-account';
  static const forgotPassword = '/forgot-password';
  static const verifyPhone = '/verify-phone';
  static const citizenHome = '/citizen-home';
  static const serviceDetails = '/service-details';
  static const newRequest = '/new-request';
  static const report = '/report';
  static const tracking = '/tracking';
  static const requestDetails = '/request-details';
  static const editProfile = '/edit-profile';
  static const settings = '/settings';
  static const staffDashboard = '/staff-dashboard';
  static const staffRequests = '/staff-requests';
  static const staffRequestDetails = '/staff-request-details';
  static const adminDashboard = '/admin-dashboard';
  static const manageAgencies = '/manage-agencies';
  static const manageServices = '/manage-services';
  static const manageUsers = '/manage-users';
  static const reports = '/reports';
}

class AppScreens {
  static Map<String, WidgetBuilder> get routes => {
        Routes.login: (_) => const LoginScreen(),
        Routes.createAccount: (_) => const CreateAccountScreen(),
        Routes.forgotPassword: (_) => const ForgotPasswordScreen(),
        Routes.verifyPhone: (_) => const VerifyPhoneScreen(),
        Routes.citizenHome: (_) => const CitizenHomeShell(),
        Routes.serviceDetails: (_) => const ServiceDetailsScreen(),
        Routes.newRequest: (_) => const NewRequestScreen(),
        Routes.report: (_) => const ReportScreen(),
        Routes.tracking: (_) => const TrackingScreen(),
        Routes.editProfile: (_) => const EditProfileScreen(),
        Routes.settings: (_) => const SettingsScreen(),
        Routes.staffDashboard: (_) => const StaffDashboardScreen(),
        Routes.staffRequests: (_) => const StaffRequestsScreen(),
        Routes.adminDashboard: (_) => const AdminDashboardScreen(),
        Routes.manageAgencies: (_) => const ManageAgenciesScreen(),
        Routes.manageServices: (_) => const ManageServicesScreen(),
        Routes.manageUsers: (_) => const ManageUsersScreen(),
        Routes.reports: (_) => const ReportsScreen(),
      };
}

Color borderOf(BuildContext context) => Theme.of(context).brightness == Brightness.dark
    ? AppColors.darkBorder
    : AppColors.border;

class LightBackground extends StatelessWidget {
  const LightBackground({super.key});
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkBg : AppColors.lightBg,
      ),
    );
  }
}

class PageScaffold extends StatelessWidget {
  const PageScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.showBack = true,
  });
  final String title, subtitle;
  final Widget child;
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Stack(
        children: [
          const LightBackground(),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
                  decoration: BoxDecoration(
                    color: theme.brightness == Brightness.dark ? AppColors.darkTop : AppColors.lightTop,
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(32),
                      bottomRight: Radius.circular(32),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          if (showBack)
                            IconButton.filledTonal(
                              onPressed: () => Navigator.pop(context),
                              icon: const Icon(Icons.arrow_back_rounded),
                            ),
                          if (showBack) const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              title,
                              style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodyMedium?.copyWith(color: theme.hintColor),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(22),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
    this.isPassword = false,
    this.maxLines = 1,
    this.validator,
  });
  final TextEditingController controller;
  final String label, hint;
  final IconData icon;
  final bool isPassword;
  final int maxLines;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
      ),
    );
  }
}

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.title, required this.subtitle});
  final String title, subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 40),
        Text(title, style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900, color: AppColors.primary)),
        const SizedBox(height: 6),
        Text(subtitle, style: theme.textTheme.bodyLarge?.copyWith(color: theme.hintColor)),
        const SizedBox(height: 32),
      ],
    );
  }
}

class ServiceCard extends StatelessWidget {
  const ServiceCard({super.key, required this.service, required this.onTap});
  final ServiceItem service;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: borderOf(context)),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: service.color.withOpacity(.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(service.icon, color: service.color, size: 26),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(service.title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                  const SizedBox(height: 4),
                  Text(service.subtitle, style: TextStyle(color: theme.hintColor, fontSize: 13)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: theme.hintColor),
          ],
        ),
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.label, required this.color});
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w900),
      ),
    );
  }
}

class RequestTile extends StatelessWidget {
  const RequestTile({super.key, required this.request, required this.onTap});
  final RequestItem request;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: borderOf(context)),
        ),
        child: Row(
          children: [
            Icon(request.icon, color: request.color, size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(request.title, style: const TextStyle(fontWeight: FontWeight.w900)),
                  const SizedBox(height: 4),
                  Text('تتبع: ${request.tracking} • ${request.agency}', style: TextStyle(color: theme.hintColor, fontSize: 12)),
                ],
              ),
            ),
            StatusChip(label: request.status, color: request.color),
          ],
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title, required this.actionText, required this.onActionTap});
  final String title, actionText;
  final VoidCallback onActionTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
        TextButton(onPressed: onActionTap, child: Text(actionText, style: const TextStyle(fontWeight: FontWeight.w900))),
      ],
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Stack(
        children: [
          const LightBackground(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Spacer(),
                  Center(
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [AppColors.primary, AppColors.accent]),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: const Icon(Icons.account_balance_rounded, color: Colors.white, size: 48),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'بوابة تعز الرقمية',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'منصتكم الموحدة لإنجاز المعاملات الحكومية الذكية ودعم مجتمع مدينة تعز بكل كفاءة وسهولة',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(color: theme.hintColor, height: 1.5),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, Routes.login),
                    child: const Text('تسجيل الدخول', style: TextStyle(fontWeight: FontWeight.w900)),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => Navigator.pushNamed(context, Routes.createAccount),
                    child: const Text('إنشاء حساب جديد', style: TextStyle(fontWeight: FontWeight.w900)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phone = TextEditingController();
  final _pass = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _phone.dispose();
    _pass.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState?.validate() ?? false) {
      if (_phone.text == "111") {
        Navigator.pushNamed(context, Routes.adminDashboard);
      } else if (_phone.text == "222") {
        Navigator.pushNamed(context, Routes.staffDashboard);
      } else {
        Navigator.pushNamed(context, Routes.citizenHome);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const LightBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AuthHeader(title: 'مرحباً بك مجدداً', subtitle: 'قم بتسجيل الدخول لمتابعة خدماتك الرقمية.'),
                    AppTextField(
                      controller: _phone,
                      label: 'رقم الهاتف أو كود التحقق',
                      hint: 'أدخل الرقم (المواطن عادي، 222 موظف، 111 مدير)',
                      icon: Icons.phone_android_rounded,
                      validator: (v) => (v ?? '').isEmpty ? 'يرجى إدخال الحقل المطلوب' : null,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _pass,
                      label: 'كلمة المرور',
                      hint: 'أدخل كلمة المرور الخاصة بك',
                      icon: Icons.lock_outline_rounded,
                      isPassword: true,
                      validator: (v) => (v ?? '').length < 4 ? 'كلمة المرور قصيرة جداً' : null,
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: TextButton(
                        onPressed: () => Navigator.pushNamed(context, Routes.forgotPassword),
                        child: const Text('نسيت كلمة المرور؟'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _login,
                      child: const Text('دخول للمنصة', style: TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});
  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _pass = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _pass.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const LightBackground(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const AuthHeader(title: 'إنشاء حساب جديد', subtitle: 'سجل بياناتك للانضمام إلى بوابة تعز الذكية.'),
                    AppTextField(
                      controller: _name,
                      label: 'الاسم الكامل',
                      hint: 'أدخل اسمك الرباعي كما في الهوية',
                      icon: Icons.person_outline_rounded,
                      validator: (v) => (v ?? '').isEmpty ? 'يرجى إدخال اسمك الكامل' : null,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _phone,
                      label: 'رقم الهاتف',
                      hint: '7xxxxxxxx',
                      icon: Icons.phone_android_rounded,
                      validator: (v) => (v ?? '').isEmpty ? 'يرجى إدخال رقم الهاتف' : null,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _pass,
                      label: 'كلمة المرور',
                      hint: 'اختر كلمة مرور قوية',
                      icon: Icons.lock_outline_rounded,
                      isPassword: true,
                      validator: (v) => (v ?? '').length < 6 ? 'يجب أن تكون 6 خانات فأكثر' : null,
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          Navigator.pushNamed(context, Routes.verifyPhone);
                        }
                      },
                      child: const Text('تسجيل الحساب', style: TextStyle(fontWeight: FontWeight.w900)),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});
  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _phone = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageScaffold(
        title: 'استعادة الحساب',
        subtitle: 'أدخل رقم هاتفك المسجل لاستعادة كلمة المرور.',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AppTextField(controller: _phone, label: 'رقم الهاتف', hint: '7xxxxxxxx', icon: Icons.phone_android_rounded),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, Routes.verifyPhone),
              child: const Text('إرسال كود التحقق', style: TextStyle(fontWeight: FontWeight.w900)),
            ),
          ],
        ),
      ),
    );
  }
}

class VerifyPhoneScreen extends StatelessWidget {
  const VerifyPhoneScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'رمز التأكيد',
      subtitle: 'أدخل الرمز المرسل إلى هاتفك عبر SMS لحماية الحساب.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              SizedBox(width: 60, child: TextField(textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold), keyboardType: TextInputType.number)),
              SizedBox(width: 60, child: TextField(textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold), keyboardType: TextInputType.number)),
              SizedBox(width: 60, child: TextField(textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold), keyboardType: TextInputType.number)),
              SizedBox(width: 60, child: TextField(textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold), keyboardType: TextInputType.number)),
            ],
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, Routes.citizenHome),
            child: const Text('تأكيد وتفعيل الحساب', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
        ],
      ),
    );
  }
}

class CitizenHomeShell extends StatefulWidget {
  const CitizenHomeShell({super.key});
  @override
  State<CitizenHomeShell> createState() => _CitizenHomeShellState();
}

class _CitizenHomeShellState extends State<CitizenHomeShell> {
  int _index = 0;
  final _screens = [
    const DashboardScreen(),
    const ServicesScreen(),
    const MyRequestsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (v) => setState(() => _index = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.explore_rounded), label: 'الرئيسية'),
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'الخدمات'),
          NavigationDestination(icon: Icon(Icons.assignment_rounded), label: 'طلباتي'),
          NavigationDestination(icon: Icon(Icons.person_rounded), label: 'الملف'),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final requests = context.watch<AppProvider>().requests;
    final services = context.watch<AppProvider>().services;

    final activeCount = requests.where((r) => r.status != 'تم الرد' && r.status != 'مكتمل').length;
    final processedCount = requests.where((r) => r.status == 'قيد المعالجة').length;

    return SafeArea(
      child: Stack(
        children: [
          const LightBackground(),
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [AppColors.primary, AppColors.accent]),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(Icons.account_balance_rounded, color: Colors.white, size: 29),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('بوابة تعز الرقمية', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900)),
                          Text('خدماتك الحكومية في مكان واحد', style: theme.textTheme.bodyMedium),
                        ],
                      ),
                    ),
                    IconButton.filledTonal(
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationsScreen())),
                      icon: const Icon(Icons.notifications_rounded),
                    )
                  ],
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [AppColors.primary, AppColors.primaryDark]),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('مرحبًا بك،', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text('تابع معاملاتك واطلب خدماتك بسهولة', style: theme.textTheme.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(child: _MetricBox('طلبات نشطة', activeCount.toString(), Icons.assignment_turned_in_rounded)),
                          const SizedBox(width: 10),
                          Expanded(child: _MetricBox('قيد المعالجة', processedCount.toString(), Icons.schedule_rounded)),
                        ],
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                SectionHeader(title: 'الخدمات السريعة', actionText: 'عرض الكل', onActionTap: () {}),
                const SizedBox(height: 12),
                for (final s in services.take(3)) ...[
                  ServiceCard(service: s, onTap: () => Navigator.pushNamed(context, Routes.serviceDetails)),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: 8),
                SectionHeader(title: 'آخر الطلبات', actionText: 'المزيد', onActionTap: () {}),
                const SizedBox(height: 12),
                if (requests.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: Text('لا توجد طلبات مقدمة حالياً.', textAlign: TextAlign.center, style: TextStyle(color: theme.hintColor)),
                  )
                else
                  for (final r in requests.take(3)) ...[
                    RequestTile(request: r, onTap: () => Navigator.pushNamed(context, Routes.requestDetails)),
                    const SizedBox(height: 10),
                  ]
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _MetricBox extends StatelessWidget {
  const _MetricBox(this.label, this.value, this.icon);
  final String label, value;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white.withOpacity(.12), borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900)),
              Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          )
        ],
      ),
    );
  }
}

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final services = context.watch<AppProvider>().services;
    return PageScaffold(
      title: 'الخدمات الرقمية',
      subtitle: 'اختر الخدمة الحكومية المطلوبة لتقديم معاملتك مباشرة.',
      showBack: false,
      child: Column(
        children: [
          for (final s in services) ...[
            ServiceCard(service: s, onTap: () => Navigator.pushNamed(context, Routes.serviceDetails)),
            const SizedBox(height: 10),
          ]
        ],
      ),
    );
  }
}

class ServiceDetailsScreen extends StatelessWidget {
  const ServiceDetailsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'تفاصيل الخدمة',
      subtitle: 'الأحوال المدنية • طلب مراجعة بيانات',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: borderOf(context)),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('الشروط والمتطلبات', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
                SizedBox(height: 10),
                _InfoRow('1', 'صورة من البطاقة الشخصية أو العائلية الإلكترونية.'),
                _InfoRow('2', 'ملء الاستمارة المخصصة للتعديل بدقة بالغة.'),
                _InfoRow('3', 'حضور صاحب الشأن أو من ينوب عنه قانوناً بموجب توكيل رسمي.'),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, Routes.newRequest),
            child: const Text('البدء في الخدمة وتقديم الطلب', style: TextStyle(fontWeight: FontWeight.w900)),
          )
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(this.num, this.text);
  final String num, text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 11, backgroundColor: AppColors.primarySoft, child: Text(num, style: const TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.bold))),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(height: 1.5))),
        ],
      ),
    );
  }
}

class NewRequestScreen extends StatefulWidget {
  const NewRequestScreen({super.key});
  @override
  State<NewRequestScreen> createState() => _NewRequestScreenState();
}

class _NewRequestScreenState extends State<NewRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _desc = TextEditingController();
  String _agency = 'الأحوال المدنية';
  String _priority = 'عادي';

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    super.dispose();
  }

  void _submitRequest(BuildContext context) {
    if (_formKey.currentState?.validate() ?? false) {
      final provider = Provider.of<AppProvider>(context, listen: false);
      
      final newRequest = RequestItem(
        _title.text,
        'TDG-2026-000${100 + provider.requests.length}',
        _agency,
        'جديد',
        '13 مايو 2026',
        Icons.description_rounded,
        Colors.blue,
      );

      provider.addRequest(newRequest);
      Navigator.pushNamed(context, Routes.citizenHome);
    }
  }

  @override
  Widget build(BuildContext context) {
    final agencies = context.watch<AppProvider>().agencies;
    return PageScaffold(
      title: 'تقديم طلب جديد',
      subtitle: 'املأ البيانات المطلوبة وسيتم توجيه الطلب للجهة المختصة.',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: _agency,
              decoration: const InputDecoration(prefixIcon: Icon(Icons.account_balance_rounded), labelText: 'الجهة المختصة'),
              items: agencies.map((a) => DropdownMenuItem(value: a, child: Text(a))).toList(),
              onChanged: (v) => setState(() => _agency = v ?? _agency),
            ),
            const SizedBox(height: 14),
            AppTextField(
              controller: _title,
              label: 'عنوان الطلب',
              hint: 'مثال: طلب مراجعة بيانات',
              icon: Icons.title_rounded,
              validator: (v) => (v ?? '').isEmpty ? 'يرجى إدخال عنوان الطلب' : null,
            ),
            const SizedBox(height: 14),
            AppTextField(
              controller: _desc,
              label: 'تفاصيل الطلب',
              hint: 'اكتب تفاصيل الطلب بوضوح',
              icon: Icons.description_rounded,
              maxLines: 5,
              validator: (v) => (v ?? '').length < 10 ? 'يرجى كتابة تفاصيل أوضح' : null,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              value: _priority,
              decoration: const InputDecoration(prefixIcon: Icon(Icons.flag_rounded), labelText: 'الأولوية'),
              items: const [
                DropdownMenuItem(value: 'عادي', child: Text('عادي')),
                DropdownMenuItem(value: 'مهم', child: Text('مهم')),
                DropdownMenuItem(value: 'عاجل', child: Text('عاجل'))
              ],
              onChanged: (v) => setState(() => _priority = v ?? _priority),
            ),
            const SizedBox(height: 14),
            _AttachBox(),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _submitRequest(context),
              child: const Text('إرسال الطلب', style: TextStyle(fontWeight: FontWeight.w900)),
            )
          ],
        ),
      ),
    );
  }
}

class _AttachBox extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: borderOf(context)),
      ),
      child: const Row(
        children: [
          Icon(Icons.cloud_upload_rounded, color: AppColors.primary, size: 28),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('إرفاق المستندات الداعمة', style: TextStyle(fontWeight: FontWeight.w900)),
                SizedBox(height: 2),
                Text('صيغ PDF, JPG بحد أقصى 5 ميجا', style: TextStyle(fontSize: 12)),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});
  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  @override
  Widget build(BuildContext context) {
    return const PageScaffold(title: 'بلاغ جديد', subtitle: 'إرسال بلاغ مباشر للجهات الخدمية.', child: SizedBox.shrink());
  }
}

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});
  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  @override
  Widget build(BuildContext context) {
    return const PageScaffold(title: 'التتبع', subtitle: 'أدخل رقم المعاملة لتتبع سيرها.', child: SizedBox.shrink());
  }
}

class MyRequestsScreen extends StatelessWidget {
  const MyRequestsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final requests = context.watch<AppProvider>().requests;
    return PageScaffold(
      title: 'طلباتي',
      subtitle: 'تابع حالة معاملاتك وطلباتك السابقة والمحدثة فوراً.',
      showBack: false,
      child: Column(
        children: [
          if (requests.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Text('لا توجد لديك أي طلبات حالياً.'),
            )
          else
            for (final r in requests) ...[
              RequestTile(
                request: r,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => RequestDetailsScreen(requestItem: r)),
                  );
                },
              ),
              const SizedBox(height: 10),
            ]
        ],
      ),
    );
  }
}

class RequestDetailsScreen extends StatelessWidget {
  const RequestDetailsScreen({super.key, required this.requestItem});
  final RequestItem requestItem;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PageScaffold(
      title: 'تفاصيل الطلب',
      subtitle: 'رقم التتبع: ${requestItem.tracking}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: borderOf(context)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(requestItem.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900))),
                    StatusChip(label: requestItem.status, color: requestItem.color),
                  ],
                ),
                const SizedBox(height: 12),
                Text('الجهة: ${requestItem.agency}', style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text('تاريخ التقديم: ${requestItem.date}', style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 14),
                Text('حالة طلبك الحالية في النظام هي [${requestItem.status}]. يمكنك متابعة سجل التحديثات بالأسفل.', style: const TextStyle(height: 1.6)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text('سجل الحالة والتنقل المباشر', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
          const SizedBox(height: 12),
          const _TimelineItem('تم إرسال الطلب وحفظه بالـ State', '13 مايو 2026 - 09:20 ص', true),
          _TimelineItem('الحالة الفعلية: ${requestItem.status}', requestItem.date, true),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  const _TimelineItem(this.title, this.date, this.active);
  final String title, date;
  final bool active;
  @override
  Widget build(BuildContext context) {
    final color = active ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.onSurfaceVariant;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderOf(context)),
      ),
      child: Row(
        children: [
          Icon(active ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded, color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.w900, color: active ? null : Theme.of(context).hintColor)),
                Text(date, style: TextStyle(fontSize: 12, color: Theme.of(context).hintColor)),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'الإشعارات',
      subtitle: 'آخر المستجدات حول طلباتك والمنصة.',
      child: Column(
        children: [
          for (final n in MockData.notifications) ...[
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface, borderRadius: BorderRadius.circular(20), border: Border.all(color: borderOf(context))),
              child: Row(
                children: [
                  Icon(n.icon, color: n.color),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(n.title, style: const TextStyle(fontWeight: FontWeight.w900)),
                        Text(n.body, style: const TextStyle(fontSize: 13)),
                        Text(n.time, style: TextStyle(fontSize: 11, color: Theme.of(context).hintColor)),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 10)
          ]
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'الملف الشخصي',
      subtitle: 'إدارة حسابك وإعدادات المظهر الفوري.',
      showBack: false,
      child: Column(
        children: [
          _ProfileItem(Icons.edit_rounded, 'تعديل البيانات الأساسية', () => Navigator.pushNamed(context, Routes.editProfile)),
          _ProfileItem(Icons.settings_rounded, 'إعدادات المنصة والمظهر', () => Navigator.pushNamed(context, Routes.settings)),
          _ProfileItem(Icons.logout_rounded, 'تسجيل الخروج', () => Navigator.pushNamedAndRemoveUntil(context, Routes.welcome, (route) => false)),
        ],
      ),
    );
  }
}

class _ProfileItem extends StatelessWidget {
  const _ProfileItem(this.icon, this.title, this.onTap);
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
      trailing: const Icon(Icons.chevron_right_rounded),
    );
  }
}

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _c = TextEditingController(text: 'مواطن تجريبي محترف');
  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'تعديل البيانات',
      subtitle: 'تعديل الاسم أو رقم الهاتف النشط.',
      child: Column(
        children: [
          AppTextField(controller: _c, label: 'الاسم الكامل', hint: '', icon: Icons.person),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('حفظ التعديلات', style: TextStyle(fontWeight: FontWeight.w900))),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      title: 'الإعدادات',
      subtitle: 'تعديل السمات والوضع الليلي فورياً.',
      child: SwitchListTile(
        title: const Text('الوضع الداكن (Dark Mode)', style: TextStyle(fontWeight: FontWeight.w900)),
        value: appState.isDark,
        onChanged: (v) => setState(() => appState.toggleDark(v)),
      ),
    );
  }
}

class StaffDashboardScreen extends StatelessWidget {
  const StaffDashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final requests = context.watch<AppProvider>().requests;
    final pendingCount = requests.where((r) => r.status == 'قيد المعالجة').length;
    final newCount = requests.where((r) => r.status == 'جديد' || r.status == 'قيد المراجعة').length;

    return PageScaffold(
      title: 'لوحة تحكم الموظف',
      subtitle: 'مراجعة طلبات المواطنين الواردة واتخاذ الإجراءات الفورية.',
      showBack: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppColors.primary.withOpacity(.12), borderRadius: BorderRadius.circular(20)), child: Column(children: [Text(newCount.toString(), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)), const Text('طلبات جديدة')]))),
              const SizedBox(width: 10),
              Expanded(child: Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: AppColors.warning.withOpacity(.12), borderRadius: BorderRadius.circular(20)), child: Column(children: [Text(pendingCount.toString(), style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.warning)), const Text('قيد المعالجة')]))),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, Routes.staffRequests),
            child: const Text('عرض كافة طلبات الجهةGovernment', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(context, Routes.welcome, (route) => false),
            child: const Text('تسجيل خروج الموظف', style: TextStyle(fontWeight: FontWeight.w900)),
          )
        ],
      ),
    );
  }
}

class StaffRequestsScreen extends StatelessWidget {
  const StaffRequestsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final requests = context.watch<AppProvider>().requests;
    return PageScaffold(
      title: 'طلبات الجهة المختصة',
      subtitle: 'اضغط على المعاملة لتعديل حالتها فورياً ومزامنة إشعار المواطن.',
      child: Column(
        children: [
          for (final r in requests) ...[
            RequestTile(
              request: r,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => StaffRequestDetailsScreen(requestItem: r)),
                );
              },
            ),
            const SizedBox(height: 10),
          ]
        ],
      ),
    );
  }
}

class StaffRequestDetailsScreen extends StatelessWidget {
  const StaffRequestDetailsScreen({super.key, required this.requestItem});
  final RequestItem requestItem;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final provider = Provider.of<AppProvider>(context, listen: false);

    return PageScaffold(
      title: 'معالجة الطلب المختص',
      subtitle: 'اتخاذ قرار مباشر وتحديث لوحة التحكم التفاعلية.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: borderOf(context)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(requestItem.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                Text('رقم التتبع للعام الحالي: ${requestItem.tracking}', style: const TextStyle(fontWeight: FontWeight.w700)),
                Text('الجهة المالكة: ${requestItem.agency}', style: const TextStyle(fontWeight: FontWeight.w700)),
                Text('الحالة الحالية الآن: ${requestItem.status}', style: TextStyle(fontWeight: FontWeight.w900, color: requestItem.color)),
                const SizedBox(height: 14),
                const Text('يرجى مراجعة كافة الوثائق المرفوعة من قبل المواطن والتحقق القانوني الكامل قبل تحديث السجل الفوري لبوابة تعز.', style: TextStyle(height: 1.6)),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              provider.updateRequestStatus(requestItem.tracking, 'قيد المعالجة', AppColors.warning);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.warning),
            child: const Text('تغيير الحالة إلى [قيد المعالجة]', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white)),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () {
              provider.updateRequestStatus(requestItem.tracking, 'مكتمل', AppColors.success);
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.success),
            child: const Text('اعتماد وإغلاق كـ [طلب مكتمل]', style: TextStyle(fontWeight: FontWeight.w900, color: Colors.white)),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () {
              provider.updateRequestStatus(requestItem.tracking, 'تم الرد', AppColors.accent);
              Navigator.pop(context);
            },
            child: const Text('إرسال استفسار أو رد للمواطن', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
        ],
      ),
    );
  }
}

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    return PageScaffold(
      title: 'لوحة الإدارة العامة',
      subtitle: 'مؤشرات النظام وإدارة الجهات والخدمات والمستخدمين بالمنصة بشكل مركزي.',
      showBack: false,
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _MetricAdmin('المستخدمون', provider.users.length.toString(), Icons.people_rounded, AppColors.primary)),
              const SizedBox(width: 10),
              Expanded(child: _MetricAdmin('الطلبات الكلية', provider.requests.length.toString(), Icons.assignment_rounded, AppColors.accent)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: _MetricAdmin('الجهات الحكومية', provider.agencies.length.toString(), Icons.account_balance_rounded, AppColors.purple)),
              const SizedBox(width: 10),
              Expanded(child: _MetricAdmin('الخدمات المفعلة', provider.services.length.toString(), Icons.grid_view_rounded, AppColors.success)),
            ],
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, Routes.manageAgencies),
            child: const Text('إدارة الجهات المشاركة', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => Navigator.pushNamed(context, Routes.manageServices),
            child: const Text('إدارة هيكلة الخدمات', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => Navigator.pushNamed(context, Routes.manageUsers),
            child: const Text('إدارة حسابات وصلاحيات المستخدمين', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => Navigator.pushNamed(context, Routes.reports),
            child: const Text('عرض التقارير والتحليلات البيانية العامة', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
          const SizedBox(height: 20),
          OutlinedButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(context, Routes.welcome, (route) => false),
            style: OutlinedButton.styleFrom(foregroundColor: AppColors.error, side: const BorderSide(color: AppColors.error)),
            child: const Text('تسجيل خروج مسؤول النظام', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
        ],
      ),
    );
  }
}

class _MetricAdmin extends StatelessWidget {
  const _MetricAdmin(this.title, this.val, this.icon, this.color);
  final String title, val;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Theme.of(context).colorScheme.surface, borderRadius: BorderRadius.circular(22), border: Border.all(color: borderOf(context))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 12),
          Text(val, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
          Text(title, style: TextStyle(color: Theme.of(context).hintColor, fontSize: 13)),
        ],
      ),
    );
  }
}

class ManageAgenciesScreen extends StatelessWidget {
  const ManageAgenciesScreen({super.key});

  void _showAddAgencyDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('إضافة جهة حكومية جديدة', textDirection: TextDirection.rtl),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'اسم الجهة الحكومية المختصة'),
          textDirection: TextDirection.rtl,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                Provider.of<AppProvider>(context, listen: false).addAgency(controller.text);
                Navigator.pop(ctx);
              }
            },
            child: const Text('إضافة وتفعيل'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final agencies = context.watch<AppProvider>().agencies;
    return PageScaffold(
      title: 'إدارة الجهات',
      subtitle: 'إضافة وتعديل الجهات الحكومية والمؤسسات المحلية المشاركة بالبوابة الرقمية.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton.icon(
            onPressed: () => _showAddAgencyDialog(context),
            icon: const Icon(Icons.add_rounded),
            label: const Text('إضافة جهة حكومية جديدة', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
          const SizedBox(height: 14),
          for (final a in agencies) ...[
            ListTile(
              tileColor: Theme.of(context).colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: borderOf(context)),
              ),
              leading: const Icon(Icons.account_balance_rounded, color: AppColors.primary),
              title: Text(a, style: const TextStyle(fontWeight: FontWeight.w900)),
              subtitle: const Text('جهة رسمية نشطة ومربوطة مركزياً بالمنصة'),
              trailing: const StatusChip(label: 'مفعلة', color: AppColors.success),
            ),
            const SizedBox(height: 10)
          ]
        ],
      ),
    );
  }
}

class ManageServicesScreen extends StatelessWidget {
  const ManageServicesScreen({super.key});

  void _showAddServiceDialog(BuildContext context) {
    final titleController = TextEditingController();
    final subtitleController = TextEditingController();
    final provider = Provider.of<AppProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('إضافة خدمة رقمية جديدة', textDirection: TextDirection.rtl),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: 'اسم الخدمة'), textDirection: TextDirection.rtl),
            const SizedBox(height: 10),
            TextField(controller: subtitleController, decoration: const InputDecoration(labelText: 'وصف مختصر للخدمة'), textDirection: TextDirection.rtl),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                provider.addService(ServiceItem(
                  titleController.text,
                  subtitleController.text.isEmpty ? 'خدمة إلكترونية عامة' : subtitleController.text,
                  'الإدارة العامة',
                  Icons.star_rounded,
                  AppColors.purple,
                ));
                Navigator.pop(ctx);
              }
            },
            child: const Text('إضافة'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final services = context.watch<AppProvider>().services;
    return PageScaffold(
      title: 'إدارة الخدمات',
      subtitle: 'تعريف الخدمات الإلكترونية وتحديث متطلباتها للمواطنين.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton.icon(
            onPressed: () => _showAddServiceDialog(context),
            icon: const Icon(Icons.add_rounded),
            label: const Text('إضافة خدمة رقمية جديدة', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
          const SizedBox(height: 14),
          for (final s in services) ...[
            ServiceCard(service: s, onTap: () {}),
            const SizedBox(height: 10),
          ]
        ],
      ),
    );
  }
}

class ManageUsersScreen extends StatelessWidget {
  const ManageUsersScreen({super.key});

  void _showAddUserDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('إضافة حساب مستخدم جديد', textDirection: TextDirection.rtl),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'الاسم الكامل للموظف/المواطن'),
          textDirection: TextDirection.rtl,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                Provider.of<AppProvider>(context, listen: false).addUser(controller.text);
                Navigator.pop(ctx);
              }
            },
            child: const Text('إنشاء الحساب وبث الصلاحية'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final users = context.watch<AppProvider>().users;
    return PageScaffold(
      title: 'إدارة المستخدمين',
      subtitle: 'إدارة وتتبع حسابات المواطنين والموظفين وتوزيع الصلاحيات الأمنية.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ElevatedButton.icon(
            onPressed: () => _showAddUserDialog(context),
            icon: const Icon(Icons.person_add_rounded),
            label: const Text('إضافة مستخدم جديد للنظام', style: TextStyle(fontWeight: FontWeight.w900)),
          ),
          const SizedBox(height: 14),
          for (final u in users) ...[
            ListTile(
              tileColor: Theme.of(context).colorScheme.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: borderOf(context)),
              ),
              leading: const Icon(Icons.person_rounded, color: AppColors.primary),
              title: Text(u, style: const TextStyle(fontWeight: FontWeight.w900)),
              subtitle: const Text('حساب رسمي نشط وبكامل الصلاحيات المعيارية'),
              trailing: const Icon(Icons.more_horiz_rounded),
            ),
            const SizedBox(height: 10),
          ]
        ],
      ),
    );
  }
}

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final reports = [
      ('إجمالي الطلبات المستلمة', '328 معاملة', Icons.assignment_rounded, AppColors.primary),
      ('متوسط زمن إنجاز المعاملات', '3.4 أيام لكل طلب', Icons.timer_rounded, AppColors.accent),
      ('المعاملات المتأخرة قيد المعالجة', '21 معاملة', Icons.warning_rounded, AppColors.warning),
      ('نسبة الرضا العام للمواطنين', '94.2%', Icons.analytics_rounded, AppColors.success),
    ];
    return PageScaffold(
      title: 'التقارير الإحصائية للمنصة',
      subtitle: 'مؤشرات الأداء العامة ومتابعة جودة المعاملات والخدمات المنفذة.',
      child: Column(
        children: [
          for (final i in reports) ...[
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: borderOf(context)),
              ),
              child: Row(
                children: [
                  Icon(i.$3, color: i.$4, size: 30),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(i.$1, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 14)),
                  ),
                  Text(i.$2, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: i.$4)),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ]
        ],
      ),
    );
  }
}