import 'package:flutter/material.dart';
import 'profile_theme.dart';

class ProfileData {
  static const name = 'Muhammad Aiman Hafiz Bin Rosli';
  static const title = 'Software Engineering Student';
  static const dob = '27 September 2002';
  static const gender = 'Male';
  static const state = 'Kedah, Malaysia';
  static const email = 'D20231106375@student.upsi.edu.my';
  static const phone = '+60 11111111111';
  static const github = 'github.com/Aiman029';
  static const quote =
      '"I wrote a thousand lines, just to avoid writing your name."';
  static const imageAsset = 'assets/showcase.jpg';
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProfileColors.background,
      // Tiada appBar — ini home screen, no back button
      body: const SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Column(
          children: [
            _ProfileHero(),
            Padding(
              padding: ProfileSpacing.cardsPadding,
              child: Column(
                children: [
                  SizedBox(height: 16),
                  _QuoteCard(),
                  SizedBox(height: 12),
                  _InfoCard(),
                  SizedBox(height: 12),
                  _ContactCard(),
                  SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHero extends StatelessWidget {
  const _ProfileHero();

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;

    return Container(
      width: double.infinity,
      decoration: ProfileDecorations.heroGradient,
      padding: EdgeInsets.fromLTRB(20, top + 24, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 110,
            height: 110,
            child: Stack(
              children: [
                Container(
                  width: 110,
                  height: 110,
                  decoration: ProfileDecorations.avatarBorder,
                  child: ClipOval(
                    child: Image.asset(
                      ProfileData.imageAsset,
                      width: 110,
                      height: 110,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 110,
                        height: 110,
                        color: ProfileColors.heroBg1,
                        child: const Icon(
                          Icons.person_rounded,
                          size: 48,
                          color: ProfileColors.accent,
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 2,
                  right: 2,
                  child: GestureDetector(
                    onTap: () => _showChangePhotoDialog(context),
                    child: Container(
                      padding: ProfileSpacing.cameraBtnPad,
                      decoration: ProfileDecorations.cameraButton,
                      child: const Icon(
                        Icons.camera_alt_rounded,
                        color: ProfileColors.background,
                        size: 15,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            ProfileData.name,
            style: ProfileTextStyles.profileName,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Container(
            padding: ProfileSpacing.titleBadgePad,
            decoration: ProfileDecorations.titleBadge,
            child: const Text(
              ProfileData.title,
              style: ProfileTextStyles.titleBadge,
            ),
          ),
        ],
      ),
    );
  }

  void _showChangePhotoDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: ProfileColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Change Photo',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
        content: const Text(
          'Replace assets/images/showcase.jpg with your image\nthen run flutter pub get and hot restart.',
          style: TextStyle(color: Colors.white54, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'OK',
              style: TextStyle(color: ProfileColors.accent),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuoteCard extends StatelessWidget {
  const _QuoteCard();

  @override
  Widget build(BuildContext context) {
    return _BaseCard(
      child: Column(
        children: [
          Text(
            '❝',
            style: ProfileTextStyles.quoteSymbol.copyWith(
              color: ProfileColors.accent.withOpacity(0.45),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            ProfileData.quote,
            textAlign: TextAlign.center,
            style: ProfileTextStyles.quoteText.copyWith(
              color: Colors.white.withOpacity(0.65),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard();

  @override
  Widget build(BuildContext context) {
    return _BaseCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _SectionTitle(title: 'Personal Info'),
          SizedBox(height: 14),
          _InfoRow(
            icon: Icons.badge_rounded,
            label: 'Name',
            value: ProfileData.name,
          ),
          _RowDivider(),
          _InfoRow(
            icon: Icons.cake_rounded,
            label: 'Date of Birth',
            value: ProfileData.dob,
          ),
          _RowDivider(),
          _InfoRow(
            icon: Icons.wc_rounded,
            label: 'Gender',
            value: ProfileData.gender,
          ),
          _RowDivider(),
          _InfoRow(
            icon: Icons.location_on_rounded,
            label: 'State',
            value: ProfileData.state,
          ),
        ],
      ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard();

  @override
  Widget build(BuildContext context) {
    return _BaseCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _SectionTitle(title: 'Contact'),
          SizedBox(height: 14),
          _ContactRow(
            icon: Icons.email_rounded,
            value: ProfileData.email,
            color: ProfileColors.contactRed,
          ),
          _RowDivider(),
          _ContactRow(
            icon: Icons.phone_rounded,
            value: ProfileData.phone,
            color: ProfileColors.contactGreen,
          ),
          _RowDivider(),
          _ContactRow(
            icon: Icons.code_rounded,
            value: ProfileData.github,
            color: ProfileColors.contactOrange,
          ),
        ],
      ),
    );
  }
}

class _BaseCard extends StatelessWidget {
  final Widget child;
  const _BaseCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: ProfileSpacing.cardPadding,
      decoration: ProfileDecorations.card,
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 14,
          decoration: ProfileDecorations.sectionTitleBar,
        ),
        const SizedBox(width: 8),
        Text(title.toUpperCase(), style: ProfileTextStyles.sectionTitle),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: ProfileSpacing.iconPadding,
          decoration: ProfileDecorations.infoIconBox,
          child: Icon(icon, color: ProfileColors.accent, size: 17),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: ProfileTextStyles.infoLabel.copyWith(
                  color: Colors.white.withOpacity(0.4),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: ProfileTextStyles.infoValue,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ContactRow extends StatelessWidget {
  final IconData icon;
  final String value;
  final Color color;

  const _ContactRow({
    required this.icon,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: ProfileSpacing.iconPadding,
          decoration: ProfileDecorations.contactIconBox(color),
          child: Icon(icon, color: color, size: 17),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            style: ProfileTextStyles.contactValue,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}

class _RowDivider extends StatelessWidget {
  const _RowDivider();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),
        Container(height: 1, decoration: ProfileDecorations.divider),
        const SizedBox(height: 10),
      ],
    );
  }
}
