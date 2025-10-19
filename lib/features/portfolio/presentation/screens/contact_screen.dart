import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../widgets/section_header.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  Future<void> _open(
    BuildContext context,
    String webUrl, {
    String? nativeUrl,
  }) async {
    try {
      if (nativeUrl != null) {
        final uri = Uri.parse(nativeUrl);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri, mode: LaunchMode.externalApplication);
          return;
        }
      }

      final fallback = Uri.parse(webUrl);
      if (await canLaunchUrl(fallback)) {
        await launchUrl(fallback, mode: LaunchMode.externalApplication);
        return;
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Could not open link')));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionHeader(title: 'Contact'),
          const SizedBox(height: 12),
          _SocialTile(
            icon: Icons.email,
            label: 'Email',
            onTap: () => _open(
              context,
              'mailto:luqmanadebayoaremu@gmail.com',
              nativeUrl: 'mailto:luqmanadebayoaremu@gmail.com',
            ),
          ),
          const SizedBox(height: 8),
          _SocialTile(
            icon: Icons.code,
            label: 'GitHub',
            onTap: () => _open(
              context,
              'https://github.com/Redoxm',
              nativeUrl: 'github://github.com/Redoxm',
            ),
          ),
          const SizedBox(height: 8),
          _SocialTile(
            icon: Icons.business,
            label: 'LinkedIn',
            onTap: () => _open(
              context,
              'https://www.linkedin.com/in/luqman-adebayo-6aaa05222/',
              nativeUrl: 'linkedin://profile/luqman-adebayo-6aaa05222',
            ),
          ),
          const SizedBox(height: 8),
          _SocialTile(
            icon: Icons.alternate_email,
            label: 'X (Twitter)',
            onTap: () => _open(
              context,
              'https://twitter.com/Adebayoluqman',
              nativeUrl: 'twitter://user?screen_name=Adebayoluqman',
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SocialTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.cardColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: theme.colorScheme.primary.withOpacity(0.12),
                child: Icon(icon, color: theme.colorScheme.primary, size: 18),
              ),
              const SizedBox(width: 12),
              Text(
                label,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              const Icon(Icons.open_in_new, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
