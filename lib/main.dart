import 'dart:async';
import 'package:flutter/material.dart';

void main() {
  runApp(const FindMateApp());
}

class FindMateApp extends StatelessWidget {
  const FindMateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FindMate',
      theme: ThemeData(useMaterial3: true),
      home: const SplashScreen(),
    );
  }
}

InputDecoration inputStyle(String hint, IconData icon, {Widget? suffixIcon}) {
  return InputDecoration(
    hintText: hint,
    prefixIcon: Icon(icon, color: const Color(0xFF64748B)),
    suffixIcon: suffixIcon,
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(color: Color(0xFF2563EB), width: 2),
    ),
  );
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0F172A), Color(0xFF1E3A8A), Color(0xFF2563EB)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.manage_search_rounded, size: 95, color: Colors.white),
              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_rounded, color: Colors.white, size: 34),
                  SizedBox(width: 10),
                  Text(
                    'FindMate',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 38,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                'AI-Based Smart Lost & Found Matching System',
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
              SizedBox(height: 30),
              CircularProgressIndicator(color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  final Widget child;

  const AuthWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FC),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 430,
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.06),
                  blurRadius: 25,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

class MainButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const MainButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 58,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2563EB),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(text, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
            const SizedBox(width: 10),
            const Icon(Icons.arrow_forward_rounded),
          ],
        ),
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  void showSocialLogin(BuildContext context, String provider) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Continue with $provider'),
        content: Text('$provider login will be connected with backend later.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Continue')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_rounded, color: Color(0xFF2563EB), size: 34),
                SizedBox(width: 8),
                Text('FindMate', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
              ],
            ),
          ),
          const SizedBox(height: 35),
          const Text('Welcome back', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          const Text(
            'Sign in to continue finding what matters.',
            style: TextStyle(color: Color(0xFF64748B), fontSize: 16),
          ),
          const SizedBox(height: 32),
          const Text('EMAIL', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          TextField(decoration: inputStyle('Enter your email', Icons.email_outlined)),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('PASSWORD', style: TextStyle(fontWeight: FontWeight.bold)),
              TextButton(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()));
                },
                child: const Text('Forgot?'),
              ),
            ],
          ),
          TextField(
            obscureText: true,
            decoration: inputStyle(
              'Enter password',
              Icons.lock_outline,
              suffixIcon: const Icon(Icons.visibility_off_outlined),
            ),
          ),
          const SizedBox(height: 30),
          MainButton(
            text: 'Sign In',
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const OtpScreen()));
            },
          ),
          const SizedBox(height: 25),
          const Row(
            children: [
              Expanded(child: Divider()),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  'OR CONTINUE WITH',
                  style: TextStyle(
                    color: Color(0xFF94A3B8),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
              Expanded(child: Divider()),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(child: OutlinedButton(onPressed: () => showSocialLogin(context, 'Google'), child: const Text('Google'))),
              const SizedBox(width: 12),
              Expanded(child: OutlinedButton(onPressed: () => showSocialLogin(context, 'Apple'), child: const Text('Apple'))),
            ],
          ),
          const SizedBox(height: 24),
          Center(
            child: TextButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupScreen()));
              },
              child: const Text("Don't have an account? Sign up"),
            ),
          ),
        ],
      ),
    );
  }
}

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Forgot Password', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          const Text('Enter your email to receive reset link.', style: TextStyle(color: Color(0xFF64748B))),
          const SizedBox(height: 28),
          TextField(decoration: inputStyle('Enter email', Icons.email_outlined)),
          const SizedBox(height: 30),
          MainButton(
            text: 'Send Reset Link',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reset link sent')));
            },
          ),
          const SizedBox(height: 16),
          Center(child: TextButton(onPressed: () => Navigator.pop(context), child: const Text('Back to Sign In'))),
        ],
      ),
    );
  }
}

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Create account', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
          const SizedBox(height: 8),
          const Text('Join FindMate today.', style: TextStyle(color: Color(0xFF64748B))),
          const SizedBox(height: 28),
          TextField(decoration: inputStyle('Full Name', Icons.person_outline)),
          const SizedBox(height: 18),
          TextField(decoration: inputStyle('Email', Icons.email_outlined)),
          const SizedBox(height: 18),
          TextField(obscureText: true, decoration: inputStyle('Password', Icons.lock_outline)),
          const SizedBox(height: 30),
          MainButton(text: 'Create Account', onPressed: () {}),
        ],
      ),
    );
  }
}

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  int seconds = 38;
  Timer? timer;
  final otpControllers = List.generate(6, (_) => TextEditingController());
  final focusNodes = List.generate(6, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    timer?.cancel();
    setState(() => seconds = 38);
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (seconds > 0) {
        setState(() => seconds--);
      } else {
        timer.cancel();
      }
    });
  }

  void resendOtp() {
    for (final controller in otpControllers) {
      controller.clear();
    }
    focusNodes.first.requestFocus();
    startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    for (final controller in otpControllers) {
      controller.dispose();
    }
    for (final node in focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFF1F5F9),
            child: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
          ),
          const SizedBox(height: 30),
          const Text('Verify your phone', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          const Text("We've sent a 6-digit code to your email.", style: TextStyle(color: Color(0xFF64748B))),
          const SizedBox(height: 34),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              6,
              (index) => Container(
                width: 50,
                height: 60,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: TextField(
                  controller: otpControllers[index],
                  focusNode: focusNodes[index],
                  textAlign: TextAlign.center,
                  maxLength: 1,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(counterText: '', border: InputBorder.none),
                  onChanged: (value) {
                    if (value.isNotEmpty && index < 5) focusNodes[index + 1].requestFocus();
                    if (value.isEmpty && index > 0) focusNodes[index - 1].requestFocus();
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 30),
          Center(
            child: Text(
              seconds > 0 ? '00:${seconds.toString().padLeft(2, '0')} remaining' : 'OTP expired',
              style: TextStyle(color: seconds > 0 ? const Color(0xFF64748B) : Colors.red),
            ),
          ),
          Center(child: TextButton(onPressed: seconds == 0 ? resendOtp : null, child: const Text('Resend code'))),
          const SizedBox(height: 50),
          MainButton(
            text: 'Verify',
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileSetupScreen()));
            },
          ),
        ],
      ),
    );
  }
}

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final TextEditingController nameController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AuthWrapper(
      child: Column(
        children: [
          const Text('Setup Profile', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
          const SizedBox(height: 20),
          const Text('Add your photo', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          const Text(
            'This helps build trust within the\nFindMate community.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Color(0xFF64748B), height: 1.5),
          ),
          const SizedBox(height: 34),
          Stack(
            children: [
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFE2E8F0), width: 3),
                ),
                child: const Icon(Icons.camera_alt_outlined, size: 55),
              ),
              Positioned(
                bottom: 5,
                right: 5,
                child: CircleAvatar(
                  backgroundColor: const Color(0xFF2563EB),
                  child: IconButton(onPressed: () {}, icon: const Icon(Icons.add, color: Colors.white)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 35),
          TextField(controller: nameController, decoration: inputStyle('Enter your name', Icons.person_outline)),
          const SizedBox(height: 35),
          MainButton(
            text: 'Continue',
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => HomeScreen(userName: nameController.text.trim())),
              );
            },
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final String userName;

  const HomeScreen({super.key, required this.userName});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isFabOpen = false;

  Widget statCard({
    required IconData icon,
    required String number,
    required String label,
    required Color bg,
    required Color iconColor,
  }) {
    return Expanded(
      child: Container(
        height: 145,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(backgroundColor: bg, child: Icon(icon, color: iconColor)),
            const Spacer(),
            Text(number, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
            Text(label, style: const TextStyle(color: Color(0xFF64748B))),
          ],
        ),
      ),
    );
  }

  Widget activityCard({
    required String image,
    required String title,
    required String status,
    required String location,
    required String time,
    required Color tagBg,
    required Color tagColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.network(image, width: 62, height: 62, fit: BoxFit.cover),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                Text('$location • $time', style: const TextStyle(color: Color(0xFF64748B))),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(color: tagBg, borderRadius: BorderRadius.circular(10)),
            child: Text(status, style: TextStyle(color: tagColor, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget notificationButton(BuildContext context) {
    return CircleAvatar(
      backgroundColor: const Color(0xFFF1F5F9),
      child: IconButton(
        icon: Stack(
          clipBehavior: Clip.none,
          children: [
            const Icon(Icons.notifications_none, color: Color(0xFF0F172A)),
            Positioned(
              right: -1,
              top: -2,
              child: Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: const Color(0xFFEF4444),
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
              ),
            ),
          ],
        ),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const NotificationScreen()));
        },
      ),
    );
  }

  Widget fabOption({
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 16, offset: const Offset(0, 8)),
              ],
            ),
            child: Text(
              label,
              style: const TextStyle(
                color: Color(0xFF334155),
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
          ),
          const SizedBox(width: 14),
          CircleAvatar(
            radius: 30,
            backgroundColor: color,
            child: Icon(icon, color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayName = widget.userName.isEmpty ? 'User' : widget.userName;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      floatingActionButton: FloatingActionButton(
        backgroundColor: isFabOpen ? Colors.white : const Color(0xFF4F46E5),
        onPressed: () {
          setState(() {
            isFabOpen = !isFabOpen;
          });
        },
        child: Icon(
          isFabOpen ? Icons.close : Icons.add,
          color: isFabOpen ? const Color(0xFF0F172A) : Colors.white,
          size: 32,
        ),
      ),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const CircleAvatar(
                              radius: 26,
                              backgroundImage: NetworkImage(
                                'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=300',
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Welcome back,', style: TextStyle(color: Color(0xFF64748B))),
                                  Text(displayName, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)),
                                ],
                              ),
                            ),
                            notificationButton(context),
                          ],
                        ),
                        const SizedBox(height: 20),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const SearchFilterScreen()));
                          },
                          child: AbsorbPointer(
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Search for lost or found items...',
                                prefixIcon: const Icon(Icons.search),
                                filled: true,
                                fillColor: const Color(0xFFF4F4F5),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(24),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const AIMatchResultsScreen()));
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        gradient: const LinearGradient(colors: [Color(0xFF5B4CF6), Color(0xFF382EA3)]),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('AI ALERT', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                                SizedBox(height: 10),
                                Text(
                                  '3 Potential Matches',
                                  style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w900),
                                ),
                                SizedBox(height: 8),
                                Text('For your lost "MacBook Pro"', style: TextStyle(color: Colors.white70)),
                              ],
                            ),
                          ),
                          Container(
                            width: 70,
                            height: 70,
                            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                            child: const Center(
                              child: Text(
                                '95%',
                                style: TextStyle(color: Color(0xFF4F46E5), fontSize: 24, fontWeight: FontWeight.w900),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      statCard(icon: Icons.search, number: '12', label: 'Items Lost Nearby', bg: const Color(0xFFFFE4EA), iconColor: Colors.pink),
                      const SizedBox(width: 18),
                      statCard(icon: Icons.location_on_outlined, number: '48', label: 'Items Found Today', bg: const Color(0xFFFFF1C7), iconColor: Colors.orange),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Recent Activity', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                      TextButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const ActivityScreen()));
                        },
                        child: const Text('View All >'),
                      ),
                    ],
                  ),
                  activityCard(
                    image: 'https://images.unsplash.com/photo-1627123424574-724758594e93?w=300',
                    title: 'Brown Leather Wallet',
                    status: 'FOUND',
                    location: 'Central Park',
                    time: '2h ago',
                    tagBg: const Color(0xFFFFE8A3),
                    tagColor: Colors.orange,
                  ),
                  activityCard(
                    image: 'https://images.unsplash.com/photo-1552053831-71594a27632d?w=300',
                    title: 'Golden Retriever',
                    status: 'LOST',
                    location: '5th Avenue',
                    time: '5h ago',
                    tagBg: const Color(0xFFFFD6E0),
                    tagColor: Colors.pink,
                  ),
                ],
              ),
            ),
          ),
          if (isFabOpen)
            Positioned.fill(
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    isFabOpen = false;
                  });
                },
                child: Container(
                  color: Colors.black.withOpacity(0.38),
                  child: Stack(
                    children: [
                      Positioned(
                        right: 82,
                        bottom: 112,
                        child: fabOption(
                          label: 'Report Found Item',
                          color: const Color(0xFFF59E0B),
                          icon: Icons.location_on_outlined,
                          onTap: () {
                            setState(() {
                              isFabOpen = false;
                            });
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const FoundCategoryScreen()),
                            );
                          },
                        ),
                      ),
                      Positioned(
                        right: 82,
                        bottom: 38,
                        child: fabOption(
                          label: 'Report Lost Item',
                          color: const Color(0xFFF43F5E),
                          icon: Icons.search,
                          onTap: () {
                            setState(() {
                              isFabOpen = false;
                            });
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const LostCategoryScreen()),
                            );
                          },
                        ),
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

class MatchBannerScreen extends StatelessWidget {
  const MatchBannerScreen({super.key});

  Widget banner({
    required String badge,
    required String title,
    required String subtitle,
    required String percent,
    required List<Color> colors,
    required Color badgeColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 26),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(28), gradient: LinearGradient(colors: colors)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Chip(
                  label: Text(badge, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
                  backgroundColor: badgeColor,
                ),
                const SizedBox(height: 8),
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
                const SizedBox(height: 8),
                Text(subtitle, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
          Container(
            width: 70,
            height: 70,
            decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            child: Center(child: Text(percent, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
              const SizedBox(height: 12),
              const Text('Match Banners', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900)),
              const SizedBox(height: 10),
              const Text('Variations of the AI Match Score Banner component.', style: TextStyle(color: Color(0xFF64748B))),
              const SizedBox(height: 30),
              banner(
                badge: '⊙ HIGH MATCH',
                title: '3 Potential Matches',
                subtitle: 'For your lost "MacBook Pro"',
                percent: '95%',
                colors: const [Color(0xFF5B4CF6), Color(0xFF382EA3)],
                badgeColor: const Color(0xFF7569F8),
              ),
              banner(
                badge: '⊙ POSSIBLE MATCH',
                title: '1 Potential Match',
                subtitle: 'For your lost "Keys with Honda fob"',
                percent: '72%',
                colors: const [Color(0xFFF59E0B), Color(0xFFEA8500)],
                badgeColor: const Color(0xFFFBBF24),
              ),
              banner(
                badge: 'LOW CONFIDENCE',
                title: '2 Weak Matches',
                subtitle: 'For your lost "Brown Leather Wallet"',
                percent: '45%',
                colors: const [Color(0xFF475569), Color(0xFF334155)],
                badgeColor: const Color(0xFF64748B),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  Widget activityItem({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String description,
    required String time,
    required String tag,
    required Color tagBg,
    required Color tagColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(radius: 20, backgroundColor: iconBg, child: Icon(icon, color: iconColor, size: 22)),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 30),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(22)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900))),
                    Text(time, style: const TextStyle(color: Color(0xFF64748B), fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(description, style: const TextStyle(color: Color(0xFF64748B), height: 1.4)),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(color: tagBg, borderRadius: BorderRadius.circular(9)),
                  child: Text(tag, style: TextStyle(color: tagColor, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 58, bottom: 18),
      child: Text(title, style: const TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w900)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
              const SizedBox(height: 10),
              const Text('Activity', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900)),
              const SizedBox(height: 30),
              sectionTitle('TODAY'),
              activityItem(
                icon: Icons.auto_awesome,
                iconBg: const Color(0xFFE0E7FF),
                iconColor: const Color(0xFF4F46E5),
                title: 'New AI Match Found',
                description: 'A 95% match was found for your MacBook Pro.',
                time: '10:42 AM',
                tag: 'MATCH',
                tagBg: const Color(0xFFE0E7FF),
                tagColor: const Color(0xFF4F46E5),
              ),
              activityItem(
                icon: Icons.chat_bubble_outline,
                iconBg: const Color(0xFFDBEAFE),
                iconColor: const Color(0xFF2563EB),
                title: 'Message from User #4821',
                description: '"I think I found your keys near the fountain."',
                time: '09:15 AM',
                tag: 'UNREAD',
                tagBg: const Color(0xFFDBEAFE),
                tagColor: const Color(0xFF1D4ED8),
              ),
              sectionTitle('YESTERDAY'),
              activityItem(
                icon: Icons.check_circle_outline,
                iconBg: const Color(0xFFD1FAE5),
                iconColor: const Color(0xFF059669),
                title: 'Claim Approved',
                description: 'Sarah verified your claim for the Golden Retriever.',
                time: '04:30 PM',
                tag: 'RESOLVED',
                tagBg: const Color(0xFFD1FAE5),
                tagColor: const Color(0xFF047857),
              ),
              activityItem(
                icon: Icons.warning_amber_rounded,
                iconBg: const Color(0xFFFEF3C7),
                iconColor: const Color(0xFFF59E0B),
                title: 'Report Expiring Soon',
                description: 'Your report for "Brown Leather Wallet" expires in 2 days.',
                time: '11:20 AM',
                tag: 'WARNING',
                tagBg: const Color(0xFFFEF3C7),
                tagColor: const Color(0xFFD97706),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  Widget notificationCard({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String message,
    required String time,
    bool unread = true,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: unread ? const Color(0xFFF1F5FF) : Colors.white,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(radius: 25, backgroundColor: iconBg, child: Icon(icon, color: iconColor)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF0F172A))),
                const SizedBox(height: 5),
                Text(message, style: const TextStyle(color: Color(0xFF334155), height: 1.35)),
                const SizedBox(height: 8),
                Text(time, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 13)),
              ],
            ),
          ),
          if (unread)
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(color: Color(0xFF6366F1), shape: BoxShape.circle),
            ),
        ],
      ),
    );
  }

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 14, left: 8),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF94A3B8),
          fontWeight: FontWeight.w900,
          fontSize: 15,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(22, 22, 22, 90),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.notifications_none, color: Color(0xFF0F172A), size: 28),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Notifications',
                          style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Color(0xFF0F172A)),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          'Mark all as read',
                          style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF4F46E5)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),
                  sectionTitle('NEW'),
                  notificationCard(
                    icon: Icons.auto_awesome,
                    iconBg: const Color(0xFFE0E7FF),
                    iconColor: const Color(0xFF4F46E5),
                    title: 'High Confidence Match!',
                    message: 'We found a 95% match for your Silver MacBook Pro.',
                    time: '2m ago',
                  ),
                  notificationCard(
                    icon: Icons.check_circle_outline,
                    iconBg: const Color(0xFFD1FAE5),
                    iconColor: const Color(0xFF059669),
                    title: 'Claim Approved',
                    message: 'Your proof of ownership for the Leather Wallet was accepted.',
                    time: '15m ago',
                  ),
                  notificationCard(
                    icon: Icons.chat_bubble_outline,
                    iconBg: const Color(0xFFDBEAFE),
                    iconColor: const Color(0xFF2563EB),
                    title: 'New Message',
                    message: 'User #4821: "Yes, I can meet at the library at 3 PM."',
                    time: '1h ago',
                  ),
                  sectionTitle('EARLIER TODAY'),
                  notificationCard(
                    icon: Icons.auto_awesome_outlined,
                    iconBg: const Color(0xFFF1F5F9),
                    iconColor: const Color(0xFF64748B),
                    title: 'Possible Match Found',
                    message: 'A 65% match was found for your keys.',
                    time: '4h ago',
                    unread: false,
                  ),
                  notificationCard(
                    icon: Icons.notifications_none,
                    iconBg: const Color(0xFFF1F5F9),
                    iconColor: const Color(0xFF64748B),
                    title: 'Report Published',
                    message: 'Your lost item report is now live and searching.',
                    time: '6h ago',
                    unread: false,
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 18,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 18, offset: const Offset(0, 8)),
                    ],
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.close, size: 30, color: Color(0xFF0F172A)),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SearchFilterScreen extends StatelessWidget {
  const SearchFilterScreen({super.key});

  Widget categoryChip({required String label, required IconData icon, bool selected = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF4F46E5) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: selected ? Colors.white : const Color(0xFF64748B)),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: selected ? Colors.white : const Color(0xFF334155),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget tag(String text) {
    return Container(
      margin: const EdgeInsets.only(right: 10, bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Text(text, style: const TextStyle(color: Color(0xFF334155), fontWeight: FontWeight.w500)),
    );
  }

  Widget trendingItem({
    required String image,
    required String title,
    required String location,
    required String status,
    required Color statusBg,
    required Color statusColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 18, offset: const Offset(0, 7)),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.network(image, width: 62, height: 62, fit: BoxFit.cover),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text(location, style: const TextStyle(color: Color(0xFF64748B))),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
            decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(10)),
            child: Text(status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search items, locations...',
                        prefixIcon: const Icon(Icons.search, color: Color(0xFF94A3B8)),
                        suffixIcon: const Icon(Icons.mic_none, color: Color(0xFF94A3B8)),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(22),
                          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: const Icon(Icons.tune, color: Color(0xFF334155)),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    categoryChip(label: 'All', icon: Icons.search, selected: true),
                    categoryChip(label: 'Electronics', icon: Icons.phone_iphone),
                    categoryChip(label: 'Pets', icon: Icons.pets),
                    categoryChip(label: 'Docs', icon: Icons.description_outlined),
                  ],
                ),
              ),
              const SizedBox(height: 36),
              const Row(
                children: [
                  Icon(Icons.history, size: 18, color: Color(0xFF64748B)),
                  SizedBox(width: 8),
                  Text(
                    'RECENT SEARCHES',
                    style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w900, letterSpacing: 0.5),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Wrap(children: [tag('MacBook Pro'), tag('Central Park'), tag('Golden Retriever'), tag('Keys')]),
              const SizedBox(height: 28),
              const Row(
                children: [
                  Icon(Icons.trending_up, size: 18, color: Color(0xFF64748B)),
                  SizedBox(width: 8),
                  Text(
                    'TRENDING NEARBY',
                    style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w900, letterSpacing: 0.5),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              trendingItem(
                image: 'https://images.unsplash.com/photo-1592750475338-74b7b21085ab?w=300',
                title: 'iPhone 13 Pro Max',
                location: 'Downtown Library',
                status: 'LOST',
                statusBg: const Color(0xFFFFD6E0),
                statusColor: Colors.pink,
              ),
              trendingItem(
                image: 'https://images.unsplash.com/photo-1627123424574-724758594e93?w=300',
                title: 'Brown Leather Wallet',
                location: 'Cafe Nero',
                status: 'FOUND',
                statusBg: const Color(0xFFFFE8A3),
                statusColor: Colors.orange,
              ),
              trendingItem(
                image: 'https://images.unsplash.com/photo-1582139329536-e7284fece509?w=300',
                title: 'Car Keys (Honda)',
                location: 'Westside Park',
                status: 'LOST',
                statusBg: const Color(0xFFFFD6E0),
                statusColor: Colors.pink,
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class LostCategoryScreen extends StatelessWidget {
  const LostCategoryScreen({super.key});

  Widget progressDots(int activeIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        final active = index == activeIndex;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 30 : 10,
          height: 7,
          decoration: BoxDecoration(
            color: active ? const Color(0xFF4F46E5) : const Color(0xFFD9E2FF),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  Widget categoryBox({
    required String emoji,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 122,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 34)),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F172A),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  progressDots(0),
                  const Expanded(child: SizedBox()),
                ],
              ),
              const SizedBox(height: 58),
              const Text(
                'What did you lose?',
                style: TextStyle(
                  fontSize: 33,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Select a category to help our AI match your\nitem faster.',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF64748B),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),
              GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  categoryBox(
                    emoji: '📱',
                    title: 'Electronics',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LostDescriptionScreen(category: 'Electronics'),
                        ),
                      );
                    },
                  ),
                  categoryBox(
                    emoji: '🔑',
                    title: 'Keys',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LostDescriptionScreen(category: 'Keys'),
                        ),
                      );
                    },
                  ),
                  categoryBox(
                    emoji: '💳',
                    title: 'Wallet',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LostDescriptionScreen(category: 'Wallet'),
                        ),
                      );
                    },
                  ),
                  categoryBox(
                    emoji: '👜',
                    title: 'Bag/Purse',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LostDescriptionScreen(category: 'Bag/Purse'),
                        ),
                      );
                    },
                  ),
                  categoryBox(
                    emoji: '🐕',
                    title: 'Pet',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LostDescriptionScreen(category: 'Pet'),
                        ),
                      );
                    },
                  ),
                  categoryBox(
                    emoji: '📄',
                    title: 'Documents',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LostDescriptionScreen(category: 'Documents'),
                        ),
                      );
                    },
                  ),
                  categoryBox(
                    emoji: '💍',
                    title: 'Jewelry',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LostDescriptionScreen(category: 'Jewelry'),
                        ),
                      );
                    },
                  ),
                  categoryBox(
                    emoji: '📦',
                    title: 'Other',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LostDescriptionScreen(category: 'Other'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LostDescriptionScreen extends StatefulWidget {
  final String category;

  const LostDescriptionScreen({
    super.key,
    required this.category,
  });

  @override
  State<LostDescriptionScreen> createState() => _LostDescriptionScreenState();
}

class _LostDescriptionScreenState extends State<LostDescriptionScreen> {
  final itemController = TextEditingController();
  final descriptionController = TextEditingController();

  Widget progressDots(int activeIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        final active = index == activeIndex;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 30 : 10,
          height: 7,
          decoration: BoxDecoration(
            color: active ? const Color(0xFF4F46E5) : const Color(0xFFD9E2FF),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  @override
  void dispose() {
    itemController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  progressDots(1),
                  const Expanded(child: SizedBox()),
                ],
              ),
              const SizedBox(height: 56),
              const Text(
                'Describe it',
                style: TextStyle(
                  fontSize: 33,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'The more details, the better the AI can match\nit.',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF64748B),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 36),
              const Text(
                'ITEM NAME',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: itemController,
                decoration: InputDecoration(
                  hintText: 'e.g. Silver MacBook Pro 14"',
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.all(20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
              ),
              const SizedBox(height: 34),
              Row(
                children: [
                  const Text(
                    'DESCRIPTION',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF0F172A),
                      letterSpacing: 0.6,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDEBFF),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: const Text(
                      '✧ AI Enhance',
                      style: TextStyle(
                        color: Color(0xFF4F46E5),
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descriptionController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: 'Brand, color, unique marks, case type...',
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.all(20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
              ),
              const SizedBox(height: 34),
              const Text(
                'PHOTOS (OPTIONAL)',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PhotoUploadScreen()),
                  );
                },
                child: Container(
                  width: 115,
                  height: 115,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0xFFCBD5E1),
                      width: 1.5,
                      style: BorderStyle.solid,
                    ),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.camera_alt_outlined, color: Color(0xFF94A3B8), size: 32),
                      SizedBox(height: 10),
                      Text(
                        'Add Photo',
                        style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              MainButton(
                text: 'Continue',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LostLocationScreen(
                        category: widget.category,
                        itemName: itemController.text.trim().isEmpty
                            ? 'Silver MacBook Pro 14"'
                            : itemController.text.trim(),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LostLocationScreen extends StatefulWidget {
  final String category;
  final String itemName;

  const LostLocationScreen({
    super.key,
    required this.category,
    required this.itemName,
  });

  @override
  State<LostLocationScreen> createState() => _LostLocationScreenState();
}

class _LostLocationScreenState extends State<LostLocationScreen> {
  final locationController = TextEditingController();
  final dateController = TextEditingController();

  Widget progressDots(int activeIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        final active = index == activeIndex;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 30 : 10,
          height: 7,
          decoration: BoxDecoration(
            color: active ? const Color(0xFF4F46E5) : const Color(0xFFD9E2FF),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  @override
  void dispose() {
    locationController.dispose();
    dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final location = locationController.text.trim().isEmpty ? 'Central Library' : locationController.text.trim();
    final date = dateController.text.trim().isEmpty ? 'Today' : dateController.text.trim();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  progressDots(2),
                  const Expanded(child: SizedBox()),
                ],
              ),
              const SizedBox(height: 58),
              const Text(
                'When & Where?',
                style: TextStyle(
                  fontSize: 33,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Help us narrow down the search area.',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF64748B),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 34),
              const Text(
                'LAST SEEN LOCATION',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LocationPickerMapScreen()),
                  );
                },
                child: AbsorbPointer(
                  child: TextField(
                    controller: locationController,
                    decoration: InputDecoration(
                      hintText: 'Search address or place...',
                      prefixIcon: const Icon(Icons.location_on_outlined, color: Color(0xFF94A3B8)),
                      hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.all(20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.network(
                      'https://images.unsplash.com/photo-1524661135-423995f22d0b?w=900',
                      height: 190,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Container(
                      height: 190,
                      color: const Color(0xFF4F46E5).withOpacity(0.12),
                    ),
                    const Icon(Icons.location_on, color: Color(0xFF4F46E5), size: 42),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'DATE LOST',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DateTimePickerDemoScreen()),
                  );
                },
                child: AbsorbPointer(
                  child: TextField(
                    controller: dateController,
                    decoration: InputDecoration(
                      hintText: 'dd-mm-yyyy',
                      prefixIcon: const Icon(Icons.calendar_today_outlined, color: Color(0xFF94A3B8)),
                      suffixIcon: const Icon(Icons.calendar_month, color: Color(0xFF0F172A)),
                      hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.all(20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 34),
              MainButton(
                text: 'Review Report',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => LostReportReadyScreen(
                        itemName: widget.itemName,
                        location: location,
                        date: date,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LostReportReadyScreen extends StatelessWidget {
  final String itemName;
  final String location;
  final String date;

  const LostReportReadyScreen({
    super.key,
    required this.itemName,
    required this.location,
    required this.date,
  });

  Widget progressDots(int activeIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        final active = index == activeIndex;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 30 : 10,
          height: 7,
          decoration: BoxDecoration(
            color: active ? const Color(0xFF4F46E5) : const Color(0xFFD9E2FF),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  Widget summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF64748B),
              fontSize: 15,
            ),
          ),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: Color(0xFF0F172A),
                fontWeight: FontWeight.w900,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  progressDots(3),
                  const Expanded(child: SizedBox()),
                ],
              ),
              const SizedBox(height: 62),
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: Color(0xFFD1FAE5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.auto_awesome,
                  color: Color(0xFF10B981),
                  size: 58,
                ),
              ),
              const SizedBox(height: 42),
              const Text(
                'Report Ready!',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                "Our AI is already scanning for\nmatches. We'll notify you as soon as\nwe find something.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 17,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 34),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    summaryRow('Item', itemName),
                    summaryRow('Location', location),
                    summaryRow('Date', date),
                  ],
                ),
              ),
              const SizedBox(height: 34),
              MainButton(
                text: 'Submit Report',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ReportSubmittedScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class FoundCategoryScreen extends StatelessWidget {
  const FoundCategoryScreen({super.key});

  Widget progressDots(int activeIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        final active = index == activeIndex;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 30 : 10,
          height: 7,
          decoration: BoxDecoration(
            color: active ? const Color(0xFFF59E0B) : const Color(0xFFFFE7A3),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  Widget categoryBox({
    required String emoji,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 122,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 34)),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Color(0xFF0F172A),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void openNext(BuildContext context, String category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FoundDescriptionScreen(category: category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  progressDots(0),
                  const Expanded(child: SizedBox()),
                ],
              ),
              const SizedBox(height: 58),
              const Text(
                'What did you find?',
                style: TextStyle(
                  fontSize: 33,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Select a category to help our AI match it with\nlost reports.',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF64748B),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),
              GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  categoryBox(emoji: '📱', title: 'Electronics', onTap: () => openNext(context, 'Electronics')),
                  categoryBox(emoji: '🔑', title: 'Keys', onTap: () => openNext(context, 'Keys')),
                  categoryBox(emoji: '💳', title: 'Wallet', onTap: () => openNext(context, 'Wallet')),
                  categoryBox(emoji: '👜', title: 'Bag/Purse', onTap: () => openNext(context, 'Bag/Purse')),
                  categoryBox(emoji: '🐕', title: 'Pet', onTap: () => openNext(context, 'Pet')),
                  categoryBox(emoji: '📄', title: 'Documents', onTap: () => openNext(context, 'Documents')),
                  categoryBox(emoji: '💍', title: 'Jewelry', onTap: () => openNext(context, 'Jewelry')),
                  categoryBox(emoji: '📦', title: 'Other', onTap: () => openNext(context, 'Other')),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FoundDescriptionScreen extends StatefulWidget {
  final String category;

  const FoundDescriptionScreen({
    super.key,
    required this.category,
  });

  @override
  State<FoundDescriptionScreen> createState() => _FoundDescriptionScreenState();
}

class _FoundDescriptionScreenState extends State<FoundDescriptionScreen> {
  final itemController = TextEditingController();
  final descriptionController = TextEditingController();

  Widget progressDots(int activeIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        final active = index == activeIndex;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 30 : 10,
          height: 7,
          decoration: BoxDecoration(
            color: active ? const Color(0xFFF59E0B) : const Color(0xFFFFE7A3),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  @override
  void dispose() {
    itemController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  progressDots(1),
                  const Expanded(child: SizedBox()),
                ],
              ),
              const SizedBox(height: 56),
              const Text(
                'Describe it',
                style: TextStyle(
                  fontSize: 33,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'The more details, the better the AI can match\nit.',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF64748B),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 36),
              const Text(
                'ITEM NAME',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: itemController,
                decoration: InputDecoration(
                  hintText: 'e.g. Set of 3 keys with Honda fob',
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.all(20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
              ),
              const SizedBox(height: 34),
              Row(
                children: [
                  const Text(
                    'DESCRIPTION',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF0F172A),
                      letterSpacing: 0.6,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF7E6),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: const Text(
                      '✧ AI Enhance',
                      style: TextStyle(
                        color: Color(0xFFF59E0B),
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descriptionController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: 'Brand, color, unique marks...',
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.all(20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
              ),
              const SizedBox(height: 34),
              const Text(
                'PHOTOS (REQUIRED)',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 14),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PhotoUploadScreen(themeColor: Color(0xFFF59E0B)),
                    ),
                  );
                },
                child: Container(
                  width: 115,
                  height: 115,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFFCBD5E1), width: 1.5),
                  ),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.camera_alt_outlined, color: Color(0xFF94A3B8), size: 32),
                      SizedBox(height: 10),
                      Text('Add Photo', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF59E0B),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FoundLocationScreen(
                          category: widget.category,
                          itemName: itemController.text.trim().isEmpty
                              ? 'Keys with Honda fob'
                              : itemController.text.trim(),
                        ),
                      ),
                    );
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Continue', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward_rounded),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FoundLocationScreen extends StatefulWidget {
  final String category;
  final String itemName;

  const FoundLocationScreen({
    super.key,
    required this.category,
    required this.itemName,
  });

  @override
  State<FoundLocationScreen> createState() => _FoundLocationScreenState();
}

class _FoundLocationScreenState extends State<FoundLocationScreen> {
  final locationController = TextEditingController();
  final dateController = TextEditingController();

  Widget progressDots(int activeIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        final active = index == activeIndex;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 30 : 10,
          height: 7,
          decoration: BoxDecoration(
            color: active ? const Color(0xFFF59E0B) : const Color(0xFFFFE7A3),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  @override
  void dispose() {
    locationController.dispose();
    dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final location = locationController.text.trim().isEmpty ? 'Central Park' : locationController.text.trim();
    final date = dateController.text.trim().isEmpty ? 'Today' : dateController.text.trim();

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  progressDots(2),
                  const Expanded(child: SizedBox()),
                ],
              ),
              const SizedBox(height: 58),
              const Text(
                'When & Where?',
                style: TextStyle(
                  fontSize: 33,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Where did you find this item?',
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF64748B),
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 34),
              const Text(
                'FOUND LOCATION',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: locationController,
                decoration: InputDecoration(
                  hintText: 'Search address or place...',
                  prefixIcon: const Icon(Icons.location_on_outlined, color: Color(0xFF94A3B8)),
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.all(20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.network(
                      'https://images.unsplash.com/photo-1524661135-423995f22d0b?w=900',
                      height: 190,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Container(height: 190, color: const Color(0xFFF59E0B).withOpacity(0.12)),
                    const Icon(Icons.location_on, color: Color(0xFFF59E0B), size: 42),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              const Text(
                'DATE FOUND',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: dateController,
                decoration: InputDecoration(
                  hintText: 'dd-mm-yyyy',
                  prefixIcon: const Icon(Icons.calendar_today_outlined, color: Color(0xFF94A3B8)),
                  suffixIcon: const Icon(Icons.calendar_month, color: Color(0xFF0F172A)),
                  hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.all(20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                  ),
                ),
              ),
              const SizedBox(height: 34),
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF59E0B),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FoundReportReadyScreen(
                          itemName: widget.itemName,
                          location: location,
                          date: date,
                        ),
                      ),
                    );
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Review Report', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward_rounded),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FoundReportReadyScreen extends StatelessWidget {
  final String itemName;
  final String location;
  final String date;

  const FoundReportReadyScreen({
    super.key,
    required this.itemName,
    required this.location,
    required this.date,
  });

  Widget progressDots(int activeIndex) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        final active = index == activeIndex;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 30 : 10,
          height: 7,
          decoration: BoxDecoration(
            color: active ? const Color(0xFFF59E0B) : const Color(0xFFFFE7A3),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  Widget summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: Color(0xFF64748B), fontSize: 15)),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: Color(0xFF0F172A),
                fontWeight: FontWeight.w900,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  progressDots(3),
                  const Expanded(child: SizedBox()),
                ],
              ),
              const SizedBox(height: 62),
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFF3C4),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.auto_awesome, color: Color(0xFFF59E0B), size: 58),
              ),
              const SizedBox(height: 42),
              const Text(
                'Report Ready!',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Thank you for reporting this found\nitem. Our AI is scanning for matches.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 17,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 34),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    summaryRow('Item', itemName),
                    summaryRow('Location', location),
                    summaryRow('Date', date),
                  ],
                ),
              ),
              const SizedBox(height: 34),
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF59E0B),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ReportSubmittedScreen(isFoundReport: true)),
                    );
                  },
                  child: const Text('Submit Report', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class PhotoUploadScreen extends StatelessWidget {
  final Color themeColor;

  const PhotoUploadScreen({
    super.key,
    this.themeColor = const Color(0xFF4F46E5),
  });

  Widget photoThumb(String imageUrl) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: Image.network(
            imageUrl,
            width: 118,
            height: 118,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          right: 8,
          top: 8,
          child: Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.45),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.close, color: Colors.white, size: 18),
          ),
        ),
      ],
    );
  }

  Widget emptyPhotoBox() {
    return Container(
      width: 118,
      height: 118,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFCBD5E1),
          width: 1.4,
        ),
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.camera_alt_outlined, color: Color(0xFF94A3B8), size: 28),
          SizedBox(height: 8),
          Text('+', style: TextStyle(color: Color(0xFF64748B), fontSize: 16)),
        ],
      ),
    );
  }

  Widget tipLine(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('•', style: TextStyle(color: themeColor, fontSize: 18)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xFF64748B),
                fontSize: 15,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget progressDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        final active = index == 2;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 30 : 10,
          height: 7,
          decoration: BoxDecoration(
            color: active ? themeColor : const Color(0xFFD9E2FF),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isOrange = themeColor == const Color(0xFFF59E0B);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  progressDots(),
                  const Expanded(child: SizedBox()),
                ],
              ),
              const SizedBox(height: 42),
              const Text(
                'Add Photos',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Visuals increase AI match accuracy by 80%.',
                style: TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 32),
              Container(
                width: double.infinity,
                height: 160,
                decoration: BoxDecoration(
                  color: const Color(0xFFF1F5FF),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: themeColor.withOpacity(0.55),
                    width: 1.5,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.cloud_upload_outlined, color: themeColor, size: 44),
                    const SizedBox(height: 12),
                    Text(
                      'Tap to upload',
                      style: TextStyle(
                        color: themeColor,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      'or drag photos here',
                      style: TextStyle(
                        color: themeColor.withOpacity(0.70),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: photoThumb('https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=400'),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: photoThumb('https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=400'),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: photoThumb('https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=400'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: emptyPhotoBox()),
                  const SizedBox(width: 14),
                  Expanded(child: emptyPhotoBox()),
                  const SizedBox(width: 14),
                  Expanded(child: emptyPhotoBox()),
                ],
              ),
              const SizedBox(height: 30),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.04),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.info_outline, color: themeColor, size: 20),
                        const SizedBox(width: 8),
                        const Text(
                          'TIPS FOR BETTER MATCHES',
                          style: TextStyle(
                            color: Color(0xFF0F172A),
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.4,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    tipLine('Use good lighting'),
                    tipLine('Show multiple angles'),
                    tipLine('Include close-ups of unique marks or damage'),
                  ],
                ),
              ),
              const SizedBox(height: 46),
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: themeColor,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    isOrange ? 'Continue' : 'Continue',
                    style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class LocationPickerMapScreen extends StatelessWidget {
  const LocationPickerMapScreen({super.key});

  Widget progressDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        final active = index == 2;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 30 : 10,
          height: 7,
          decoration: BoxDecoration(
            color: active ? const Color(0xFF4F46E5) : const Color(0xFFD9E2FF),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 3,
              child: Stack(
                children: [
                  Image.network(
                    'https://images.unsplash.com/photo-1524661135-423995f22d0b?w=900',
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 24,
                    left: 28,
                    child: CircleAvatar(
                      backgroundColor: const Color(0xFFF8FAFC),
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                      ),
                    ),
                  ),
                  Positioned(top: 34, left: 0, right: 0, child: progressDots()),
                  Positioned(
                    top: 58,
                    left: 28,
                    right: 28,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Color(0xFF94A3B8)),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Central Park, New York',
                              style: TextStyle(
                                color: Color(0xFF0F172A),
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Center(
                    child: Icon(Icons.location_on, color: Color(0xFF4F46E5), size: 72),
                  ),
                  Positioned(
                    right: 28,
                    bottom: 26,
                    child: CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.my_location, color: Color(0xFF334155)),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(28, 28, 28, 20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 54,
                        height: 7,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE2E8F0),
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    const Text(
                      'Confirm Location',
                      style: TextStyle(
                        fontSize: 29,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF0F172A),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Row(
                      children: [
                        Icon(Icons.location_on_outlined, size: 17, color: Color(0xFF64748B)),
                        SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            'Central Park, New York, NY 10024',
                            style: TextStyle(color: Color(0xFF64748B), fontSize: 15),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'ADDITIONAL DETAILS (OPTIONAL)',
                      style: TextStyle(
                        color: Color(0xFF334155),
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.4,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'e.g., Near the Bethesda Fountain',
                        hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.all(18),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
                        ),
                      ),
                    ),
                    const Spacer(),
                    MainButton(
                      text: 'Confirm Location',
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DateTimePickerDemoScreen extends StatelessWidget {
  const DateTimePickerDemoScreen({super.key});

  Widget progressDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (index) {
        final active = index == 2;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 30 : 10,
          height: 7,
          decoration: BoxDecoration(
            color: active ? const Color(0xFF4F46E5) : const Color(0xFFD9E2FF),
            borderRadius: BorderRadius.circular(20),
          ),
        );
      }),
    );
  }

  Widget day(String text, {bool selected = false, bool outlined = false}) {
    return Container(
      width: 38,
      height: 38,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF4F46E5) : Colors.transparent,
        border: outlined ? Border.all(color: const Color(0xFFC7D2FE), width: 2) : null,
        shape: BoxShape.circle,
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.white : const Color(0xFF0F172A),
          fontWeight: selected ? FontWeight.w900 : FontWeight.w600,
        ),
      ),
    );
  }

  Widget weekday(String text) {
    return SizedBox(
      width: 38,
      child: Center(
        child: Text(
          text,
          style: const TextStyle(
            color: Color(0xFF94A3B8),
            fontSize: 12,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rows = [
      ['', '', '1', '2', '3', '4', '5'],
      ['6', '7', '8', '9', '10', '11', '12'],
      ['13', '14', '15', '16', '17', '18', '19'],
      ['20', '21', '22', '23', '24', '25', '26'],
      ['27', '28', '29', '30', '31', '', ''],
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(child: SizedBox()),
                  progressDots(),
                  const Expanded(child: SizedBox()),
                ],
              ),
              const SizedBox(height: 54),
              const Text(
                'When did you lose it?',
                style: TextStyle(
                  fontSize: 33,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'An approximate time helps narrow down\nmatches.',
                style: TextStyle(color: Color(0xFF64748B), fontSize: 16, height: 1.45),
              ),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF3F8),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 52,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.calendar_today_outlined, size: 20),
                            SizedBox(width: 10),
                            Text('Date', style: TextStyle(fontWeight: FontWeight.w900)),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 52,
                        alignment: Alignment.center,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.access_time, color: Color(0xFF64748B), size: 20),
                            SizedBox(width: 10),
                            Text('Time', style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w900)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 18, offset: const Offset(0, 8)),
                  ],
                ),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.chevron_left, color: Color(0xFF94A3B8)),
                        Expanded(
                          child: Center(
                            child: Text(
                              'October 2023',
                              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                            ),
                          ),
                        ),
                        Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
                      ],
                    ),
                    const SizedBox(height: 28),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: ['SU', 'MO', 'TU', 'WE', 'TH', 'FR', 'SA'].map(weekday).toList(),
                    ),
                    const SizedBox(height: 16),
                    ...rows.map(
                      (row) => Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: row.map((d) {
                            if (d.isEmpty) return const SizedBox(width: 38, height: 38);
                            return day(d, selected: d == '12', outlined: d == '15');
                          }).toList(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 60),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              MainButton(
                text: 'Confirm Date',
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ReportSubmittedScreen extends StatelessWidget {
  final bool isFoundReport;

  const ReportSubmittedScreen({
    super.key,
    this.isFoundReport = false,
  });

  Widget nextStep({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: const Color(0xFFEDEBFF),
            child: Icon(icon, color: const Color(0xFF4F46E5), size: 21),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                const SizedBox(height: 3),
                Text(subtitle, style: const TextStyle(color: Color(0xFF64748B), fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget infoRow(String label, String value, IconData icon) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w900, fontSize: 12)),
                  const SizedBox(height: 8),
                  Text(value, style: const TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.w900, fontSize: 18)),
                ],
              ),
            ),
            CircleAvatar(
              backgroundColor: const Color(0xFFF8FAFC),
              child: Icon(icon, color: const Color(0xFF64748B), size: 21),
            ),
          ],
        ),
        const SizedBox(height: 22),
        const Divider(),
        const SizedBox(height: 18),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = isFoundReport ? 'Found Report Submitted!' : 'Report Submitted!';
    final subtitle = isFoundReport ? 'Your found item report is now active.' : 'Your lost item report is now active.';

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            children: [
              const SizedBox(height: 45),
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: Color(0xFFD1FAE5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check, color: Color(0xFF10B981), size: 70),
              ),
              const SizedBox(height: 36),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF64748B),
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 40),
              Container(
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 18, offset: const Offset(0, 8)),
                  ],
                ),
                child: Column(
                  children: [
                    infoRow('REPORT ID', '#REP-8924', Icons.copy),
                    Row(
                      children: [
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('EST. MATCH TIME', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w900, fontSize: 12)),
                              SizedBox(height: 8),
                              Text('~24 hours', style: TextStyle(color: Color(0xFF0F172A), fontWeight: FontWeight.w900, fontSize: 18)),
                            ],
                          ),
                        ),
                        CircleAvatar(
                          backgroundColor: Color(0xFFD1FAE5),
                          child: Icon(Icons.search, color: Color(0xFF10B981), size: 21),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 34),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'What happens next?',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
                ),
              ),
              const SizedBox(height: 22),
              nextStep(
                icon: Icons.search,
                title: 'AI Scans Database',
                subtitle: isFoundReport ? "We're checking matching lost reports." : "We're constantly checking new found items.",
              ),
              nextStep(
                icon: Icons.notifications_none,
                title: 'You Get Notified',
                subtitle: "We'll alert you the moment a match is found.",
              ),
              nextStep(
                icon: Icons.handshake_outlined,
                title: 'Claim & Reunite',
                subtitle: "Verify it's yours and arrange a handover.",
              ),
              const SizedBox(height: 30),
              MainButton(
                text: 'View Match Status',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AIMatchResultsScreen()),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class AIMatchResultsScreen extends StatelessWidget {
  const AIMatchResultsScreen({super.key});

  Widget topLostItemCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 18, offset: const Offset(0, 8)),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(13),
            child: Image.network(
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=400',
              width: 64,
              height: 64,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('YOUR LOST ITEM', style: TextStyle(color: Color(0xFFF43F5E), fontWeight: FontWeight.w900, fontSize: 12)),
                SizedBox(height: 6),
                Text('Silver MacBook Pro 14"', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                SizedBox(height: 4),
                Text('Lost on Oct 12 • Library', style: TextStyle(color: Color(0xFF64748B), fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget matchCard({
    required String image,
    required String label,
    required String title,
    required String description,
    required String score,
    required Color labelColor,
    required List<String> chips,
    bool primary = false,
    VoidCallback? onReview,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: primary ? const Color(0xFFC7D2FE) : const Color(0xFFE2E8F0), width: primary ? 1.6 : 1),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 18, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: labelColor.withOpacity(0.18),
                child: Icon(primary ? Icons.check_circle_outline : Icons.info_outline, color: labelColor),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(label, style: TextStyle(color: labelColor, fontWeight: FontWeight.w900, fontSize: 12)),
              ),
              Text(score, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Color(0xFF0F172A))),
              const Text('%', style: TextStyle(fontSize: 18, color: Color(0xFF64748B), fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(image, width: 96, height: 96, fit: BoxFit.cover),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 8),
                    Text(description, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xFF475569), height: 1.35)),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 7,
                      runSpacing: 7,
                      children: chips.map((c) => Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                        decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(8)),
                        child: Text(c, style: const TextStyle(fontSize: 12, color: Color(0xFF334155), fontWeight: FontWeight.w700)),
                      )).toList(),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (primary) ...[
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: onReview,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4F46E5),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Review Match', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward_rounded),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(
                    child: Column(
                      children: [
                        Text('AI Matches', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                        SizedBox(height: 4),
                        Text('For "MacBook Pro"', style: TextStyle(color: Color(0xFF64748B))),
                      ],
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: Icon(Icons.tune, color: Color(0xFF334155)),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    topLostItemCard(),
                    const SizedBox(height: 34),
                    const Row(
                      children: [
                        Expanded(
                          child: Text('Found Matches', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
                        ),
                        Text('3 results', style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w800)),
                      ],
                    ),
                    const SizedBox(height: 22),
                    matchCard(
                      image: 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=400',
                      label: 'HIGH MATCH\nAI Confidence',
                      title: 'Apple Laptop (Silver)',
                      description: 'Found a silver laptop in the main library study area on the second floor.',
                      score: '95',
                      labelColor: const Color(0xFF10B981),
                      chips: ['Location Match', 'Visual Match'],
                      primary: true,
                      onReview: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const MatchDetailScreen()));
                      },
                    ),
                    matchCard(
                      image: 'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=400',
                      label: 'POSSIBLE MATCH\nAI Confidence',
                      title: 'MacBook (Space Gray)',
                      description: 'Found near the campus coffee shop.',
                      score: '72',
                      labelColor: const Color(0xFFF59E0B),
                      chips: ['Brand Match'],
                    ),
                    matchCard(
                      image: 'https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=400',
                      label: 'LOW MATCH\nAI Confidence',
                      title: 'Black Laptop Sleeve',
                      description: 'Found near parking area.',
                      score: '45',
                      labelColor: const Color(0xFF94A3B8),
                      chips: ['Category Match'],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MatchDetailScreen extends StatelessWidget {
  const MatchDetailScreen({super.key});

  Widget reasonCard({
    required IconData icon,
    required String title,
    required String desc,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFBBF7D0)),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFD1FAE5),
            child: Icon(icon, color: const Color(0xFF10B981), size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                const SizedBox(height: 5),
                Text(desc, style: const TextStyle(color: Color(0xFF64748B), height: 1.35)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget imageBox(String label, Color color) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 12)),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=400',
              height: 178,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(18),
        decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Color(0xFFE2E8F0)))),
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.close),
                label: const Text('Not Mine', style: TextStyle(fontWeight: FontWeight.w900)),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(0, 56),
                  foregroundColor: const Color(0xFF334155),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const MatchAcceptRejectScreen()));
                },
                icon: const Icon(Icons.check),
                label: const Text('Yes, This is Mine', style: TextStyle(fontWeight: FontWeight.w900)),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(0, 56),
                  backgroundColor: const Color(0xFF4F46E5),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(
                    child: Column(
                      children: [
                        Text('Match Details', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                        SizedBox(height: 4),
                        Text('95% Confidence', style: TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.w900)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(26, 22, 26, 26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(children: [imageBox('YOUR LOST ITEM', const Color(0xFFF43F5E)), const SizedBox(width: 14), imageBox('FOUND ITEM', const Color(0xFFF59E0B))]),
                    const SizedBox(height: 34),
                    const Text("Why it's a match", style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 22),
                    reasonCard(icon: Icons.check, title: 'Visual Similarity (98%)', desc: 'Both items are silver Apple laptops with identical form factors and port layouts.'),
                    reasonCard(icon: Icons.check, title: 'Location Proximity', desc: 'Found 0.2 miles from where you reported it lost (Main Library vs Campus Cafe).'),
                    reasonCard(icon: Icons.check, title: 'Time Window', desc: 'Found 2 hours after your reported loss time.'),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const ConfidenceScoreScreen()));
                        },
                        child: const Text('View Confidence Meter', style: TextStyle(fontWeight: FontWeight.w900)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ConfidenceScoreScreen extends StatelessWidget {
  const ConfidenceScoreScreen({super.key});

  Widget scoreRow({
    required IconData icon,
    required String label,
    required String score,
    required double value,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 26),
      child: Column(
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF94A3B8), size: 20),
              const SizedBox(width: 12),
              Expanded(child: Text(label, style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF334155)))),
              Text(score, style: const TextStyle(fontWeight: FontWeight.w900)),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: value,
            minHeight: 9,
            color: color,
            backgroundColor: const Color(0xFFEFF3F8),
            borderRadius: BorderRadius.circular(20),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: CircleAvatar(
                  backgroundColor: const Color(0xFFF8FAFC),
                  child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 270,
                height: 270,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 260,
                      height: 260,
                      child: CircularProgressIndicator(
                        value: 0.87,
                        strokeWidth: 18,
                        color: const Color(0xFF4F46E5),
                        backgroundColor: const Color(0xFFEFF3F8),
                      ),
                    ),
                    const Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.auto_awesome, color: Color(0xFF4F46E5), size: 32),
                        Text('87%', style: TextStyle(fontSize: 54, fontWeight: FontWeight.w300, color: Color(0xFF0F172A))),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 38),
              const Text('High Match Confidence', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
              const SizedBox(height: 10),
              const Text('Based on 4 key data points', style: TextStyle(color: Color(0xFF64748B), fontSize: 16)),
              const SizedBox(height: 46),
              Container(
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24)),
                child: Column(
                  children: [
                    scoreRow(icon: Icons.remove_red_eye_outlined, label: 'Visual Similarity', score: '92%', value: .92, color: const Color(0xFF6366F1)),
                    scoreRow(icon: Icons.subject, label: 'Description Match', score: '85%', value: .85, color: const Color(0xFF10B981)),
                    scoreRow(icon: Icons.location_on_outlined, label: 'Location Proximity', score: '78%', value: .78, color: const Color(0xFFF59E0B)),
                    scoreRow(icon: Icons.access_time, label: 'Time Window', score: '90%', value: .90, color: const Color(0xFF3B82F6)),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              MainButton(
                text: 'View Detailed Reasoning',
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const AIReasoningScreen()));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AIReasoningScreen extends StatelessWidget {
  const AIReasoningScreen({super.key});

  Widget reasoningTile({
    required IconData icon,
    required Color bg,
    required Color color,
    required String title,
    required String score,
    bool expanded = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE2E8F0))),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(backgroundColor: bg, child: Icon(icon, color: color, size: 20)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                  Text(score, style: const TextStyle(color: Color(0xFF64748B))),
                ]),
              ),
              Icon(expanded ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down, color: const Color(0xFF94A3B8)),
            ],
          ),
          if (expanded) ...[
            const SizedBox(height: 18),
            const Divider(),
            const SizedBox(height: 16),
            const Text(
              'High confidence match on item color (Silver/Space Gray) and form factor. The Apple logo placement and keyboard layout perfectly align.',
              style: TextStyle(color: Color(0xFF334155), height: 1.35, fontSize: 15),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network('https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=300', height: 96, fit: BoxFit.cover))),
                const SizedBox(width: 10),
                Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network('https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=300', height: 96, fit: BoxFit.cover))),
              ],
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
                  ),
                  const Expanded(child: Center(child: Text('AI Reasoning', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17)))),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Why this is a match', style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 12),
                    const Text('Our AI analyzed 4 key factors to determine\nthis 87% match.', style: TextStyle(color: Color(0xFF64748B), height: 1.4)),
                    const SizedBox(height: 28),
                    reasoningTile(icon: Icons.remove_red_eye, bg: const Color(0xFFEDEBFF), color: const Color(0xFF4F46E5), title: 'Visual Similarity', score: '92% Match', expanded: true),
                    reasoningTile(icon: Icons.subject, bg: const Color(0xFFD1FAE5), color: const Color(0xFF10B981), title: 'Description Match', score: '85% Match'),
                    reasoningTile(icon: Icons.location_on_outlined, bg: const Color(0xFFFFF3C4), color: const Color(0xFFF59E0B), title: 'Location Proximity', score: '78% Match'),
                    reasoningTile(icon: Icons.access_time, bg: const Color(0xFFE0F2FE), color: const Color(0xFF3B82F6), title: 'Time Window', score: '90% Match'),
                    const SizedBox(height: 18),
                    MainButton(text: 'View Visual Analysis', onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const VisualAnalysisScreen()));
                    }),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class VisualAnalysisScreen extends StatelessWidget {
  const VisualAnalysisScreen({super.key});

  Widget analysisImage(String label, String url) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Image.network(url, width: double.infinity, height: 260, fit: BoxFit.cover),
        ),
        Positioned(
          top: 16,
          left: 16,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            decoration: BoxDecoration(color: Colors.black.withOpacity(.55), borderRadius: BorderRadius.circular(18)),
            child: Text(label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
          ),
        ),
        Center(
          child: Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: const Color(0xFF818CF8), width: 2, style: BorderStyle.solid)),
          ),
        ),
      ],
    );
  }

  Widget similarity(String n, String title, String desc) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE2E8F0))),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: const Color(0xFFE0E7FF), child: Text(n, style: const TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.w900))),
          const SizedBox(width: 16),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
            Text(desc, style: const TextStyle(color: Color(0xFF64748B))),
          ])),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(child: Text('Visual Analysis', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900))),
                  CircleAvatar(
                    backgroundColor: Colors.white.withOpacity(.12),
                    child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close, color: Colors.white)),
                  ),
                ],
              ),
              const SizedBox(height: 34),
              analysisImage('Your Photo', 'https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=600'),
              const SizedBox(height: 22),
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
                  decoration: BoxDecoration(color: const Color(0xFF4F46E5), borderRadius: BorderRadius.circular(22)),
                  child: const Text('✧ 92% Visual Match', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                ),
              ),
              const SizedBox(height: 22),
              analysisImage('Found Item', 'https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=600'),
              const SizedBox(height: 34),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(child: Container(width: 58, height: 8, decoration: BoxDecoration(color: Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(20)))),
                    const SizedBox(height: 30),
                    const Text('AI found 3 key similarities:', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 24),
                    similarity('1', 'Brand Logo', 'Apple logo detected in exact center'),
                    similarity('2', 'Color Profile', 'Matches "Silver" aluminum finish'),
                    similarity('3', 'Form Factor', '14-inch chassis dimensions match'),
                    const SizedBox(height: 12),
                    MainButton(text: 'Continue to Claim', onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const MatchAcceptRejectScreen()));
                    }),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MatchAcceptRejectScreen extends StatelessWidget {
  const MatchAcceptRejectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: CircleAvatar(
                  backgroundColor: const Color(0xFFF8FAFC),
                  child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
                ),
              ),
              const SizedBox(height: 90),
              SizedBox(
                width: 280,
                height: 120,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned(left: 40, child: ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.network('https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=300', width: 110, height: 110, fit: BoxFit.cover))),
                    Positioned(right: 40, child: ClipRRect(borderRadius: BorderRadius.circular(16), child: Image.network('https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?w=300', width: 110, height: 110, fit: BoxFit.cover))),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                      decoration: BoxDecoration(color: const Color(0xFF4F46E5), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white, width: 2)),
                      child: const Text('95% Match', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 52),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
                child: Column(
                  children: [
                    const Text('Is this your item?', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 14),
                    const Text('Review the details carefully before\nclaiming.', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF64748B), fontSize: 16, height: 1.4)),
                    const SizedBox(height: 38),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const ClaimRequestModalScreen()));
                        },
                        icon: const Icon(Icons.check),
                        label: const Text('This is mine!', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4F46E5), foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                      ),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.close),
                        label: const Text('Not a match', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
                        style: OutlinedButton.styleFrom(foregroundColor: const Color(0xFF334155), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                      ),
                    ),
                    const SizedBox(height: 28),
                    const Text('You can always come back to this match in your inbox.', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
                  ],
                ),
              ),
              const SizedBox(height: 38),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(color: const Color(0xFFFFF7E6), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFFDE68A))),
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, color: Color(0xFFF59E0B)),
                    SizedBox(width: 14),
                    Expanded(
                      child: Text.rich(TextSpan(children: [
                        TextSpan(text: 'Be sure before claiming. ', style: TextStyle(fontWeight: FontWeight.w900, color: Color(0xFFC2410C))),
                        TextSpan(text: 'False claims affect your trust score and may result in account suspension.', style: TextStyle(color: Color(0xFFC2410C))),
                      ])),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AIChatAssistantScreen extends StatelessWidget {
  const AIChatAssistantScreen({super.key});

  Widget botMessage(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CircleAvatar(backgroundColor: Color(0xFFEDEBFF), child: Icon(Icons.auto_awesome, color: Color(0xFF4F46E5))),
        const SizedBox(width: 12),
        Flexible(
          child: Container(
            padding: const EdgeInsets.all(18),
            margin: const EdgeInsets.only(bottom: 18),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 12, offset: const Offset(0, 6)),
            ]),
            child: Text(text, style: const TextStyle(fontSize: 16, height: 1.35, color: Color(0xFF0F172A))),
          ),
        ),
      ],
    );
  }

  Widget userMessage(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        padding: const EdgeInsets.all(18),
        margin: const EdgeInsets.only(bottom: 18),
        decoration: BoxDecoration(color: const Color(0xFF4F46E5), borderRadius: BorderRadius.circular(18)),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 16)),
      ),
    );
  }

  Widget matchMiniCard(String image, String score, String title, String location) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 14),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), border: Border.all(color: const Color(0xFFE2E8F0))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(children: [
            ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(14)), child: Image.network(image, height: 116, width: double.infinity, fit: BoxFit.cover)),
            Positioned(top: 10, left: 10, child: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6), decoration: BoxDecoration(color: const Color(0xFF4F46E5), borderRadius: BorderRadius.circular(8)), child: Text(score, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 12)))),
          ]),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
              const SizedBox(height: 4),
              Text(location, style: const TextStyle(color: Color(0xFF64748B), fontSize: 12)),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: TextButton(onPressed: () {}, child: const Text('Review  >', style: TextStyle(fontWeight: FontWeight.w900))),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(18),
              child: const Row(
                children: [
                  CircleAvatar(backgroundColor: Color(0xFFEDEBFF), child: Icon(Icons.auto_awesome, color: Color(0xFF4F46E5))),
                  SizedBox(width: 14),
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Reclaim AI Assistant', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                    Row(children: [
                      CircleAvatar(radius: 5, backgroundColor: Color(0xFF10B981)),
                      SizedBox(width: 7),
                      Text('Online', style: TextStyle(color: Color(0xFF64748B))),
                    ]),
                  ]),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    botMessage('I noticed you reported a lost MacBook. I found 3 similar items nearby. Would you like to see them?'),
                    userMessage('Yes, show me'),
                    botMessage('Here are the top matches based on your description and location:'),
                    SizedBox(
                      height: 250,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          matchMiniCard('https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=300', '95% Match', 'Silver MacBook Pro', 'Central Library'),
                          matchMiniCard('https://images.unsplash.com/photo-1541807084-5c52b6b3adef?w=300', '72% Match', 'MacBook (Space Gray)', 'Campus Cafe'),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(children: [
                      OutlinedButton(onPressed: () {}, child: const Text('Show more matches')),
                      const SizedBox(width: 10),
                      OutlinedButton(onPressed: () {}, child: const Text('Edit my report')),
                    ]),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                children: [
                  const Icon(Icons.attach_file, color: Color(0xFF94A3B8)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Type a message',
                        filled: true,
                        fillColor: const Color(0xFFF8FAFC),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  CircleAvatar(
                    backgroundColor: const Color(0xFF4F46E5),
                    child: IconButton(onPressed: () {}, icon: const Icon(Icons.send, color: Colors.white)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class InAppMessagingThreadScreen extends StatelessWidget {
  const InAppMessagingThreadScreen({super.key});

  Widget incomingMessage(String text, String time) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const CircleAvatar(
          radius: 14,
          backgroundColor: Color(0xFFE0E7FF),
          child: Text('U', style: TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.w900)),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Container(
            margin: const EdgeInsets.only(bottom: 18),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(text, style: const TextStyle(fontSize: 16, color: Color(0xFF0F172A), height: 1.35)),
                const SizedBox(height: 8),
                Text(time, style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget outgoingMessage(String text, String time) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 18),
        padding: const EdgeInsets.all(18),
        width: 300,
        decoration: BoxDecoration(
          color: const Color(0xFF4F46E5),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(text, style: const TextStyle(fontSize: 16, color: Colors.white, height: 1.35)),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(time, style: const TextStyle(color: Colors.white70, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
              child: Row(
                children: [
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
                  const CircleAvatar(
                    backgroundColor: Color(0xFFE0E7FF),
                    child: Text('U', style: TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.w900)),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('User #4821', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                        Row(
                          children: [
                            CircleAvatar(radius: 5, backgroundColor: Color(0xFF10B981)),
                            SizedBox(width: 6),
                            Text('Finder • Verified', style: TextStyle(color: Color(0xFF64748B), fontSize: 13)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
                ],
              ),
            ),
            Container(
              color: const Color(0xFFEFF3FF),
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network('https://images.unsplash.com/photo-1627123424574-724758594e93?w=200', width: 50, height: 50, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Regarding: Brown Leather Wallet', style: TextStyle(fontWeight: FontWeight.w900)),
                        SizedBox(height: 3),
                        Text('Claim request pending verification.', style: TextStyle(color: Color(0xFF64748B), fontSize: 13)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                      decoration: BoxDecoration(color: const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(20)),
                      child: const Text('TODAY', style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w900, fontSize: 12)),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.info_outline, color: Color(0xFF94A3B8)),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'For your safety, keep communication within the app. Do not share personal contact info until the claim is approved.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Color(0xFF475569), height: 1.25),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    incomingMessage('Hi there! I saw you claimed the wallet I found.', '10:42 AM'),
                    incomingMessage('Can you tell me what color the ID inside is, just to verify?', '10:43 AM'),
                    outgoingMessage("Yes, of course! It's a blue state ID card. There should also be a gym membership card in the front slot.", '10:45 AM'),
                  ],
                ),
              ),
            ),
            Container(
              color: Colors.white,
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  IconButton(onPressed: () {}, icon: const Icon(Icons.attach_file, color: Color(0xFF94A3B8))),
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Type a message...',
                        filled: true,
                        fillColor: const Color(0xFFF8FAFC),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: const Color(0xFF4F46E5),
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const MeetingArrangementScreen()));
                      },
                      icon: const Icon(Icons.send, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ClaimRequestModalScreen extends StatelessWidget {
  const ClaimRequestModalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.55),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 440),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(26)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Row(
                      children: [
                        const Icon(Icons.shield_outlined, color: Color(0xFF4F46E5)),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Text('Claim this Item', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
                        ),
                        CircleAvatar(
                          backgroundColor: const Color(0xFFF8FAFC),
                          child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'To protect our community, please provide proof of ownership. The finder will review this information before approving the handover.',
                          style: TextStyle(color: Color(0xFF475569), fontSize: 16, height: 1.45),
                        ),
                        const SizedBox(height: 30),
                        const Text('SECRET DETAILS', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .4)),
                        const SizedBox(height: 8),
                        const Text(
                          'Describe identifying features not visible in the photos (e.g., contents, serial number, specific scratches).',
                          style: TextStyle(color: Color(0xFF64748B), fontSize: 12, height: 1.35),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          maxLines: 4,
                          decoration: InputDecoration(
                            hintText: 'e.g. There is a faded receipt from Starbucks in the left pocket...',
                            hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                          ),
                        ),
                        const SizedBox(height: 28),
                        const Text('UPLOAD PROOF OF OWNERSHIP', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .4)),
                        const SizedBox(height: 10),
                        const Text(
                          'Receipts, previous photos of you with the item, or registration documents.',
                          style: TextStyle(color: Color(0xFF64748B), fontSize: 12, height: 1.35),
                        ),
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          height: 155,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: const Color(0xFFCBD5E1), width: 1.4),
                          ),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.cloud_upload_outlined, color: Color(0xFF94A3B8), size: 42),
                              SizedBox(height: 12),
                              Text('Tap to upload files', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w900)),
                              Text('JPG, PNG, PDF up to 10MB', style: TextStyle(color: Color(0xFF94A3B8), fontSize: 12)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        const Text('CONTACT NUMBER', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .4)),
                        const SizedBox(height: 10),
                        TextField(
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            hintText: '+1 (555) 000-0000',
                            hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                          ),
                        ),
                        const SizedBox(height: 28),
                        MainButton(
                          text: 'Submit Claim',
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (_) => const ClaimVerificationPanelScreen()));
                          },
                        ),
                      ],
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
}

class ClaimVerificationPanelScreen extends StatelessWidget {
  const ClaimVerificationPanelScreen({super.key});

  Widget checkLine(String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0)))),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontSize: 16, color: Color(0xFF0F172A)))),
          Icon(icon, color: color),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        color: Colors.white,
        child: Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 58,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF4F4F5),
                    foregroundColor: const Color(0xFF334155),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Reject', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 2,
              child: SizedBox(
                height: 58,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const ContactMaskedProfileScreen()));
                  },
                  icon: const Icon(Icons.check),
                  label: const Text('Approve Claim', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
                  ),
                  const Expanded(
                    child: Center(child: Text('Review Claim', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900))),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(26),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE2E8F0))),
                      child: const Column(
                        children: [
                          CircleAvatar(radius: 42, backgroundColor: Color(0xFF0F172A), child: Icon(Icons.shield_outlined, color: Colors.white, size: 34)),
                          SizedBox(height: 22),
                          Text('User #2891', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
                          SizedBox(height: 10),
                          Text('Wants to claim this item', style: TextStyle(color: Color(0xFF64748B))),
                          SizedBox(height: 18),
                          Chip(
                            backgroundColor: Color(0xFFD1FAE5),
                            label: Text('✓ Trust Score 4.9', style: TextStyle(color: Color(0xFF047857), fontWeight: FontWeight.w900)),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE2E8F0))),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.network('https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=300', width: 78, height: 78, fit: BoxFit.cover),
                          ),
                          const SizedBox(width: 18),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Silver MacBook Pro 14"', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                                SizedBox(height: 6),
                                Text('Found Oct 12 • Library', style: TextStyle(color: Color(0xFF64748B))),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    const Text('PROOF SUBMITTED', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .4)),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE2E8F0))),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.only(left: 18),
                            decoration: const BoxDecoration(border: Border(left: BorderSide(color: Color(0xFF818CF8), width: 2))),
                            child: const Text(
                              '"This is my work laptop. It has a small scratch on the bottom left corner and a company sticker on the back."',
                              style: TextStyle(fontStyle: FontStyle.italic, fontSize: 16, height: 1.45),
                            ),
                          ),
                          const SizedBox(height: 22),
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: Image.network('https://images.unsplash.com/photo-1517336714731-489689fd1ca8?w=250', width: 115, height: 115, fit: BoxFit.cover),
                              ),
                              const SizedBox(width: 16),
                              Container(
                                width: 115,
                                height: 115,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE2E8F0))),
                                child: const Text('Purchase\nReceipt.pdf', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF94A3B8))),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),
                    Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFE2E8F0))),
                      child: Column(
                        children: [
                          checkLine('Photo Match', Icons.check_circle_outline, const Color(0xFF10B981)),
                          checkLine('Description Details', Icons.check_circle_outline, const Color(0xFF10B981)),
                          checkLine('Time & Location Plausibility', Icons.error_outline, const Color(0xFFF59E0B)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ContactMaskedProfileScreen extends StatelessWidget {
  const ContactMaskedProfileScreen({super.key});

  Widget statBox(String top, String label, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(14)),
        child: Column(
          children: [
            Text(top, style: TextStyle(color: color, fontWeight: FontWeight.w900, fontSize: 17)),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w900, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: CircleAvatar(
                  backgroundColor: const Color(0xFFF8FAFC),
                  child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
                ),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFE2E8F0))),
                child: Column(
                  children: [
                    Container(
                      width: 112,
                      height: 112,
                      decoration: const BoxDecoration(color: Color(0xFFE0E7FF), shape: BoxShape.circle),
                      child: const Icon(Icons.shield_outlined, color: Color(0xFF4F46E5), size: 54),
                    ),
                    const SizedBox(height: 26),
                    const Text('User #4821', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                      decoration: BoxDecoration(color: const Color(0xFFF4F4F5), borderRadius: BorderRadius.circular(20)),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.lock_outline, color: Color(0xFF64748B), size: 17),
                          SizedBox(width: 6),
                          Text('Identity hidden until claim verified', style: TextStyle(color: Color(0xFF64748B))),
                        ],
                      ),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        statBox('⭐ 4.8', 'TRUST SCORE', const Color(0xFFF59E0B)),
                        const SizedBox(width: 16),
                        statBox('✓ 12', 'RETURNS', const Color(0xFF10B981)),
                      ],
                    ),
                    const SizedBox(height: 26),
                    const Text('Member since 2023', style: TextStyle(color: Color(0xFF94A3B8))),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              MainButton(
                text: 'Send Message',
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const InAppMessagingThreadScreen()));
                },
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const UserTrustScoreBadgeScreen()));
                  },
                  icon: const Icon(Icons.verified_user_outlined),
                  label: const Text('View Trust & Safety', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    elevation: 0,
                    backgroundColor: const Color(0xFFEDEBFF),
                    foregroundColor: const Color(0xFF4F46E5),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFBFDBFE))),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline, color: Color(0xFF2563EB)),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Why is this hidden?', style: TextStyle(color: Color(0xFF1E40AF), fontWeight: FontWeight.w900, fontSize: 16)),
                          SizedBox(height: 12),
                          Text(
                            'To protect user privacy and prevent fraud, real names and contact info are only shared once a claim is officially approved. You can still message them securely through the app.',
                            style: TextStyle(color: Color(0xFF2563EB), height: 1.45),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MeetingArrangementScreen extends StatelessWidget {
  const MeetingArrangementScreen({super.key});

  Widget optionCard(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE2E8F0))),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: const Color(0xFFEDEBFF), child: Icon(icon, color: const Color(0xFF4F46E5))),
          const SizedBox(width: 16),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
            const SizedBox(height: 5),
            Text(subtitle, style: const TextStyle(color: Color(0xFF64748B))),
          ])),
          const Icon(Icons.chevron_right, color: Color(0xFF94A3B8)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                backgroundColor: const Color(0xFFF8FAFC),
                child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
              ),
              const SizedBox(height: 34),
              const Text('Arrange Handover', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900)),
              const SizedBox(height: 12),
              const Text('Choose a safe time and place to reunite the item.', style: TextStyle(color: Color(0xFF64748B), fontSize: 16)),
              const SizedBox(height: 34),
              optionCard(Icons.location_on_outlined, 'Public Location', 'Choose a nearby safe pickup point'),
              optionCard(Icons.calendar_today_outlined, 'Schedule Time', 'Pick today or another convenient day'),
              optionCard(Icons.verified_user_outlined, 'Verify at Handover', 'Use secure pickup code before exchange'),
              const SizedBox(height: 26),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: const Color(0xFFFFF7E6), borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFFDE68A))),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.security, color: Color(0xFFF59E0B)),
                    SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        'Safety tip: meet in a public place and keep communication inside FindMate until the handover is complete.',
                        style: TextStyle(color: Color(0xFFC2410C), height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 34),
              MainButton(
                text: 'Confirm Handover Plan',
                onPressed: () {
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class UserTrustScoreBadgeScreen extends StatelessWidget {
  const UserTrustScoreBadgeScreen({super.key});

  Widget verificationRow(IconData icon, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 12, offset: const Offset(0, 6))],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFD1FAE5),
            child: Icon(icon, color: const Color(0xFF10B981)),
          ),
          const SizedBox(width: 16),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
            Text(subtitle, style: const TextStyle(color: Color(0xFF64748B), fontSize: 13)),
          ]),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(26),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: CircleAvatar(
                  backgroundColor: const Color(0xFFF8FAFC),
                  child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back)),
                ),
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
                child: Column(
                  children: [
                    Container(
                      height: 130,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                        gradient: LinearGradient(colors: [Color(0xFF34D399), Color(0xFF059669)]),
                      ),
                    ),
                    Transform.translate(
                      offset: const Offset(0, -60),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(18),
                                  child: Image.network('https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=250', width: 120, height: 120, fit: BoxFit.cover),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFD1FAE5),
                                    borderRadius: BorderRadius.circular(20),
                                    border: Border.all(color: const Color(0xFF6EE7B7)),
                                  ),
                                  child: const Row(children: [
                                    Icon(Icons.shield_outlined, color: Color(0xFF047857), size: 18),
                                    SizedBox(width: 7),
                                    Text('Trusted User', style: TextStyle(color: Color(0xFF047857), fontWeight: FontWeight.w900)),
                                  ]),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            const Row(
                              children: [
                                Text('Michael Chen', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
                                SizedBox(width: 8),
                                Icon(Icons.verified, color: Color(0xFF10B981)),
                              ],
                            ),
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text('Member since 2023', style: TextStyle(color: Color(0xFF64748B), fontSize: 16)),
                            ),
                            const SizedBox(height: 32),
                            Container(
                              padding: const EdgeInsets.all(22),
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE2E8F0))),
                              child: Column(
                                children: [
                                  const Row(
                                    children: [
                                      Expanded(child: Text('Trust Score', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: Color(0xFF334155)))),
                                      Text('⭐ 4.9', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
                                      Text(' / 5.0', style: TextStyle(color: Color(0xFF64748B))),
                                    ],
                                  ),
                                  const SizedBox(height: 14),
                                  LinearProgressIndicator(
                                    value: .98,
                                    minHeight: 12,
                                    color: Color(0xFF10B981),
                                    backgroundColor: Color(0xFFEFF3F8),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  const SizedBox(height: 12),
                                  const Row(children: [
                                    Icon(Icons.info_outline, color: Color(0xFF94A3B8), size: 16),
                                    SizedBox(width: 6),
                                    Text('Based on 12 successful returns', style: TextStyle(color: Color(0xFF64748B), fontSize: 13)),
                                  ]),
                                ],
                              ),
                            ),
                            const SizedBox(height: 30),
                            const Align(
                              alignment: Alignment.centerLeft,
                              child: Text('VERIFICATIONS', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w900)),
                            ),
                            const SizedBox(height: 16),
                            verificationRow(Icons.check_circle_outline, 'Email Address', 'Verified'),
                            verificationRow(Icons.check_circle_outline, 'Phone Number', 'Verified'),
                            verificationRow(Icons.shield_outlined, 'Government ID', 'Verified securely'),
                            const SizedBox(height: 18),
                            SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportAbuseModalScreen()));
                                },
                                icon: const Icon(Icons.warning_amber_rounded),
                                label: const Text('Report User', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                                style: ElevatedButton.styleFrom(
                                  elevation: 0,
                                  backgroundColor: const Color(0xFFFFE4EA),
                                  foregroundColor: const Color(0xFFE11D48),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: 54,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (_) => const IDVerificationUploadScreen()));
                                },
                                icon: const Icon(Icons.badge_outlined),
                                label: const Text('Verify My ID', style: TextStyle(fontWeight: FontWeight.w900)),
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              height: 54,
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (_) => const PrivacySettingsPanelScreen()));
                                },
                                icon: const Icon(Icons.privacy_tip_outlined),
                                label: const Text('Privacy Settings', style: TextStyle(fontWeight: FontWeight.w900)),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ReportAbuseModalScreen extends StatefulWidget {
  const ReportAbuseModalScreen({super.key});

  @override
  State<ReportAbuseModalScreen> createState() => _ReportAbuseModalScreenState();
}

class _ReportAbuseModalScreenState extends State<ReportAbuseModalScreen> {
  String selected = '';

  Widget reasonTile(String text) {
    final active = selected == text;
    return GestureDetector(
      onTap: () => setState(() => selected = text),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: active ? const Color(0xFFE11D48) : const Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            Icon(active ? Icons.radio_button_checked : Icons.radio_button_unchecked, color: active ? const Color(0xFFE11D48) : const Color(0xFFCBD5E1)),
            const SizedBox(width: 14),
            Expanded(child: Text(text, style: const TextStyle(fontSize: 16, color: Color(0xFF0F172A)))),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(.42),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(maxWidth: 440),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(26)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Row(
                      children: [
                        const Icon(Icons.warning_amber_rounded, color: Color(0xFFE11D48)),
                        const SizedBox(width: 14),
                        const Expanded(child: Text('Report a Problem', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900))),
                        CircleAvatar(backgroundColor: const Color(0xFFF8FAFC), child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close))),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('WHY ARE YOU REPORTING THIS?', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .4)),
                        const SizedBox(height: 16),
                        reasonTile('Spam or misleading'),
                        reasonTile('Inappropriate content'),
                        reasonTile('Fraudulent claim attempt'),
                        reasonTile('Harassment or abusive\nbehavior'),
                        reasonTile('Other'),
                        const SizedBox(height: 22),
                        const Text('ADDITIONAL DETAILS (OPTIONAL)', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: .4)),
                        const SizedBox(height: 12),
                        TextField(
                          maxLines: 4,
                          decoration: InputDecoration(
                            hintText: 'Please provide more context to help\nus investigate...',
                            hintStyle: const TextStyle(color: Color(0xFF94A3B8)),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(14), borderSide: const BorderSide(color: Color(0xFFE2E8F0))),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(14)),
                          child: const Row(
                            children: [
                              Expanded(
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                  Text('Report Anonymously', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                                  SizedBox(height: 4),
                                  Text('Your identity will be hidden from\nthe user.', style: TextStyle(color: Color(0xFF64748B))),
                                ]),
                              ),
                              Switch(value: true, onChanged: null, activeColor: Color(0xFF4F46E5)),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: () => Navigator.pop(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE11D48),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            ),
                            child: const Text('Submit Report', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                          ),
                        ),
                      ],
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
}

class IDVerificationUploadScreen extends StatelessWidget {
  const IDVerificationUploadScreen({super.key});

  Widget uploadBox(String title, String subtitle) {
    return Container(
      width: double.infinity,
      height: 200,
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFCBD5E1), width: 1.3),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.camera_alt_outlined, color: Color(0xFF94A3B8), size: 42),
          const SizedBox(height: 18),
          Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
          const SizedBox(height: 8),
          Text(subtitle, style: const TextStyle(color: Color(0xFF94A3B8))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
              child: Row(
                children: [
                  CircleAvatar(backgroundColor: const Color(0xFFF8FAFC), child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back))),
                  const Expanded(child: Center(child: Text('ID Verification', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)))),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(color: const Color(0xFFDBEAFE), borderRadius: BorderRadius.circular(16)),
                      child: const Icon(Icons.shield_outlined, color: Color(0xFF2563EB), size: 34),
                    ),
                    const SizedBox(height: 28),
                    const Text('Verify your Identity', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 18),
                    const Text(
                      'You are attempting to claim a high-value item.\nFor security, we require a government-issued\nID.',
                      style: TextStyle(color: Color(0xFF64748B), fontSize: 16, height: 1.45),
                    ),
                    const SizedBox(height: 34),
                    uploadBox('Front of ID', 'Tap to scan or upload'),
                    uploadBox('Back of ID', 'Tap to scan or upload'),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(14)),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.shield_outlined, color: Color(0xFF64748B)),
                          SizedBox(width: 14),
                          Expanded(
                            child: Text(
                              'Your ID is encrypted and stored securely. It will only be used to verify your identity for this claim and will not be shared with the finder.',
                              style: TextStyle(color: Color(0xFF64748B), height: 1.4),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    MainButton(text: 'Submit Verification', onPressed: () => Navigator.pop(context)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PrivacySettingsPanelScreen extends StatefulWidget {
  const PrivacySettingsPanelScreen({super.key});

  @override
  State<PrivacySettingsPanelScreen> createState() => _PrivacySettingsPanelScreenState();
}

class _PrivacySettingsPanelScreenState extends State<PrivacySettingsPanelScreen> {
  bool publicProfile = true;
  bool trustScore = true;
  bool generalLocation = false;
  bool allowMessages = true;
  bool readReceipts = true;
  bool locationSharing = true;
  bool personalizedAI = true;

  Widget privacyRow({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0)))),
      child: Row(
        children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17)),
              const SizedBox(height: 7),
              Text(subtitle, style: const TextStyle(color: Color(0xFF64748B), height: 1.35)),
            ]),
          ),
          Switch(value: value, onChanged: onChanged, activeColor: const Color(0xFF4F46E5)),
        ],
      ),
    );
  }

  Widget sectionHeader(IconData icon, String title) {
    return Row(
      children: [
        CircleAvatar(radius: 20, backgroundColor: const Color(0xFFEDEBFF), child: Icon(icon, color: const Color(0xFF4F46E5), size: 20)),
        const SizedBox(width: 14),
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
              child: Row(
                children: [
                  CircleAvatar(backgroundColor: const Color(0xFFF8FAFC), child: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back))),
                  const Expanded(child: Center(child: Text('Privacy & Safety', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)))),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    sectionHeader(Icons.visibility_outlined, 'PROFILE VISIBILITY'),
                    const SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE2E8F0))),
                      child: Column(
                        children: [
                          privacyRow(title: 'Public Profile', subtitle: 'Allow other users to view your basic\nprofile information.', value: publicProfile, onChanged: (v) => setState(() => publicProfile = v)),
                          privacyRow(title: 'Show Trust Score', subtitle: 'Display your trust score badge on\nyour profile and listings.', value: trustScore, onChanged: (v) => setState(() => trustScore = v)),
                          privacyRow(title: 'Show General Location', subtitle: 'Show your city/neighborhood on\nyour public profile.', value: generalLocation, onChanged: (v) => setState(() => generalLocation = v)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 34),
                    sectionHeader(Icons.chat_bubble_outline, 'COMMUNICATION'),
                    const SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xFFE2E8F0))),
                      child: Column(
                        children: [
                          privacyRow(title: 'Allow Messages', subtitle: 'Receive direct messages from other\nusers regarding items.', value: allowMessages, onChanged: (v) => setState(() => allowMessages = v)),
                          privacyRow(title: 'Read Receipts', subtitle: "Let others know when you've read\ntheir messages.", value: readReceipts, onChanged: (v) => setState(() => readReceipts = v)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 34),
                    sectionHeader(Icons.storage_outlined, 'DATA & AI'),
                    const SizedBox(height: 20),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        children: [
                          privacyRow(
                            title: 'Location Sharing',
                            subtitle: 'Use GPS to automatically fill location\nwhen reporting items.',
                            value: locationSharing,
                            onChanged: (v) => setState(() => locationSharing = v),
                          ),
                          privacyRow(
                            title: 'Personalized AI',
                            subtitle: 'Allow AI to learn from your past\nreports to improve matches.',
                            value: personalizedAI,
                            onChanged: (v) => setState(() => personalizedAI = v),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 26),
                    MainButton(
                      text: 'Save Privacy Settings',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const NotificationPreferencesScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class NotificationPreferencesScreen extends StatefulWidget {
  const NotificationPreferencesScreen({super.key});

  @override
  State<NotificationPreferencesScreen> createState() => _NotificationPreferencesScreenState();
}

class _NotificationPreferencesScreenState extends State<NotificationPreferencesScreen> {
  bool aiPush = true;
  bool aiEmail = true;
  bool aiSms = false;
  bool claimPush = true;
  bool claimEmail = true;
  bool claimSms = true;

  Widget prefRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: color.withOpacity(.12),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Color(0xFF64748B), fontSize: 12)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: color,
          ),
        ],
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 14),
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF94A3B8),
          fontWeight: FontWeight.w900,
          letterSpacing: .4,
        ),
      ),
    );
  }

  Widget prefCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(children: children),
    );
  }

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF4F46E5);
    const green = Color(0xFF10B981);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text('Notifications', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(26),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('How we reach you', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 14),
                    const Text(
                      'Choose which updates you want to receive\nand where.',
                      style: TextStyle(color: Color(0xFF64748B), fontSize: 16, height: 1.4),
                    ),
                    sectionTitle('AI MATCHES & ALERTS'),
                    prefCard([
                      prefRow(
                        icon: Icons.notifications_none,
                        title: 'Push Notifications',
                        subtitle: 'Instant alerts on your device',
                        value: aiPush,
                        onChanged: (v) => setState(() => aiPush = v),
                        color: purple,
                      ),
                      prefRow(
                        icon: Icons.email_outlined,
                        title: 'Email',
                        subtitle: 'Daily summaries and important alerts',
                        value: aiEmail,
                        onChanged: (v) => setState(() => aiEmail = v),
                        color: purple,
                      ),
                      prefRow(
                        icon: Icons.phone_iphone,
                        title: 'SMS Text',
                        subtitle: 'For urgent matches only',
                        value: aiSms,
                        onChanged: (v) => setState(() => aiSms = v),
                        color: purple,
                      ),
                    ]),
                    sectionTitle('CLAIMS & VERIFICATION'),
                    prefCard([
                      prefRow(
                        icon: Icons.notifications_none,
                        title: 'Push Notifications',
                        subtitle: 'Claim updates and approval alerts',
                        value: claimPush,
                        onChanged: (v) => setState(() => claimPush = v),
                        color: green,
                      ),
                      prefRow(
                        icon: Icons.email_outlined,
                        title: 'Email',
                        subtitle: 'Claim receipts and handover details',
                        value: claimEmail,
                        onChanged: (v) => setState(() => claimEmail = v),
                        color: green,
                      ),
                      prefRow(
                        icon: Icons.phone_iphone,
                        title: 'SMS Text',
                        subtitle: 'Urgent verification updates',
                        value: claimSms,
                        onChanged: (v) => setState(() => claimSms = v),
                        color: green,
                      ),
                    ]),
                    const SizedBox(height: 30),
                    MainButton(
                      text: 'Save Preferences',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const AppearanceThemeScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AppearanceThemeScreen extends StatefulWidget {
  const AppearanceThemeScreen({super.key});

  @override
  State<AppearanceThemeScreen> createState() => _AppearanceThemeScreenState();
}

class _AppearanceThemeScreenState extends State<AppearanceThemeScreen> {
  String selected = 'System';

  Widget segment(String label, IconData icon) {
    final active = selected == label;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selected = label),
        child: Container(
          height: 86,
          decoration: BoxDecoration(
            color: active ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            boxShadow: active
                ? [BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 12, offset: const Offset(0, 6))]
                : [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: active ? const Color(0xFF0F172A) : const Color(0xFF64748B)),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  color: active ? const Color(0xFF0F172A) : const Color(0xFF64748B),
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget previewCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(.08), blurRadius: 24, offset: const Offset(0, 12))],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(color: const Color(0xFF4F46E5), borderRadius: BorderRadius.circular(10)),
                child: const Center(
                  child: Icon(Icons.search, color: Colors.white, size: 22),
                ),
              ),
              const SizedBox(width: 12),
              Container(width: 105, height: 18, decoration: BoxDecoration(color: const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(6))),
              const Spacer(),
              const CircleAvatar(radius: 20, backgroundColor: Color(0xFFE2E8F0)),
            ],
          ),
          const SizedBox(height: 28),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: const Color(0xFFFAFAFA), borderRadius: BorderRadius.circular(18)),
            child: Row(
              children: [
                Container(width: 78, height: 78, decoration: BoxDecoration(color: const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(12))),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(height: 18, decoration: BoxDecoration(color: const Color(0xFFCBD5E1), borderRadius: BorderRadius.circular(5))),
                      const SizedBox(height: 14),
                      Container(width: 110, height: 16, decoration: BoxDecoration(color: const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(5))),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(child: Container(height: 50, decoration: BoxDecoration(color: const Color(0xFFEDEBFF), borderRadius: BorderRadius.circular(12)))),
              const SizedBox(width: 16),
              Expanded(child: Container(height: 50, decoration: BoxDecoration(color: const Color(0xFFF8FAFC), borderRadius: BorderRadius.circular(12)))),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 18),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color(0xFFF8FAFC),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF334155)),
                    ),
                  ),
                  const Expanded(
                    child: Center(
                      child: Text('Appearance', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(26),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    const Text('Choose your theme', style: TextStyle(fontSize: 31, fontWeight: FontWeight.w900)),
                    const SizedBox(height: 14),
                    const Text(
                      'Customize how FindMate looks on this device.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF64748B), fontSize: 16),
                    ),
                    const SizedBox(height: 40),
                    previewCard(),
                    const SizedBox(height: 38),
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(color: const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(18)),
                      child: Row(
                        children: [
                          segment('Light', Icons.wb_sunny_outlined),
                          segment('Dark', Icons.dark_mode_outlined),
                          segment('System', Icons.desktop_windows_outlined),
                        ],
                      ),
                    ),
                    const SizedBox(height: 36),
                    MainButton(
                      text: 'Continue',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const OnboardingSuccessScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingSuccessScreen extends StatelessWidget {
  const OnboardingSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F6FC),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(left: 42, bottom: 130, child: _confetti(const Color(0xFFFDE68A), -0.35)),
            Positioned(right: 46, bottom: 170, child: _confetti(const Color(0xFFC4B5FD), 0.2)),
            Positioned(left: 210, bottom: 230, child: _confetti(const Color(0xFFA7F3D0), 0.5)),
            Padding(
              padding: const EdgeInsets.all(26),
              child: Column(
                children: [
                  const SizedBox(height: 58),
                  Container(
                    width: 122,
                    height: 122,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1FAE5),
                      shape: BoxShape.circle,
                      boxShadow: [BoxShadow(color: const Color(0xFF10B981).withOpacity(.22), blurRadius: 26, offset: const Offset(0, 14))],
                    ),
                    child: const Icon(Icons.check, color: Color(0xFF10B981), size: 72),
                  ),
                  const SizedBox(height: 48),
                  const Text(
                    'Your first report is live!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 37, fontWeight: FontWeight.w900, color: Color(0xFF0F172A)),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    "Our AI is already searching for\nmatches. We'll notify you the moment\nwe find something.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Color(0xFF64748B), fontSize: 17, height: 1.4),
                  ),
                  const SizedBox(height: 44),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 14, offset: const Offset(0, 8))],
                    ),
                    child: Column(
                      children: [
                        const Row(
                          children: [
                            Expanded(
                              child: Text('REPORT SUMMARY', style: TextStyle(color: Color(0xFF94A3B8), fontWeight: FontWeight.w900)),
                            ),
                            Chip(
                              backgroundColor: Color(0xFFEDEBFF),
                              label: Text('#REP-8922', style: TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.w900)),
                            ),
                          ],
                        ),
                        const Divider(height: 28),
                        _summaryRow('Item', 'Silver MacBook Pro 14"'),
                        const SizedBox(height: 16),
                        _summaryRow('Status', '•  Searching', valueColor: const Color(0xFF10B981)),
                      ],
                    ),
                  ),
                  const Spacer(),
                  MainButton(
                    text: 'View Match Status',
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const AIMatchResultsScreen()));
                    },
                  ),
                  const SizedBox(height: 24),
                  TextButton(
                    onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
                    child: const Text('Back to Home', style: TextStyle(color: Color(0xFF64748B), fontWeight: FontWeight.w900, fontSize: 16)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _summaryRow(String label, String value, {Color valueColor = const Color(0xFF0F172A)}) {
    return Row(
      children: [
        Text(label, style: const TextStyle(color: Color(0xFF64748B), fontSize: 16)),
        const Spacer(),
        Text(value, style: TextStyle(color: valueColor, fontWeight: FontWeight.w900, fontSize: 16)),
      ],
    );
  }

  static Widget _confetti(Color color, double turns) {
    return Transform.rotate(
      angle: turns,
      child: Container(
        width: 16,
        height: 16,
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
      ),
    );
  }
}
