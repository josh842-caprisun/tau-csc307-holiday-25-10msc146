import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/student_identity.dart';
import '../theme/nordic_theme.dart';
import '../widgets/identity_banner_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.identity,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final StudentIdentity identity;
  final bool isDarkMode;
  final ValueChanged<bool> onToggleTheme;

  IconData _iconFor(String kind) {
    switch (kind) {
      case 'email':
        return Icons.alternate_email_rounded;
      case 'phone':
        return Icons.phone_outlined;
      default:
        return Icons.terminal_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final muted = isDark ? NordicColors.darkMuted : NordicColors.lightMuted;
    final tint = isDark ? NordicColors.darkTint : NordicColors.lightTint;
    final border = isDark ? NordicColors.darkBorder : NordicColors.lightBorder;
    final plum = isDark ? NordicColors.plumBright : NordicColors.plum;
    final mint = isDark ? NordicColors.mintBright : NordicColors.mint;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: const Text(
          'Campus Profile',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 19,
            letterSpacing: -0.3,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Row(
              children: [
                Icon(
                  isDarkMode ? Icons.nights_stay_outlined : Icons.wb_sunny_outlined,
                  size: 18,
                  color: muted,
                ),
                Switch(
                  key: const Key('theme-toggle-switch'),
                  value: isDarkMode,
                  onChanged: onToggleTheme,
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  IdentityBannerCard(identity: identity),
                  const SizedBox(height: 16),

                  const Text(
                    'Bio',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            identity.bio,
                            style: const TextStyle(fontSize: 13.5, height: 1.55),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 7,
                            runSpacing: 7,
                            children: identity.interests
                                .map(
                                  (tag) => Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: tint,
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      tag,
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600,
                                        color: mint,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Contact',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Tap row to copy',
                        style: TextStyle(
                          fontFamily: 'RobotoMono',
                          fontSize: 11,
                          color: muted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      children: [
                        for (int i = 0; i < identity.channels.length; i++) ...[
                          ListTile(
                            dense: true,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 4,
                            ),
                            leading: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: tint,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                _iconFor(identity.channels[i].kind),
                                size: 18,
                                color: plum,
                              ),
                            ),
                            title: Text(
                              identity.channels[i].label,
                              style: TextStyle(fontSize: 11.5, color: muted),
                            ),
                            subtitle: Text(
                              identity.channels[i].value,
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            trailing: Icon(
                              Icons.content_copy_rounded,
                              size: 16,
                              color: muted,
                            ),
                            onTap: () async {
                              final item = identity.channels[i];
                              await Clipboard.setData(
                                ClipboardData(text: item.value),
                              );
                              if (!context.mounted) return;
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(
                                    content: Text('Copied ${item.label}'),
                                  ),
                                );
                            },
                          ),
                          if (i < identity.channels.length - 1)
                            Divider(height: 1, color: border),
                        ],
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
