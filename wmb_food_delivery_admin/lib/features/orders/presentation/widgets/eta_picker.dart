import '../../../../core/theme/color_schemes.dart';
// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ETAPicker extends StatefulWidget {
  final DateTime? currentETA;
  final Function(DateTime) onETASaved;

  const ETAPicker({
    super.key,
    required this.currentETA,
    required this.onETASaved,
  });

  @override
  State<ETAPicker> createState() => _ETAPickerState();
}

class _ETAPickerState extends State<ETAPicker> {
  DateTime? _selectedDateTime;

  @override
  void initState() {
    super.initState();
    _selectedDateTime = widget.currentETA;
  }

  Future<void> _pickDateTime() async {
    final now = DateTime.now();

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime ?? now.add(const Duration(hours: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 7)),
      helpText: 'Select Delivery Date',
    );

    if (pickedDate == null) return;

    final pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(
        _selectedDateTime ?? now.add(const Duration(hours: 1)),
      ),
      helpText: 'Select Delivery Time',
    );

    if (pickedTime == null) return;

    setState(() {
      _selectedDateTime = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );
    });
  }

  void _saveETA() {
    if (_selectedDateTime != null) {
      widget.onETASaved(_selectedDateTime!);
    }
  }

  void _addQuickTime(Duration duration) {
    setState(() {
      _selectedDateTime = DateTime.now().add(duration);
    });
    _saveETA();
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM dd, yyyy HH:mm');

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blue.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.blue[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.access_time, color: AppColors.blue, size: 24),
              SizedBox(width: 8),
              Text(
                'Estimated Delivery Time',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.blue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (widget.currentETA != null)
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.blue[100]!),
              ),
              child: Row(
                children: [
                  const Icon(Icons.schedule, size: 20, color: AppColors.blue),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Current: ${dateFormat.format(widget.currentETA!)}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.grey[100],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, size: 20, color: AppColors.grey),
                  SizedBox(width: 8),
                  Text('No ETA set', style: TextStyle(color: AppColors.grey)),
                ],
              ),
            ),
          const SizedBox(height: 12),
          const Text(
            'Quick Set ETA:',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.grey,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _QuickTimeChip(
                label: '30 min',
                onTap: () => _addQuickTime(const Duration(minutes: 30)),
              ),
              _QuickTimeChip(
                label: '1 hour',
                onTap: () => _addQuickTime(const Duration(hours: 1)),
              ),
              _QuickTimeChip(
                label: '2 hours',
                onTap: () => _addQuickTime(const Duration(hours: 2)),
              ),
              _QuickTimeChip(
                label: '3 hours',
                onTap: () => _addQuickTime(const Duration(hours: 3)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _pickDateTime,
                  icon: const Icon(Icons.calendar_today, size: 18),
                  label: Text(
                    _selectedDateTime != null
                        ? dateFormat.format(_selectedDateTime!)
                        : 'Pick Date & Time',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.blue,
                    side: const BorderSide(color: AppColors.blue),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                onPressed: _selectedDateTime != null ? _saveETA : null,
                icon: const Icon(Icons.save, size: 18),
                label: const Text('Save'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.blue,
                  foregroundColor: AppColors.white,
                  disabledBackgroundColor: AppColors.grey[300],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickTimeChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _QuickTimeChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.blue[50],
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.blue[200]!),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.blue,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
