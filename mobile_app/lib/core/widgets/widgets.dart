import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Small shared UI building blocks reused across every module screen,
/// kept in one file so the visual language (badges, stat tiles, section
/// headers...) stays obviously consistent.

class StatusPill extends StatelessWidget {
  final String label;
  final Color? color;
  const StatusPill({super.key, required this.label, this.color});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.stageColor(label);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: c),
      ),
    );
  }
}

class PriorityPill extends StatelessWidget {
  final String priority;
  const PriorityPill({super.key, required this.priority});

  Color get _color => switch (priority) {
        'Urgent' => AppColors.red,
        'High' => AppColors.amber,
        'Low' => AppColors.steel,
        _ => AppColors.blue,
      };

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          margin: const EdgeInsets.only(right: 5),
          decoration: BoxDecoration(color: _color, shape: BoxShape.circle),
        ),
        Text(priority, style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w500, color: _color)),
      ],
    );
  }
}

class StatTile extends StatelessWidget {
  final String label;
  final String value;
  final String? sub;
  final Color? subColor;
  final IconData? icon;
  final VoidCallback? onTap;

  const StatTile({
    super.key,
    required this.label,
    required this.value,
    this.sub,
    this.subColor,
    this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final steel = AppColors.steel;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: steel, letterSpacing: .2),
                    ),
                  ),
                  if (icon != null) Icon(icon, size: 16, color: steel),
                ],
              ),
              const SizedBox(height: 8),
              Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
              if (sub != null) ...[
                const SizedBox(height: 4),
                Text(sub!, style: TextStyle(fontSize: 11.5, color: subColor ?? steel)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class StatGrid extends StatelessWidget {
  final List<StatTile> tiles;
  const StatGrid({super.key, required this.tiles});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 10,
      crossAxisSpacing: 10,
      childAspectRatio: 1.5,
      children: tiles,
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? hint;
  final Widget? trailing;
  const SectionHeader({super.key, required this.title, this.hint, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 22, bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                if (hint != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(hint!, style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
                  ),
              ],
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  final String message;
  final IconData icon;
  const EmptyState({super.key, required this.message, this.icon = Icons.inbox_outlined});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          Icon(icon, size: 34, color: AppColors.steel.withValues(alpha: 0.6)),
          const SizedBox(height: 10),
          Text(message, style: TextStyle(fontSize: 12.5, color: AppColors.steel), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

class ProgressBar extends StatelessWidget {
  final double value; // 0..1
  final Color? color;
  const ProgressBar({super.key, required this.value, this.color});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: LinearProgressIndicator(
        value: value.clamp(0, 1),
        minHeight: 6,
        backgroundColor: AppColors.lineLight,
        valueColor: AlwaysStoppedAnimation(color ?? AppColors.petrol),
      ),
    );
  }
}

class AvatarBadge extends StatelessWidget {
  final String initials;
  final double size;
  const AvatarBadge({super.key, required this.initials, this.size = 36});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: AppColors.petrol,
      child: Text(
        initials,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: size * 0.33),
      ),
    );
  }
}

class AppSearchField extends StatelessWidget {
  final String hint;
  final ValueChanged<String>? onChanged;
  const AppSearchField({super.key, required this.hint, this.onChanged});

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: const Icon(Icons.search, size: 20),
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      ),
    );
  }
}

/// Horizontally scrollable pill filter row (e.g. "All / Today / Pending").
class FilterChipsRow extends StatelessWidget {
  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelected;
  const FilterChipsRow({super.key, required this.options, required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: options.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final opt = options[i];
          final isSelected = opt == selected;
          return ChoiceChip(
            label: Text(opt),
            selected: isSelected,
            onSelected: (_) => onSelected(opt),
            selectedColor: AppColors.ink,
            labelStyle: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: isSelected ? Colors.white : null,
            ),
            backgroundColor: Colors.transparent,
            side: BorderSide(color: isSelected ? AppColors.ink : AppColors.lineLight),
            shape: const StadiumBorder(),
          );
        },
      ),
    );
  }
}

/// Dropdown-styled status selector used by warehouse/purchase screens to
/// update an order's status in place.
class StatusDropdown extends StatelessWidget {
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;
  const StatusDropdown({super.key, required this.value, required this.options, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final color = AppColors.stageColor(value);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isDense: true,
          icon: Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: color),
          style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: color),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
          items: options
              .map((o) => DropdownMenuItem(value: o, child: Text(o)))
              .toList(),
        ),
      ),
    );
  }
}

class AttachmentChip extends StatelessWidget {
  final String label;
  final IconData icon;
  const AttachmentChip({super.key, required this.label, this.icon = Icons.attach_file});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 15, color: AppColors.steel),
      label: Text(label),
      visualDensity: VisualDensity.compact,
    );
  }
}

class UploadTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback? onTap;
  const UploadTile({super.key, required this.label, this.icon = Icons.camera_alt_outlined, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 84,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.lineLight, style: BorderStyle.solid),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.steel, size: 22),
            const SizedBox(height: 6),
            Text(label, style: TextStyle(fontSize: 11, color: AppColors.steel)),
          ],
        ),
      ),
    );
  }
}
