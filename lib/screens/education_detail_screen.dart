import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/education.dart';

class EducationDetailScreen extends StatelessWidget {
  const EducationDetailScreen({super.key, required this.education});
  final Education education;

  @override
  Widget build(BuildContext context) {
    final period = education.endYear.isEmpty
        ? '${education.startYear} - Present'
        : '${education.startYear} - ${education.endYear}';
    return Scaffold(
      appBar: AppBar(title: Text(education.institution)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              education.institution,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              education.degree,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(period, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
