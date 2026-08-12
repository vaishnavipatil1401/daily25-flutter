import 'package:flutter/material.dart';
import '../../app/theme/app_theme.dart';
import '../../core/widgets/ui.dart';
import '../../routes/app_routes.dart';

Future<void> showComplimentSheet(
  BuildContext context, {
  String subject = 'About',
}) => showModalBottomSheet(
  context: context,
  isScrollControlled: true,
  backgroundColor: Colors.transparent,
  builder: (_) => ComplimentSheet(subject: subject),
);

class ComplimentSheet extends StatefulWidget {
  const ComplimentSheet({super.key, required this.subject});

  final String subject;
  @override
  State<ComplimentSheet> createState() => _ComplimentSheetState();
}

class _ComplimentSheetState extends State<ComplimentSheet> {
  final controller = TextEditingController();
  bool rose = false;
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final active = rose || controller.text.trim().isNotEmpty;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
        ),
        child: SafeArea(
          top: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 35,
                  height: 5,
                  decoration: BoxDecoration(
                    color: AppColors.line,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'COMPLIMENTING',
                style: TextStyle(
                  color: AppColors.muted,
                  fontSize: 10,
                  letterSpacing: 1.2,
                ),
              ),
              Text(
                widget.subject,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  StatusPill('3 comments', icon: Icons.chat_bubble_outline),
                  StatusPill('2 roses', icon: Icons.local_florist),
                  StatusPill(
                    '5,258 balance',
                    color: AppColors.amber,
                    icon: Icons.monetization_on_outlined,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  TextField(
                    controller: controller,
                    maxLength: 140,
                    maxLines: 3,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      hintText: 'Write a sweet compliment...',
                      counterText: '',
                      contentPadding: EdgeInsets.fromLTRB(14, 13, 14, 28),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.line),
                        borderRadius: BorderRadius.all(Radius.circular(14)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: AppColors.rose),
                        borderRadius: BorderRadius.all(Radius.circular(14)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        minimumSize: const Size(0, 28),
                      ),
                      onPressed: () async {
                        final value = await Navigator.pushNamed(
                          context,
                          AppRoutes.complimentIdeas,
                        );
                        if (value is String) {
                          controller.text = value;
                          setState(() {});
                        }
                      },
                      icon: const Icon(Icons.lightbulb_outline, size: 14),
                      label: const Text('Try', style: TextStyle(fontSize: 11)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: ChoiceChip(
                      selected: rose,
                      showCheckmark: true,
                      label: const SizedBox(
                        width: double.infinity,
                        child: Text('🌹  Rose', textAlign: TextAlign.center),
                      ),
                      onSelected: (v) => setState(() => rose = v),
                      selectedColor: const Color(0xFFFFECF1),
                      side: BorderSide(
                        color: rose ? AppColors.rose : AppColors.line,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Text('🎁'),
                      label: const Text('Select Gift'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 48),
                        side: const BorderSide(color: AppColors.line),
                      ),
                    ),
                  ),
                ],
              ),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  '${controller.text.length}/140',
                  style: const TextStyle(fontSize: 10, color: AppColors.muted),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(50, 52),
                      padding: const EdgeInsets.all(6),
                      side: const BorderSide(color: AppColors.rose),
                    ),
                    child: const Column(
                      children: [
                        Icon(Icons.favorite, size: 18),
                        Text('Like', style: TextStyle(fontSize: 9)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton(
                      onPressed: active ? () => Navigator.pop(context) : null,
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 52),
                        backgroundColor: AppColors.rose,
                        disabledBackgroundColor: const Color(0xFFE7BBC8),
                      ),
                      child: Text(
                        active ? 'Send 🌹 + 💬' : 'Send Compliment',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
