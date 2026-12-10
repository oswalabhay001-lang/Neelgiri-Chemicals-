import 'package:flutter/material.dart';
import '../../core/models/models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// Visit check-in/out capture: GPS lock, selfie verification, photo
/// upload, product interest, meeting notes, signature and next
/// follow-up — the full field-capture set from the spec, condensed onto
/// one scroll screen.
class VisitCaptureScreen extends StatefulWidget {
  final ClientVisit visit;
  const VisitCaptureScreen({super.key, required this.visit});

  @override
  State<VisitCaptureScreen> createState() => _VisitCaptureScreenState();
}

class _VisitCaptureScreenState extends State<VisitCaptureScreen> {
  bool _checkedIn = false;
  final _notesController = TextEditingController();
  String _product = 'PP Copolymer';

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _checkIn() {
    setState(() {
      _checkedIn = true;
      widget.visit.checkInTime = TimeOfDay.now().format(context);
    });
  }

  void _checkOut() {
    widget.visit.status = 'done';
    widget.visit.checkOutTime = TimeOfDay.now().format(context);
    widget.visit.remarks = _notesController.text;
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Visit saved.')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.visit.clientName, overflow: TextOverflow.ellipsis)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.greenSoft, borderRadius: BorderRadius.circular(10)),
            child: Row(
              children: [
                const Icon(Icons.location_on, color: AppColors.green, size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _checkedIn ? 'GPS locked · 19.2183° N, 73.0297° E' : 'Tap "Check In" to lock GPS location',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.green),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (!_checkedIn)
            ElevatedButton.icon(
              onPressed: _checkIn,
              icon: const Icon(Icons.login),
              label: const Text('Check In'),
            )
          else ...[
            _label('Check-in time'),
            Text(widget.visit.checkInTime ?? '—', style: const TextStyle(fontFamily: 'monospace', fontSize: 13)),
            const SizedBox(height: 16),
            _label('Selfie verification'),
            const SizedBox(height: 6),
            UploadTile(label: 'Tap to capture selfie', icon: Icons.camera_alt_outlined),
            const SizedBox(height: 16),
            _label('Visit photos'),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(child: UploadTile(label: 'Site photo', icon: Icons.photo_outlined)),
                const SizedBox(width: 10),
                Expanded(child: UploadTile(label: 'Documents', icon: Icons.description_outlined)),
              ],
            ),
            const SizedBox(height: 16),
            _label('Product interest'),
            const SizedBox(height: 6),
            DropdownButtonFormField<String>(
              value: _product,
              items: ['PP Copolymer', 'Titanium Dioxide R-902', 'Bentonite N-200', 'Kaolin Q-1', 'Silica A-400']
                  .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                  .toList(),
              onChanged: (v) => setState(() => _product = v ?? _product),
            ),
            const SizedBox(height: 16),
            _label('Meeting notes'),
            const SizedBox(height: 6),
            TextField(
              controller: _notesController,
              maxLines: 3,
              decoration: const InputDecoration(hintText: 'Discussed pricing, delivery timeline...', alignLabelWithHint: true),
            ),
            const SizedBox(height: 16),
            _label('Next follow-up date'),
            const SizedBox(height: 6),
            const TextField(decoration: InputDecoration(suffixIcon: Icon(Icons.calendar_today_outlined, size: 18))),
            const SizedBox(height: 16),
            _label('Signature'),
            const SizedBox(height: 6),
            Container(
              height: 110,
              decoration: BoxDecoration(border: Border.all(color: AppColors.lineLight), borderRadius: BorderRadius.circular(10)),
              alignment: Alignment.center,
              child: Text('Sign here', style: TextStyle(fontSize: 12, color: AppColors.steel)),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: const [
                AttachmentChip(label: 'Voice note', icon: Icons.graphic_eq),
                AttachmentChip(label: 'Add file', icon: Icons.attach_file),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: _checkOut, child: const Text('Check Out & Save Visit')),
          ],
        ],
      ),
    );
  }

  Widget _label(String text) => Text(text, style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.steel, letterSpacing: .3));
}
