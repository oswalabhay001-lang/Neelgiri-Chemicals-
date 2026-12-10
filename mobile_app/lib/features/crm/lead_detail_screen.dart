import 'package:flutter/material.dart';
import '../../core/models/models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// Full lead record: contact + requirement details, stage control, and
/// the follow-up timeline (calls, WhatsApp, email, meetings, attachments)
/// the spec asks for.
class LeadDetailScreen extends StatefulWidget {
  final Lead lead;
  const LeadDetailScreen({super.key, required this.lead});

  @override
  State<LeadDetailScreen> createState() => _LeadDetailScreenState();
}

class _LeadDetailScreenState extends State<LeadDetailScreen> {
  late String _stage;

  @override
  void initState() {
    super.initState();
    _stage = widget.lead.stage;
  }

  @override
  Widget build(BuildContext context) {
    final lead = widget.lead;
    return Scaffold(
      appBar: AppBar(
        title: Text(lead.company, overflow: TextOverflow.ellipsis),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Row(
            children: [
              Expanded(
                child: StatusDropdown(
                  value: _stage,
                  options: kLeadStages,
                  onChanged: (v) => setState(() {
                    _stage = v;
                    lead.stage = v;
                  }),
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                decoration: BoxDecoration(color: AppColors.greenSoft, borderRadius: BorderRadius.circular(8)),
                child: Row(
                  children: [
                    const Icon(Icons.bolt, size: 15, color: AppColors.green),
                    const SizedBox(width: 4),
                    Text('AI Score ${lead.aiScore}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.green)),
                  ],
                ),
              ),
            ],
          ),
          const SectionHeader(title: 'Lead details'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  _row('Contact', lead.name),
                  _row('Phone', lead.phone),
                  _row('Email', lead.email),
                  _row('Location', '${lead.city}, ${lead.state}'),
                  _row('Requirement', lead.requirement),
                  _row('Product', '${lead.product} · ${lead.quantity}'),
                  _row('Source', lead.source),
                  _row('Captured on', lead.date),
                  _row('Assigned to', lead.assignedTo),
                  _row('Est. value', lead.value, last: true),
                ],
              ),
            ),
          ),
          const SectionHeader(title: 'Follow-up timeline'),
          if (lead.history.isEmpty) const EmptyState(message: 'No follow-ups logged yet.'),
          ...List.generate(lead.history.length, (i) {
            final f = lead.history[i];
            final isLast = i == lead.history.length - 1;
            return _TimelineItem(followUp: f, isLast: isLast);
          }),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: () => _showLogFollowUp(context),
            icon: const Icon(Icons.add_comment_outlined, size: 18),
            label: const Text('Log Follow-up'),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              AttachmentChip(label: 'Quotation.pdf', icon: Icons.picture_as_pdf_outlined),
              AttachmentChip(label: 'Sample_photo.jpg', icon: Icons.image_outlined),
              AttachmentChip(label: 'Voice note (0:42)', icon: Icons.graphic_eq),
            ],
          ),
        ],
      ),
    );
  }

  Widget _row(String label, String value, {bool last = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: last ? 0 : 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 92, child: Text(label, style: TextStyle(fontSize: 11.5, color: AppColors.steel))),
          Expanded(child: Text(value, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500))),
        ],
      ),
    );
  }

  void _showLogFollowUp(BuildContext context) {
    String type = 'Call';
    final noteController = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Log Follow-up', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  children: ['Call', 'WhatsApp', 'Email', 'Meeting', 'Voice Note'].map((t) {
                    final selected = t == type;
                    return ChoiceChip(
                      label: Text(t),
                      selected: selected,
                      onSelected: (_) => setSheetState(() => type = t),
                      selectedColor: AppColors.petrol,
                      labelStyle: TextStyle(color: selected ? Colors.white : null, fontSize: 12),
                      shape: const StadiumBorder(),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: noteController,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Notes', alignLabelWithHint: true),
                ),
                const SizedBox(height: 12),
                const TextField(decoration: InputDecoration(labelText: 'Next follow-up date', suffixIcon: Icon(Icons.calendar_today_outlined, size: 18))),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      widget.lead.history.add(FollowUp(type: type, note: noteController.text.isEmpty ? 'No additional notes.' : noteController.text, date: 'Just now', by: 'You'));
                    });
                    Navigator.of(ctx).pop();
                  },
                  child: const Text('Save Follow-up'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final FollowUp followUp;
  final bool isLast;
  const _TimelineItem({required this.followUp, required this.isLast});

  IconData get _icon => switch (followUp.type) {
        'Call' => Icons.call_outlined,
        'WhatsApp' => Icons.chat_outlined,
        'Email' => Icons.mail_outline,
        'Meeting' => Icons.groups_outlined,
        _ => Icons.graphic_eq,
      };

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(color: AppColors.petrol.withValues(alpha: 0.12), shape: BoxShape.circle),
                child: Icon(_icon, size: 15, color: AppColors.petrol),
              ),
              if (!isLast) Expanded(child: Container(width: 1.5, color: AppColors.lineLight, margin: const EdgeInsets.symmetric(vertical: 2))),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(followUp.type, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                      const SizedBox(width: 8),
                      Text(followUp.date, style: TextStyle(fontSize: 11, color: AppColors.steel)),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(followUp.note, style: const TextStyle(fontSize: 12.5)),
                  const SizedBox(height: 2),
                  Text('by ${followUp.by}', style: TextStyle(fontSize: 10.5, color: AppColors.steel)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
