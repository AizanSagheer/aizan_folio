import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../utils/external_links.dart';
import 'copyable_email.dart';
import 'custom_filled_button.dart';
import 'custom_outlined_button.dart';
import 'section_title.dart';

class DashboardContactSection extends StatelessWidget {
  final GlobalKey contactKey;
  const DashboardContactSection({super.key, required this.contactKey});

  Future<void> _open(Uri uri) async {
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 700;
    return Container(
      key: contactKey,
      child: Column(
        children: [
          const SectionTitle(title: 'Contact'),
          const SizedBox(height: 28),
          const CopyableEmail(fontSize: 16),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              CustomFilledButton(
                text: 'Email in Gmail',
                icon: Icons.mail_outline_rounded,
                fontSize: isNarrow ? 14 : 16,
                padding: EdgeInsets.symmetric(
                  horizontal: isNarrow ? 18 : 24,
                  vertical: 12,
                ),
                onPressed: () => _open(
                  ExternalLinks.gmailCompose(
                    subject: 'Hello from your portfolio',
                  ),
                ),
              ),
              CustomOutlinedButton(
                text: 'LinkedIn',
                fontSize: isNarrow ? 14 : 16,
                padding: EdgeInsets.symmetric(
                  horizontal: isNarrow ? 18 : 24,
                  vertical: 12,
                ),
                onPressed: () => _open(Uri.parse(ExternalLinks.linkedIn)),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
