import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:inspector_app/core/theme/app_theme.dart';

class CreateReportScreen extends StatefulWidget {
  const CreateReportScreen({super.key});

  @override
  State<CreateReportScreen> createState() => _CreateReportScreenState();
}

class _CreateReportScreenState extends State<CreateReportScreen> {
  String? selectedCategory;
  String urgency = "Normal";
  bool anonymous = true;

  final TextEditingController descriptionController = TextEditingController();

  final List<String> uploadedMedia = []; // file paths placeholders

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = isDark ? AppColors.primaryLight : AppColors.primary;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Report"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Category
            Text("Category", style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Select Category",
              ),
              value: selectedCategory,
              items: [
                "Corruption",
                "Drug Dealing",
                "Child Abuse",
                "Robbery",
                "Cyber Crime",
                "Other",
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (value) => setState(() => selectedCategory = value),
            ),
            const SizedBox(height: 20),

            // Location picker
            Text("Location", style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            InkWell(
              onTap: () {
                // TODO: Implement Google Map Picker
              },
              child: Container(
                height: 150,
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey.shade900 : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: primaryColor),
                ),
                child: const Center(
                  child: Icon(FontAwesomeIcons.mapLocationDot, size: 40),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Upload media
            Text(
              "Evidence (Photo/Video/Audio)",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                ...uploadedMedia.map(
                  (file) => Chip(
                    label: Text(file.split("/").last),
                    deleteIcon: const Icon(Icons.close),
                    onDeleted: () {
                      setState(() => uploadedMedia.remove(file));
                    },
                  ),
                ),
                ActionChip(
                  avatar: Icon(Icons.upload, color: primaryColor),
                  label: const Text("Upload"),
                  onPressed: () {
                    // TODO: Pick file from gallery/camera/mic
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Urgency
            Text(
              "Urgency Level",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: "Normal", label: Text("Normal")),
                ButtonSegment(value: "Urgent", label: Text("Urgent")),
                ButtonSegment(value: "Emergency", label: Text("Emergency")),
              ],
              selected: {urgency},
              onSelectionChanged: (value) {
                setState(() => urgency = value.first);
              },
            ),
            const SizedBox(height: 20),

            // Anonymity
            SwitchListTile(
              value: anonymous,
              onChanged: (val) => setState(() => anonymous = val),
              secondary: Icon(FontAwesomeIcons.userSecret, color: primaryColor),
              title: const Text("Report Anonymously"),
              subtitle: const Text("Your identity will not be revealed."),
            ),
            const SizedBox(height: 20),

            // Description
            Text("Description", style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            TextField(
              controller: descriptionController,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: "Provide detailed description of the incident...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),

      // Floating Submit Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // TODO: Submit report
        },
        icon: const Icon(Icons.send),
        label: const Text("Submit Report"),
        backgroundColor: primaryColor,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
