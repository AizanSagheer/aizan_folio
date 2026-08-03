import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../utils/colors.dart';
import '../../utils/external_links.dart';
import 'custom_outlined_button.dart';

class ContactFormWidget extends StatefulWidget {
  const ContactFormWidget({super.key});

  @override
  State<ContactFormWidget> createState() => _ContactFormWidgetState();
}

class _ContactFormWidgetState extends State<ContactFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  final _isSending = ValueNotifier<bool>(false);
  final _statusMessage = ValueNotifier<String?>(null);

  @override
  void dispose() {
    _isSending.dispose();
    _statusMessage.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    _isSending.value = true;
    _statusMessage.value = null;

    try {
      final name = _nameController.text.trim();
      final email = _emailController.text.trim();
      final message = _messageController.text.trim();

      final subject = 'Contact from Portfolio - $name';
      final body = '''Hello Aizan,

My name is $name and my email is $email.

$message

Best regards,
$name''';

      final Uri emailUri = Uri(
        scheme: 'mailto',
        path: ExternalLinks.email,
        queryParameters: {
          'subject': subject,
          'body': body,
        },
      );

      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
        _isSending.value = false;
        _statusMessage.value =
            'Opening your email app… If nothing opens, use Email me directly below.';
        Future.delayed(const Duration(seconds: 3), () {
          if (mounted) {
            _nameController.clear();
            _emailController.clear();
            _messageController.clear();
            _statusMessage.value = null;
          }
        });
      } else {
        _isSending.value = false;
        _statusMessage.value =
            'Could not open an email app. Please use Email me directly below.';
      }
    } catch (e) {
      _isSending.value = false;
      _statusMessage.value =
          'Something went wrong. Please email ${ExternalLinks.email} instead.';
    }
  }

  InputDecoration _getInputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(
        color: AppColors().textColor.withOpacity(0.7),
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: AppColors().textColor.withOpacity(0.3),
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: AppColors().secondaryColor,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: AppColors().redColor.withOpacity(0.5),
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(
          color: AppColors().redColor.withOpacity(0.5),
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      filled: true,
      fillColor: AppColors().containerBackgroundColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 600,
      margin: const EdgeInsets.symmetric(vertical: 32),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Prefer a draft? Fill this in — it opens your email app with the message ready.',
              style: TextStyle(
                color: AppColors().textColor,
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: _getInputDecoration('Name'),
              style: TextStyle(color: AppColors().whiteColor),
              validator: (value) =>
                  value == null || value.isEmpty ? 'Enter your name' : null,
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _emailController,
              decoration: _getInputDecoration('Email'),
              style: TextStyle(color: AppColors().whiteColor),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Enter your email';
                }
                if (!value.contains('@') || !value.contains('.')) {
                  return 'Enter a valid email address';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _messageController,
              decoration: _getInputDecoration('Message'),
              style: TextStyle(color: AppColors().whiteColor),
              maxLines: 5,
              validator: (value) =>
                  value == null || value.isEmpty ? 'Enter a message' : null,
            ),
            const SizedBox(height: 30),
            Center(
              child: ValueListenableBuilder<bool>(
                valueListenable: _isSending,
                builder: (context, isSending, child) {
                  return CustomOutlinedButton(
                    text: 'Open in email app',
                    onPressed: _submitForm,
                    isLoading: isSending,
                  );
                },
              ),
            ),
            ValueListenableBuilder<String?>(
              valueListenable: _statusMessage,
              builder: (context, statusMessage, child) {
                if (statusMessage == null) return const SizedBox.shrink();
                return Column(
                  children: [
                    const SizedBox(height: 20),
                    Center(
                      child: Text(
                        statusMessage,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: statusMessage.contains('Opening')
                              ? AppColors().secondaryColor
                              : Colors.red,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
