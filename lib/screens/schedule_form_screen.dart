import 'package:flutter/material.dart';
import 'package:progress_tracker/l10n/app_localizations.dart';

import '../services/schedule_service.dart';

enum SchedulePackageType { daily, monthly }

class ScheduleFormScreen extends StatefulWidget {
  const ScheduleFormScreen({super.key});

  @override
  State<ScheduleFormScreen> createState() => _ScheduleFormScreenState();
}

class _ScheduleFormScreenState extends State<ScheduleFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _daysCountController = TextEditingController();
  final ScheduleService _scheduleService = ScheduleService();

  SchedulePackageType _packageType = SchedulePackageType.monthly;
  bool _isSaving = false;
  final List<_ScheduleSlotInput> _slots = [
    _ScheduleSlotInput(
      dayOfWeek: DateTime.monday,
      time: const TimeOfDay(hour: 9, minute: 0),
    ),
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _daysCountController.dispose();
    super.dispose();
  }

  String _timeToString(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  Future<void> _pickTime(int index) async {
    final selected = await showTimePicker(
      context: context,
      initialTime: _slots[index].time,
    );

    if (selected == null) {
      return;
    }

    setState(() {
      _slots[index] = _slots[index].copyWith(time: selected);
    });
  }

  String _dayLabel(AppLocalizations l10n, int dayOfWeek) {
    switch (dayOfWeek) {
      case DateTime.monday:
        return l10n.weekdayMonday;
      case DateTime.tuesday:
        return l10n.weekdayTuesday;
      case DateTime.wednesday:
        return l10n.weekdayWednesday;
      case DateTime.thursday:
        return l10n.weekdayThursday;
      case DateTime.friday:
        return l10n.weekdayFriday;
      case DateTime.saturday:
        return l10n.weekdaySaturday;
      case DateTime.sunday:
        return l10n.weekdaySunday;
      default:
        return l10n.weekdayMonday;
    }
  }

  Future<void> _saveSchedule() async {
    final l10n = AppLocalizations.of(context)!;

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_slots.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.scheduleAtLeastOneSlotError)));
      return;
    }

    final parsedDaysCount = _packageType == SchedulePackageType.daily
        ? int.tryParse(_daysCountController.text.trim())
        : null;

    setState(() => _isSaving = true);
    try {
      await _scheduleService.saveScheduleAsync(
        name: _nameController.text.trim(),
        packageType: _packageType.name,
        daysCount: parsedDaysCount,
        slots: _slots
            .map(
              (slot) => ScheduleSlotDto(
                dayOfWeek: slot.dayOfWeek,
                time: _timeToString(slot.time),
              ),
            )
            .toList(),
      );

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.scheduleSaveSuccess)));
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.scheduleSaveFailed(e.toString()))),
      );
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.scheduleFormTitle),
        centerTitle: true,
        backgroundColor: const Color(0xFF6366F1),
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _nameController,
              maxLength: 100,
              decoration: InputDecoration(
                labelText: l10n.scheduleNameLabel,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              validator: (value) {
                final v = value?.trim() ?? '';
                if (v.isEmpty) {
                  return l10n.scheduleNameRequiredError;
                }
                if (v.length > 100) {
                  return l10n.scheduleNameMaxLengthError;
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<SchedulePackageType>(
              initialValue: _packageType,
              decoration: InputDecoration(
                labelText: l10n.schedulePackageTypeLabel,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: [
                DropdownMenuItem(
                  value: SchedulePackageType.daily,
                  child: Text(l10n.schedulePackageDaily),
                ),
                DropdownMenuItem(
                  value: SchedulePackageType.monthly,
                  child: Text(l10n.schedulePackageMonthly),
                ),
              ],
              onChanged: (value) {
                if (value == null) {
                  return;
                }
                setState(() => _packageType = value);
              },
            ),
            if (_packageType == SchedulePackageType.daily) ...[
              const SizedBox(height: 16),
              TextFormField(
                controller: _daysCountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.scheduleDaysCountLabel,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) {
                  if (_packageType != SchedulePackageType.daily) {
                    return null;
                  }
                  final v = value?.trim() ?? '';
                  final parsed = int.tryParse(v);
                  if (v.isEmpty || parsed == null || parsed <= 0) {
                    return l10n.scheduleDaysCountRequiredError;
                  }
                  return null;
                },
              ),
            ],
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.scheduleSlotsTitle,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      _slots.add(
                        _ScheduleSlotInput(
                          dayOfWeek: DateTime.monday,
                          time: const TimeOfDay(hour: 9, minute: 0),
                        ),
                      );
                    });
                  },
                  icon: const Icon(Icons.add),
                  label: Text(l10n.scheduleAddSlot),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ...List.generate(_slots.length, (index) {
              final slot = _slots[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE5E7EB)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<int>(
                          initialValue: slot.dayOfWeek,
                          decoration: InputDecoration(
                            labelText: l10n.scheduleDayLabel,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          items:
                              [
                                    DateTime.monday,
                                    DateTime.tuesday,
                                    DateTime.wednesday,
                                    DateTime.thursday,
                                    DateTime.friday,
                                    DateTime.saturday,
                                    DateTime.sunday,
                                  ]
                                  .map(
                                    (day) => DropdownMenuItem(
                                      value: day,
                                      child: Text(_dayLabel(l10n, day)),
                                    ),
                                  )
                                  .toList(),
                          onChanged: (value) {
                            if (value == null) {
                              return;
                            }
                            setState(() {
                              _slots[index] = slot.copyWith(dayOfWeek: value);
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _pickTime(index),
                          child: Text(_timeToString(slot.time)),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        onPressed: _slots.length == 1
                            ? null
                            : () {
                                setState(() {
                                  _slots.removeAt(index);
                                });
                              },
                        icon: const Icon(Icons.delete_outline_rounded),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 12),
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _saveSchedule,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6366F1),
                  foregroundColor: Colors.white,
                ),
                child: _isSaving
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(l10n.scheduleSaveButton),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScheduleSlotInput {
  _ScheduleSlotInput({required this.dayOfWeek, required this.time});

  final int dayOfWeek;
  final TimeOfDay time;

  _ScheduleSlotInput copyWith({int? dayOfWeek, TimeOfDay? time}) {
    return _ScheduleSlotInput(
      dayOfWeek: dayOfWeek ?? this.dayOfWeek,
      time: time ?? this.time,
    );
  }
}
