import 'package:flutter/material.dart';

import 'data.dart';
import 'models.dart';
import 'widgets.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  static const route = '/';
  static const welcomeImages = [
    AppAssets.landingPisa,
    AppAssets.landingVatican,
    AppAssets.landingColosseum,
    AppAssets.landingEiffel,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hotel23',
                style: TextStyle(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                ),
              ),
              const SizedBox(height: 20),
              const AutoImageCarousel(
                images: welcomeImages,
                height: 270,
                borderRadius: 30,
              ),
              const SizedBox(height: 22),
              const Text(
                'Find Best Hotels Around The World!',
                style: TextStyle(
                  fontSize: 32,
                  height: 1.1,
                  fontWeight: FontWeight.w900,
                  color: AppColors.text,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Hotel23 helps you discover beautiful stays, compare deals, and complete a simple demo booking flow in seconds.',
                style: TextStyle(
                  fontSize: 15,
                  height: 1.55,
                  color: AppColors.muted,
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Sign In',
                onPressed: () =>
                    Navigator.pushNamed(context, SignInScreen.route),
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                label: 'Sign Up',
                color: AppColors.orange,
                onPressed: () =>
                    Navigator.pushNamed(context, SignUpScreen.route),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static const route = '/sign-in';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _remember = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    final emailPattern =
        RegExp(r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');
    if (email.isEmpty) return 'Email is required';
    if (!emailPattern.hasMatch(email)) return 'Enter a valid email address';
    return null;
  }

  String? _validatePassword(String? value) {
    final password = value ?? '';
    if (password.trim().isEmpty) return 'Password is required';
    if (password.length < 4) return 'Password must be at least 4 characters.';
    return null;
  }

  void _goToWelcome() {
    Navigator.pushNamedAndRemoveUntil(
        context, LandingScreen.route, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _goToWelcome();
      },
      child: Scaffold(
        body: Stack(
          children: [
            const Positioned.fill(
              bottom: 420,
              child: AssetImageBox(asset: AppAssets.signinBg, borderRadius: 0),
            ),
            SafeArea(
              child: IconButton(
                onPressed: _goToWelcome,
                icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                style: IconButton.styleFrom(backgroundColor: Colors.black26),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: _AuthPanel(
                title: 'Welcome Back',
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      AuthTextField(
                        controller: _email,
                        hint: 'Email',
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: _validateEmail,
                      ),
                      const SizedBox(height: 12),
                      AuthTextField(
                        controller: _password,
                        hint: 'Password',
                        icon: Icons.lock_outline,
                        obscureText: true,
                        validator: _validatePassword,
                      ),
                      Row(
                        children: [
                          Checkbox(
                            value: _remember,
                            onChanged: (v) =>
                                setState(() => _remember = v ?? false),
                          ),
                          const Expanded(child: Text('Remember me')),
                          TextButton(
                            onPressed: () => _snack('Password reset demo'),
                            child: const Text('Forgot Password?'),
                          ),
                        ],
                      ),
                      PrimaryButton(
                        label: 'Sign In',
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            Navigator.pushReplacementNamed(
                                context, OnboardingScreen.route);
                          }
                        },
                      ),
                      _SocialButtons(
                          onPressed: () => _snack('Demo social login')),
                      TextButton(
                        onPressed: () => Navigator.pushReplacementNamed(
                            context, SignUpScreen.route),
                        child: const Text("Don't have an Account? Sign Up"),
                      ),
                    ],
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

class _AuthPanel extends StatelessWidget {
  const _AuthPanel({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom + 28;

    return Container(
      constraints: const BoxConstraints(maxHeight: 520),
      padding: EdgeInsets.fromLTRB(24, 26, 24, bottomPadding),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)),
            const SizedBox(height: 18),
            child,
          ],
        ),
      ),
    );
  }
}

class _SocialButtons extends StatelessWidget {
  const _SocialButtons({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: Row(
        children: [
          _social(Icons.g_mobiledata_rounded),
          _social(Icons.facebook_rounded),
          _social(Icons.apple_rounded),
        ],
      ),
    );
  }

  Widget _social(IconData icon) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          child: Icon(icon, color: AppColors.text),
        ),
      ),
    );
  }
}

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const route = '/sign-up';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _first = TextEditingController();
  final _last = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _phone = TextEditingController();
  bool _terms = false;

  @override
  void dispose() {
    for (final c in [_first, _last, _email, _password, _phone]) {
      c.dispose();
    }
    super.dispose();
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    final emailPattern =
        RegExp(r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$');
    if (email.isEmpty) return 'Email is required';
    if (!emailPattern.hasMatch(email)) return 'Enter a valid email address';
    return null;
  }

  String? _validatePassword(String? value) {
    final password = value ?? '';
    if (password.trim().isEmpty) return 'Password is required';
    if (password.length < 4) return 'Password must be at least 4 characters.';
    return null;
  }

  void _goToWelcome() {
    Navigator.pushNamedAndRemoveUntil(
        context, LandingScreen.route, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom + 26;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _goToWelcome();
      },
      child: Scaffold(
        body: Stack(
          children: [
            const Positioned.fill(
              bottom: 520,
              child: AssetImageBox(asset: AppAssets.signupBg, borderRadius: 0),
            ),
            SafeArea(
              child: IconButton(
                onPressed: _goToWelcome,
                icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                style: IconButton.styleFrom(backgroundColor: Colors.black26),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                constraints: const BoxConstraints(maxHeight: 620),
                padding: EdgeInsets.fromLTRB(24, 24, 24, bottomPadding),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
                ),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Create Account',
                          style: TextStyle(
                              fontSize: 28, fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: AuthTextField(
                                controller: _first,
                                hint: 'First Name',
                                icon: Icons.person_outline,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: AuthTextField(
                                controller: _last,
                                hint: 'Last Name',
                                icon: Icons.person_outline,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        AuthTextField(
                          controller: _email,
                          hint: 'Email',
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          validator: _validateEmail,
                        ),
                        const SizedBox(height: 10),
                        AuthTextField(
                          controller: _password,
                          hint: 'Password',
                          icon: Icons.lock_outline,
                          obscureText: true,
                          validator: _validatePassword,
                        ),
                        const SizedBox(height: 10),
                        AuthTextField(
                          controller: _phone,
                          hint: 'Phone',
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                        ),
                        Row(
                          children: [
                            Checkbox(
                              value: _terms,
                              onChanged: (v) =>
                                  setState(() => _terms = v ?? false),
                            ),
                            const Text('I agree to '),
                            TextButton(
                              onPressed: () => showDialog<void>(
                                context: context,
                                builder: (_) => const AlertDialog(
                                  title: Text('Terms & Conditions'),
                                  content: Text(
                                    'This is a Hotel23 demo. No booking, payment, or account is real.',
                                  ),
                                ),
                              ),
                              child: const Text('Terms'),
                            ),
                          ],
                        ),
                        PrimaryButton(
                          label: 'Sign Up',
                          onPressed: () {
                            if (!_formKey.currentState!.validate()) return;
                            if (!_terms) {
                              _snack('Please accept Terms & Conditions');
                              return;
                            }
                            Navigator.pushReplacementNamed(
                                context, OnboardingScreen.route);
                          },
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          child: Row(
                            children: [
                              Expanded(
                                  child: _social(Icons.g_mobiledata_rounded)),
                              const SizedBox(width: 10),
                              Expanded(child: _social(Icons.facebook_rounded)),
                              const SizedBox(width: 10),
                              Expanded(child: _social(Icons.apple_rounded)),
                            ],
                          ),
                        ),
                        Center(
                          child: TextButton(
                            onPressed: () => Navigator.pushReplacementNamed(
                                context, SignInScreen.route),
                            child:
                                const Text('Already have an Account? Sign In'),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _social(IconData icon) {
    return OutlinedButton(
      onPressed: () => _snack('Demo social login'),
      style: OutlinedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Icon(icon, color: AppColors.text),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  static const route = '/onboarding';
  static const _images = [
    AppAssets.onboardingEiffel,
    AppAssets.landingPisa,
    AppAssets.landingVatican,
    AppAssets.landingColosseum,
    AppAssets.landingEiffel,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 18),
              const AutoImageCarousel(
                  images: _images, height: 260, borderRadius: 34),
              const SizedBox(height: 34),
              const Text(
                'Easy way to book your hotel with us!',
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 28, height: 1.12, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 12),
              const Text(
                'Find your dream places and best memories.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.muted, fontSize: 16),
              ),
              const SizedBox(height: 28),
              PrimaryButton(
                label: 'Get Started',
                icon: Icons.arrow_forward_rounded,
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, HomeScreen.route),
              ),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const route = '/home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selected = 'Hotel';

  final _popular = const [
    HotelData.santorini,
    HotelData.hotelRoyal,
  ];
  final _deal = HotelData.imperial;

  List<Hotel> get _allHotels => [..._popular, _deal];

  Future<void> _showFullVersionDialog() {
    return showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        contentPadding: const EdgeInsets.fromLTRB(24, 26, 24, 12),
        content: const Text(
          'This feature will be enabled in the full version.',
          textAlign: TextAlign.center,
          style: TextStyle(
              fontSize: 16, height: 1.45, fontWeight: FontWeight.w700),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _homeDrawer(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Builder(
                    builder: (context) => IconButton.filledTonal(
                      onPressed: () => Scaffold.of(context).openDrawer(),
                      icon: const Icon(Icons.menu_rounded),
                    ),
                  ),
                  const Spacer(),
                  IconButton.filled(
                    onPressed: _showSearch,
                    icon: const Icon(Icons.search_rounded),
                    style: IconButton.styleFrom(
                        backgroundColor: AppColors.primary),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Where you wanna go?',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 22),
              GridView.count(
                crossAxisCount: 4,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: .82,
                children: [
                  _category('Hotel', Icons.apartment_rounded),
                  _category('Flight', Icons.flight_takeoff_rounded),
                  _category('Place', Icons.place_rounded),
                  _category('Food', Icons.restaurant_rounded),
                ],
              ),
              const SizedBox(height: 28),
              _sectionTitle('Popular Hotels', () {
                _showFullVersionDialog();
              }),
              const SizedBox(height: 14),
              SizedBox(
                height: 245,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemBuilder: (_, i) => HotelCard(
                    hotel: _popular[i],
                    onTap: () => _openHotel(_popular[i]),
                  ),
                  separatorBuilder: (_, __) => const SizedBox(width: 14),
                  itemCount: _popular.length,
                ),
              ),
              const SizedBox(height: 24),
              _sectionTitle('Hot Deals', () {
                _showFullVersionDialog();
              }),
              const SizedBox(height: 14),
              HotelCard(
                hotel: _deal,
                compact: true,
                onTap: () => _openHotel(_deal),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _category(String label, IconData icon) {
    return CategoryCard(
      label: label,
      icon: icon,
      selected: _selected == label,
      onTap: () => _selectCategory(label),
    );
  }

  Future<void> _selectCategory(String label) async {
    setState(() => _selected = label);
    if (label == 'Hotel') return;

    await _showFullVersionDialog();
    if (mounted) setState(() => _selected = 'Hotel');
  }

  void _openHotel(Hotel hotel) {
    if (hotel.name == 'Santorini') {
      Navigator.pushNamed(context, HotelDetailScreen.santoriniRoute);
    } else if (hotel.name == 'Hotel Royal') {
      Navigator.pushNamed(context, HotelDetailScreen.hotelRoyalRoute);
    } else {
      Navigator.pushNamed(context, HotelDetailScreen.route);
    }
  }

  Widget _homeDrawer() {
    return Drawer(
      backgroundColor: AppColors.background,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 24, 18, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Hotel23',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 28),
              _drawerButton(Icons.event_available_rounded, 'My Bookings', () {
                Navigator.pop(context);
                Navigator.pushNamed(context, MyBookingsScreen.route);
              }),
              const SizedBox(height: 12),
              _drawerButton(Icons.logout_rounded, 'Sign Out', () {
                final navigator = Navigator.of(context);
                navigator.pop();
                navigator.pushNamedAndRemoveUntil(
                    LandingScreen.route, (route) => false);
                navigator.pushNamed(SignInScreen.route);
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _drawerButton(IconData icon, String label, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title, VoidCallback onSeeAll) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
        ),
        TextButton(onPressed: onSeeAll, child: const Text('See all')),
      ],
    );
  }

  Future<void> _showSearch() async {
    final selectedHotel = await showDialog<Hotel>(
      context: context,
      builder: (_) => _HotelSearchDialog(hotels: _allHotels),
    );

    if (!mounted || selectedHotel == null) return;
    _openHotel(selectedHotel);
  }
}

class _HotelSearchDialog extends StatefulWidget {
  const _HotelSearchDialog({required this.hotels});

  final List<Hotel> hotels;

  @override
  State<_HotelSearchDialog> createState() => _HotelSearchDialogState();
}

class _HotelSearchDialogState extends State<_HotelSearchDialog> {
  final _controller = TextEditingController();
  late List<Hotel> _results;

  @override
  void initState() {
    super.initState();
    _results = List<Hotel>.from(widget.hotels);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateResults(String value) {
    final query = value.trim().toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _results = List<Hotel>.from(widget.hotels);
      } else {
        _results = widget.hotels.where((hotel) {
          return hotel.location.toLowerCase().contains(query) ||
              hotel.name.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: const Text('Search Hotels'),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'Try Indonesia, Greece, or Spain',
              ),
              onChanged: _updateResults,
            ),
            const SizedBox(height: 14),
            if (_results.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'No hotel found',
                  style: TextStyle(
                    color: AppColors.muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              )
            else
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 260),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: _results.length,
                  itemBuilder: (_, index) {
                    final hotel = _results[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(
                        Icons.apartment_rounded,
                        color: AppColors.primary,
                      ),
                      title: Text(
                        hotel.name,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                      subtitle: Text(hotel.location),
                      trailing:
                          const Icon(Icons.arrow_forward_ios_rounded, size: 16),
                      onTap: () => Navigator.pop(context, hotel),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Close'),
        ),
      ],
    );
  }
}

class HotelDetailScreen extends StatefulWidget {
  const HotelDetailScreen({
    super.key,
    this.hotel = HotelData.imperial,
  });

  const HotelDetailScreen.santorini({super.key}) : hotel = HotelData.santorini;

  const HotelDetailScreen.hotelRoyal({super.key})
      : hotel = HotelData.hotelRoyal;

  static const route = '/hotel-detail';
  static const santoriniRoute = '/hotel-detail/santorini';
  static const hotelRoyalRoute = '/hotel-detail/hotel-royal';

  final Hotel hotel;

  @override
  State<HotelDetailScreen> createState() => _HotelDetailScreenState();
}

class _HotelDetailScreenState extends State<HotelDetailScreen> {
  bool _favorite = false;
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.viewPaddingOf(context).bottom + 32;

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            bottom: 360,
            child: AssetImageBox(asset: widget.hotel.image, borderRadius: 0),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_rounded),
                  ),
                  const Spacer(),
                  IconButton.filledTonal(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Share demo')),
                    ),
                    icon: const Icon(Icons.ios_share_rounded),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filledTonal(
                    onPressed: () => setState(() => _favorite = !_favorite),
                    icon: Icon(
                      _favorite
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: _favorite ? Colors.redAccent : null,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              constraints: const BoxConstraints(maxHeight: 470),
              padding: EdgeInsets.fromLTRB(24, 26, 24, bottomPadding),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.hotel.name,
                            style: const TextStyle(
                                fontSize: 24, fontWeight: FontWeight.w900),
                          ),
                        ),
                        Text(
                          widget.hotel.price,
                          style: const TextStyle(
                            color: AppColors.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.location_on_outlined,
                            size: 18, color: AppColors.muted),
                        Text(widget.hotel.location,
                            style: const TextStyle(color: AppColors.muted)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(Icons.star_rounded, color: AppColors.orange),
                        Text('${widget.hotel.rating} ',
                            style:
                                const TextStyle(fontWeight: FontWeight.w900)),
                        Text('(${widget.hotel.review})',
                            style: const TextStyle(color: AppColors.muted)),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      widget.hotel.description,
                      maxLines: _expanded ? null : 3,
                      overflow: _expanded
                          ? TextOverflow.visible
                          : TextOverflow.ellipsis,
                      style:
                          const TextStyle(height: 1.5, color: AppColors.muted),
                    ),
                    TextButton(
                      onPressed: () => setState(() => _expanded = !_expanded),
                      child: Text(_expanded ? 'Read less' : 'Read more'),
                    ),
                    const SizedBox(height: 6),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        OfferCard(
                            icon: Icons.king_bed_outlined, label: '2 Bed'),
                        OfferCard(
                            icon: Icons.dinner_dining_rounded, label: 'Dinner'),
                        OfferCard(
                            icon: Icons.hot_tub_rounded, label: 'Hot Tub'),
                        OfferCard(icon: Icons.ac_unit_rounded, label: '1 AC'),
                      ],
                    ),
                    const SizedBox(height: 24),
                    PrimaryButton(
                      label: 'Book Now',
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              BookingDateScreen(hotel: widget.hotel),
                        ),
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

class BookingDateScreen extends StatefulWidget {
  const BookingDateScreen({super.key, this.hotel = HotelData.imperial});

  static const route = '/booking-date';
  final Hotel hotel;

  @override
  State<BookingDateScreen> createState() => _BookingDateScreenState();
}

class _BookingDateScreenState extends State<BookingDateScreen> {
  final Set<int> _selectedDays = {17, 20};

  List<int> get _sortedDays => _selectedDays.toList()..sort();

  DateTime get _checkIn =>
      DateTime(2026, 9, _sortedDays.isEmpty ? 17 : _sortedDays.first);

  DateTime get _checkOut {
    if (_sortedDays.length < 2) return _checkIn.add(const Duration(days: 1));
    return DateTime(2026, 9, _sortedDays.last);
  }

  BookingDraft get _draft => BookingDraft(
        hotel: widget.hotel,
        checkIn: _checkIn,
        checkOut: _checkOut,
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _TopBar(
                title: 'Booking Your Date',
                onBack: () => Navigator.pop(context),
                onNotify: () => _snack('Notifications demo'),
              ),
              const SizedBox(height: 22),
              _summaryCard(),
              const SizedBox(height: 14),
              _fromToCard(),
              const SizedBox(height: 22),
              const Text(
                'SEP 2026',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 12),
              Expanded(child: _calendar()),
              PrimaryButton(
                label: 'Continue',
                color: AppColors.orange,
                onPressed: _continueToPayment,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _summaryCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          SizedBox(
            width: 64,
            height: 64,
            child: AssetImageBox(asset: widget.hotel.image, borderRadius: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.hotel.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontWeight: FontWeight.w900, fontSize: 17),
                ),
                const SizedBox(height: 5),
                Text(widget.hotel.location,
                    style: const TextStyle(color: AppColors.muted)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                _draft.totalPrice,
                style: const TextStyle(
                    fontWeight: FontWeight.w900, color: AppColors.primary),
              ),
              const SizedBox(height: 5),
              Text('${_draft.nights} Days',
                  style: const TextStyle(color: AppColors.muted)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _fromToCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _cardDecoration(),
      child: Row(
        children: [
          const Expanded(
            child: _RoutePoint(
              label: 'From',
              value: 'KKTC',
              icon: Icons.flight_takeoff_rounded,
            ),
          ),
          const Icon(Icons.arrow_forward_rounded, color: AppColors.muted),
          Expanded(
            child: _RoutePoint(
              label: 'To',
              value: widget.hotel.name,
              icon: Icons.location_city_rounded,
            ),
          ),
        ],
      ),
    );
  }

  Widget _calendar() {
    final days = List.generate(30, (i) => i + 1);
    return GridView.builder(
      itemCount: days.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 7,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
      ),
      itemBuilder: (_, index) {
        final day = days[index];
        final selected = _selectedDays.contains(day);
        return InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: () => setState(() =>
              selected ? _selectedDays.remove(day) : _selectedDays.add(day)),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? AppColors.primary : Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: selected ? AppColors.primary : AppColors.line),
            ),
            child: Text(
              '$day',
              style: TextStyle(
                color: selected ? Colors.white : AppColors.text,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        );
      },
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: .06),
          blurRadius: 18,
          offset: const Offset(0, 10),
        ),
      ],
    );
  }

  void _snack(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  void _continueToPayment() {
    if (_selectedDays.length < 2) {
      _snack('Select check-in and check-out dates');
      return;
    }

    BookingStore.addOrUpdate(_draft);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PaymentMethodScreen(draft: _draft)),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.title,
    required this.onBack,
    required this.onNotify,
  });

  final String title;
  final VoidCallback onBack;
  final VoidCallback onNotify;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        IconButton.filledTonal(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
          ),
        ),
        IconButton.filledTonal(
          onPressed: onNotify,
          icon: const Icon(Icons.notifications_none_rounded),
        ),
      ],
    );
  }
}

class _RoutePoint extends StatelessWidget {
  const _RoutePoint({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primary),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: AppColors.muted)),
        Text(
          value,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
      ],
    );
  }
}

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key, this.draft});

  static const route = '/payment-method';
  final BookingDraft? draft;

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  String _selected = 'VISA Classic';

  BookingDraft get _draft =>
      widget.draft ??
      BookingDraft(
        hotel: HotelData.imperial,
        checkIn: DateTime(2026, 9, 17),
        checkOut: DateTime(2026, 9, 20),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton.filledTonal(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                    const Expanded(
                      child: Text(
                        'Payment Method',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w900),
                      ),
                    ),
                    const SizedBox(width: 48),
                  ],
                ),
                const SizedBox(height: 24),
                PaymentMethodCard(
                  title: 'VISA Classic',
                  number: '**** **** 1254',
                  asset: AppAssets.visa,
                  selected: _selected == 'VISA Classic',
                  onTap: () => setState(() => _selected = 'VISA Classic'),
                ),
                const SizedBox(height: 12),
                PaymentMethodCard(
                  title: 'Master Card',
                  number: '**** **** 1254',
                  asset: AppAssets.mastercard,
                  selected: _selected == 'Master Card',
                  onTap: () => setState(() => _selected = 'Master Card'),
                ),
                const SizedBox(height: 12),
                PaymentMethodCard(
                  title: 'Bank Transfer',
                  number: '2316 **** **** 1254',
                  asset: AppAssets.bank,
                  selected: _selected == 'Bank Transfer',
                  onTap: () => setState(() => _selected = 'Bank Transfer'),
                ),
                const SizedBox(height: 18),
                _hotelSummaryCard(),
                const SizedBox(height: 12),
                _fromToCard(),
                const SizedBox(height: 24),
                _totalRow('Subtotal', _draft.totalPrice),
                const SizedBox(height: 8),
                _totalRow('Total', _draft.totalPrice, strong: true),
                const SizedBox(height: 20),
                PrimaryButton(
                  label: 'Pay Now',
                  color: AppColors.orange,
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          PaymentStatusScreen(method: _selected, draft: _draft),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _fromToCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(22)),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'From\nKKTC',
              style: TextStyle(height: 1.45, fontWeight: FontWeight.w800),
            ),
          ),
          const Icon(Icons.arrow_forward_rounded),
          Expanded(
            child: Text(
              'To\n${_draft.hotel.name}',
              textAlign: TextAlign.right,
              style: const TextStyle(height: 1.45, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _hotelSummaryCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(22)),
      child: Row(
        children: [
          SizedBox(
            width: 64,
            height: 64,
            child: AssetImageBox(asset: _draft.hotel.image, borderRadius: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _draft.hotel.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                Text(_draft.hotel.location,
                    style: const TextStyle(color: AppColors.muted)),
                const SizedBox(height: 4),
                Text(
                  _draft.dateRangeLabel,
                  style: const TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            _draft.totalPrice,
            style: const TextStyle(
                color: AppColors.orange, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }

  Widget _totalRow(String label, String value, {bool strong = false}) {
    return Row(
      children: [
        Text(
          label,
          style: TextStyle(
            color: strong ? AppColors.text : AppColors.muted,
            fontWeight: strong ? FontWeight.w900 : FontWeight.w600,
            fontSize: strong ? 20 : 16,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            color: strong ? AppColors.orange : AppColors.text,
            fontWeight: FontWeight.w900,
            fontSize: strong ? 22 : 16,
          ),
        ),
      ],
    );
  }
}

class PaymentStatusScreen extends StatelessWidget {
  const PaymentStatusScreen({
    super.key,
    this.method = 'VISA Classic',
    this.draft,
  });

  static const route = '/payment-status';
  final String method;
  final BookingDraft? draft;

  BookingDraft get _draft =>
      draft ??
      BookingDraft(
        hotel: HotelData.imperial,
        checkIn: DateTime(2026, 9, 17),
        checkOut: DateTime(2026, 9, 20),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 22),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton.filledTonal(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                    const Expanded(
                      child: Text(
                        'Payment Status',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.w900),
                      ),
                    ),
                    IconButton.filledTonal(
                      onPressed: () =>
                          ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Notifications demo')),
                      ),
                      icon: const Icon(Icons.notifications_none_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                const SizedBox(
                  width: 180,
                  height: 180,
                  child: AssetImageBox(
                    asset: AppAssets.paymentSuccess,
                    borderRadius: 40,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Payment In Progress',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 8),
                const Text('There are many variations',
                    style: TextStyle(color: AppColors.muted)),
                const SizedBox(height: 26),
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Column(
                    children: [
                      _row('Hotel', _draft.hotel.name),
                      _row('Payment Method', method),
                      _row('Date', _draft.dateRangeLabel),
                      _row('Transaction ID', 'FT4J5KN0'),
                      const Divider(height: 28),
                      _row('Subtotal', _draft.totalPrice),
                      _row('Total', _draft.totalPrice, strong: true),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                PrimaryButton(
                  label: 'Back to Home Page',
                  onPressed: () => Navigator.pushNamedAndRemoveUntil(
                    context,
                    HomeScreen.route,
                    (route) => false,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool strong = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          Text(label, style: const TextStyle(color: AppColors.muted)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: strong ? AppColors.orange : AppColors.text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  static const route = '/my-bookings';

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton.filledTonal(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_rounded),
              ),
              const SizedBox(height: 16),
              const Center(
                child: SizedBox(
                  width: 180,
                  height: 150,
                  child: AssetImageBox(
                    asset: AppAssets.bookingsIllustration,
                    borderRadius: 34,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              const Center(
                child: Text(
                  'My Bookings',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
                ),
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  'Add and view details of your upcoming and past bookings.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: AppColors.muted, fontSize: 16, height: 1.45),
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ValueListenableBuilder<List<BookingRecord>>(
                  valueListenable: BookingStore.bookings,
                  builder: (_, bookings, __) {
                    if (bookings.isEmpty) {
                      return const Center(
                        child: Text(
                          'No bookings yet',
                          style: TextStyle(
                              color: AppColors.muted,
                              fontWeight: FontWeight.w800),
                        ),
                      );
                    }

                    return ListView.separated(
                      itemCount: bookings.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (_, index) => _bookingCard(bookings[index]),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              PrimaryButton(
                label: '+ Enter Booking Number',
                color: AppColors.orange,
                onPressed: () => _showBookingDialog(context, _controller),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bookingCard(BookingRecord booking) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .05),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: 76,
            height: 76,
            child: AssetImageBox(asset: booking.image, borderRadius: 16),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  booking.hotelName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontWeight: FontWeight.w900, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(booking.location,
                    style: const TextStyle(color: AppColors.muted)),
                const SizedBox(height: 6),
                Text(
                  '${booking.checkIn} - ${booking.checkOut}',
                  style: const TextStyle(fontSize: 12, color: AppColors.muted),
                ),
              ],
            ),
          ),
          Text(
            booking.totalPrice,
            style: const TextStyle(
                color: AppColors.orange, fontWeight: FontWeight.w900),
          ),
        ],
      ),
    );
  }

  void _showBookingDialog(
      BuildContext context, TextEditingController controller) {
    controller.clear();
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Enter Booking Number'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'Booking number'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final number = controller.text.trim();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    number.isEmpty
                        ? 'Booking number is required'
                        : 'Booking added: $number',
                  ),
                ),
              );
            },
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }
}
