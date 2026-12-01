import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../utils/colors.dart';
import '../../utils/external_links.dart';
import 'custom_filled_button.dart';

class ContactFormWidget extends StatefulWidget {
  const ContactFormWidget({super.key});

  @override
  State<ContactFormWidget> createState() => _ContactFormWidgetState();
}

class _ContactFormWidgetState extends State<ContactFormWidget> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();
  final _isSending = ValueNotifier<bool>(false);
  final _statusMessage = ValueNotifier<String?>(null);

  @override
  void dispose() {
    _isSending.dispose();
    _statusMessage.dispose();
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _subjectController.dispose();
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
      final phone = _phoneController.text.trim();
      final subject = _subjectController.text.trim().isEmpty
          ? 'Contact from Portfolio - $name'
          : _subjectController.text.trim();
      final message = _messageController.text.trim();

      final body = '''Hello Aizan,

My name is $name.
Email: $email
Phone: $phone

$message

Best regards,
$name''';

      final Uri emailUri = Uri(
        scheme: 'mailto',
        path: ExternalLinks.email,
        queryParameters: {'subject': subject, 'body': body},
      );

      if (await canLaunchUrl(emailUri)) {
        await launchUrl(emailUri);
        _isSending.value = false;
        _statusMessage.value =
            'Opening your email app… If nothing opens, use Email me directly.';
      } else {
        _isSending.value = false;
        _statusMessage.value =
            'Could not open an email app. Please email ${ExternalLinks.email}.';
      }
    } catch (_) {
      _isSending.value = false;
      _statusMessage.value =
          'Something went wrong. Please email ${ExternalLinks.email}.';
    }
  }

  InputDecoration _decoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: AppColors().textMuted),
      filled: true,
      fillColor: AppColors().surfaceSolid,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors().textMuted.withValues(alpha: 0.35)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors().secondaryColor),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors().redColor.withValues(alpha: 0.5)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: AppColors().redColor),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 700;
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 900),
      margin: const EdgeInsets.symmetric(vertical: 24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (isNarrow) ...[
              TextFormField(
                controller: _nameController,
                decoration: _decoration('Name'),
                style: TextStyle(color: AppColors().whiteColor),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter your name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: _decoration('Email'),
                style: TextStyle(color: AppColors().whiteColor),
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Enter your email';
                  if (!v.contains('@') || !v.contains('.')) {
                    return 'Enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _phoneController,
                decoration: _decoration('Phone number'),
                style: TextStyle(color: AppColors().whiteColor),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _subjectController,
                decoration: _decoration('Subject'),
                style: TextStyle(color: AppColors().whiteColor),
              ),
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _nameController,
                          decoration: _decoration('Name'),
                          style: TextStyle(color: AppColors().whiteColor),
                          validator: (v) =>
                              v == null || v.isEmpty ? 'Enter your name' : null,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _phoneController,
                          decoration: _decoration('Phone number'),
                          style: TextStyle(color: AppColors().whiteColor),
                          keyboardType: TextInputType.phone,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _emailController,
                          decoration: _decoration('Email'),
                          style: TextStyle(color: AppColors().whiteColor),
                          keyboardType: TextInputType.emailAddress,
                          validator: (v) {
                            if (v == null || v.isEmpty) {
                              return 'Enter your email';
                            }
                            if (!v.contains('@') || !v.contains('.')) {
                              return 'Enter a valid email';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _subjectController,
                          decoration: _decoration('Subject'),
                          style: TextStyle(color: AppColors().whiteColor),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _messageController,
              decoration: _decoration('Message...'),
              style: TextStyle(color: AppColors().whiteColor),
              maxLines: 6,
              validator: (v) =>
                  v == null || v.isEmpty ? 'Enter a message' : null,
            ),
            const SizedBox(height: 24),
            Align(
              alignment:
                  isNarrow ? Alignment.center : Alignment.centerRight,
              child: ValueListenableBuilder<bool>(
                valueListenable: _isSending,
                builder: (context, isSending, _) {
                  return CustomFilledButton(
                    text: 'Send',
                    onPressed: _submitForm,
                    isLoading: isSending,
                    fontSize: 16,
                  );
                },
              ),
            ),
            ValueListenableBuilder<String?>(
              valueListenable: _statusMessage,
              builder: (context, status, _) {
                if (status == null) return const SizedBox.shrink();
                return Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Text(
                    status,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: status.contains('Opening')
                          ? AppColors().secondaryColor
                          : AppColors().redColor,
                      fontSize: 13,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
