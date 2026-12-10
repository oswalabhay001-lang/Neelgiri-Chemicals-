import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';
import 'lead_detail_screen.dart';

/// Leads list fed (per the spec) from IndiaMART / TradeIndia / manual
/// capture, with the stage/source filters and AI lead score the spec
/// calls for. Tapping a row opens the full lead timeline.
class LeadsScreen extends StatefulWidget {
  const LeadsScreen({super.key});

  @override
  State<LeadsScreen> createState() => _LeadsScreenState();
}

class _LeadsScreenState extends State<LeadsScreen> {
  String _stageFilter = 'All';
  String _query = '';

  List<Lead> get _filtered {
    return MockData.leads.where((l) {
      final matchesStage = _stageFilter == 'All' || l.stage == _stageFilter;
      final matchesQuery = _query.isEmpty ||
          l.company.toLowerCase().contains(_query.toLowerCase()) ||
          l.product.toLowerCase().contains(_query.toLowerCase());
      return matchesStage && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final leads = _filtered;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            children: [
              AppSearchField(hint: 'Search leads, company, product...', onChanged: (v) => setState(() => _query = v)),
              const SizedBox(height: 12),
              FilterChipsRow(
                options: ['All', ...kLeadStages],
                selected: _stageFilter,
                onSelected: (v) => setState(() => _stageFilter = v),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: leads.isEmpty
                    ? const EmptyState(message: 'No leads match this filter.', icon: Icons.person_search_outlined)
                    : ListView.separated(
                        itemCount: leads.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, i) => _LeadCard(lead: leads[i]),
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showNewLeadSheet(context),
        icon: const Icon(Icons.add),
        label: const Text('New Lead'),
      ),
    );
  }

  void _showNewLeadSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _NewLeadSheet(),
    );
  }
}

class _LeadCard extends StatelessWidget {
  final Lead lead;
  const _LeadCard({required this.lead});

  Color get _scoreColor => lead.aiScore >= 75 ? AppColors.green : lead.aiScore >= 55 ? AppColors.amber : AppColors.steel;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => LeadDetailScreen(lead: lead))),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(lead.company, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                        const SizedBox(height: 2),
                        Text('${lead.id} · ${lead.source}', style: TextStyle(fontSize: 11, color: AppColors.steel)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: _scoreColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      children: [
                        Icon(Icons.bolt, size: 13, color: _scoreColor),
                        const SizedBox(width: 2),
                        Text('${lead.aiScore}', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: _scoreColor)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text('${lead.product} · ${lead.quantity}', style: const TextStyle(fontSize: 12.5)),
              const SizedBox(height: 10),
              Row(
                children: [
                  StatusPill(label: lead.stage),
                  const Spacer(),
                  Text(lead.value, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, fontFamily: 'monospace')),
                ],
              ),
              if (lead.nextFollowUp != '—') ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.schedule, size: 13, color: AppColors.steel),
                    const SizedBox(width: 4),
                    Text('Next follow-up: ${lead.nextFollowUp}', style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _NewLeadSheet extends StatefulWidget {
  const _NewLeadSheet();

  @override
  State<_NewLeadSheet> createState() => _NewLeadSheetState();
}

class _NewLeadSheetState extends State<_NewLeadSheet> {
  String _source = 'Manual Entry';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.lineLight, borderRadius: BorderRadius.circular(4)))),
              const SizedBox(height: 16),
              const Text('New Lead', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),
              const TextField(decoration: InputDecoration(labelText: 'Company name')),
              const SizedBox(height: 12),
              const TextField(decoration: InputDecoration(labelText: 'Contact person')),
              const SizedBox(height: 12),
              const TextField(decoration: InputDecoration(labelText: 'Phone number'), keyboardType: TextInputType.phone),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: _source,
                decoration: const InputDecoration(labelText: 'Source'),
                items: ['Manual Entry', 'IndiaMART', 'TradeIndia', 'WhatsApp', 'Referral']
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => _source = v ?? _source),
              ),
              const SizedBox(height: 12),
              const TextField(decoration: InputDecoration(labelText: 'Product requirement')),
              const SizedBox(height: 12),
              const TextField(decoration: InputDecoration(labelText: 'Quantity')),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Lead captured and queued for assignment.')));
                },
                child: const Text('Save Lead'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
