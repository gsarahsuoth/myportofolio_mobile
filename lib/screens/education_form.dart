import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';
import 'package:myportofolio_mobile/services/api_client.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:myportofolio_mobile/widgets/auth_guard.dart';
import 'package:myportofolio_mobile/widgets/left_drawer.dart';
import 'package:provider/provider.dart';

class EducationFormPage extends StatefulWidget {
  const EducationFormPage({super.key});

  @override
  State<EducationFormPage> createState() => _EducationFormPageState();
}

class _EducationFormPageState extends State<EducationFormPage> {
  final _formKey = GlobalKey<FormState>();
  String _institution = '';
  String _degree = '';
  String _startYear = '';
  String _endYear = '';
  bool _isSubmitting = false;

  InputDecoration _decoration(String label, {String? hint}) => InputDecoration(
    labelText: label,
    hintText: hint,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(5)),
  );

  Widget _textField({
    required String label,
    required ValueChanged<String> onChanged,
    String? hint,
    int maxLines = 1,
    int? maxLength,
    TextInputType keyboardType = TextInputType.text,
    bool required = false,
    String? Function(String?)? validator,
  }) => Padding(
    padding: const EdgeInsets.all(8),
    child: TextFormField(
      maxLines: maxLines,
      maxLength: maxLength,
      keyboardType: keyboardType,
      decoration: _decoration(label, hint: hint),
      onChanged: onChanged,
      validator:
          validator ??
          (required
              ? (value) => value == null || value.trim().isEmpty
                    ? 'Please enter $label.'
                    : null
              : null),
    ),
  );

  void _showError(int statusCode) {
    if (!mounted) {
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Failed to add education ($statusCode).')),
      );
  }

  Future<void> _showSuccess(Education education) async {
    if (!mounted) {
      return;
    }
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Education added successfully!'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Institution Name: ${education.institution}'),
            Text('Degree: ${education.degree}'),
            Text('Start Year: ${education.startYear}'),
            Text(
              'End Year: ${education.endYear.isEmpty ? 'Ongoing' : education.endYear}',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    final authState = context.read<AuthState>();
    final apiClient = context.read<ApiClient>();
    var allowed = await ensureLoggedIn(context);
    if (!mounted || !allowed) {
      return;
    }
    var token = authState.token;
    if (token == null) {
      return;
    }

    final education = Education(
      institution: _institution.trim(),
      degree: _degree.trim(),
      startYear: _startYear.trim(),
      endYear: _endYear.trim(),
    );

    setState(() => _isSubmitting = true);
    try {
      await apiClient.createEducation(education, token: token);
      await _showSuccess(education);
    } on ApiException catch (error) {
      if (!mounted) {
        return;
      }
      if (error.statusCode != 401) {
        _showError(error.statusCode);
      } else {
        await authState.logout();
        if (!mounted) {
          return;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Session expired. Please log in again.'),
          ),
        );
        allowed = await ensureLoggedIn(context);
        if (!mounted || !allowed) {
          return;
        }
        token = authState.token;
        if (token == null) {
          return;
        }
        try {
          await apiClient.createEducation(education, token: token);
          await _showSuccess(education);
        } on ApiException catch (retryError) {
          _showError(retryError.statusCode);
        }
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  String? _validateYear(String? value, {bool isEnd = false}) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) {
      return isEnd ? null : 'Please enter Start Year.';
    }
    final year = int.tryParse(text);
    if (year == null) {
      return '${isEnd ? 'End' : 'Start'} Year must be a valid number.';
    }
    if (isEnd) {
      final start = int.tryParse(_startYear.trim());
      if (start != null && year < start) {
        return 'End Year cannot be earlier than Start Year.';
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Center(child: Text('Add Education Form')),
      backgroundColor: Colors.indigo,
      foregroundColor: Colors.white,
    ),
    drawer: const LeftDrawer(),
    body: Form(
      key: _formKey,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _textField(
              label: 'Institution Name',
              onChanged: (value) => _institution = value,
              hint: 'Universitas Indonesia',
              maxLength: 255,
              required: true,
            ),
            _textField(
              label: 'Degree',
              onChanged: (value) => _degree = value,
              hint: 'Bachelor of Computer Science',
              maxLines: 3,
              required: true,
            ),
            _textField(
              label: 'Start Year',
              onChanged: (value) => _startYear = value,
              hint: '2025',
              keyboardType: TextInputType.number,
              validator: _validateYear,
            ),
            _textField(
              label: 'End Year',
              onChanged: (value) => _endYear = value,
              hint: "2029 (Leave blank if ongoing)",
              keyboardType: TextInputType.number,
              validator: (value) => _validateYear(value, isEnd: true),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: ElevatedButton(
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(Colors.indigo),
                  ),
                  onPressed: _isSubmitting ? null : _submit,
                  child: _isSubmitting
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text(
                          'Save',
                          style: TextStyle(color: Colors.white),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
