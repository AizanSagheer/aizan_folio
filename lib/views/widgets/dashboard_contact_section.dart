import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../utils/colors.dart';
import '../../utils/external_links.dart';
import 'contact_form_widget.dart';
import 'custom_outlined_button.dart';
import 'section_title.dart';

class DashboardContactSection extends StatelessWidget {
  final GlobalKey contactKey;
  const DashboardContactSection({super.key, required this.contactKey});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: contactKey,
      child: Column(
        children: [
          const SectionTitle(title: 'Contact'),
          const SizedBox(height: 20),
          Text(
            'Based in Abu Dhabi, UAE · Open to full-time Flutter roles.',
            style: TextStyle(
              color: AppColors().textColor,
              fontSize: 16,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 28),
          Center(
            child: CustomOutlinedButton(
              text: 'Email me directly',
              onPressed: () async {
                final Uri emailUri = Uri(
                  scheme: 'mailto',
                  path: ExternalLinks.email,
                );
                if (await canLaunchUrl(emailUri)) {
                  await launchUrl(emailUri);
                }
              },
            ),
          ),
          const SizedBox(height: 12),
          Text(
            ExternalLinks.email,
            style: TextStyle(
              color: AppColors().textColor,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 28),
          Text(
            'Or',
            style: TextStyle(
              color: AppColors().textColor,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const ContactFormWidget(),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
