import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class LocationPicker extends StatefulWidget {
  const LocationPicker({
    super.key,
    this.initialProvince,
    this.initialCity,
    required this.onChanged,
  });

  final String? initialProvince;
  final String? initialCity;
  final void Function(String province, String city) onChanged;

  @override
  State<LocationPicker> createState() => _LocationPickerState();
}

class _LocationPickerState extends State<LocationPicker> {
  List<Map<String, dynamic>> _provinces = [];
  List<String> _cities = [];
  String? _selectedProvince;
  String? _selectedCity;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _selectedProvince = widget.initialProvince;
    _selectedCity = widget.initialCity;
    _loadData();
  }

  Future<void> _loadData() async {
    final jsonStr =
        await rootBundle.loadString('assets/data/china_locations.json');
    final list = (json.decode(jsonStr) as List<dynamic>)
        .map((e) => Map<String, dynamic>.from(e as Map))
        .toList();
    setState(() {
      _provinces = list;
      _loading = false;
      if (_selectedProvince != null) {
        _updateCities();
      }
    });
  }

  void _updateCities() {
    final provinceData = _provinces.cast<Map<String, dynamic>?>().firstWhere(
          (p) => p?['province'] == _selectedProvince,
          orElse: () => null,
        );
    _cities = (provinceData?['cities'] as List<dynamic>?)
            ?.map((c) => c.toString())
            .toList() ??
        [];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('选择省份',
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        _dropdown(
          value: _selectedProvince,
          hint: '请选择省份',
          items: _provinces
              .map((p) => p['province'] as String)
              .toList(),
          onChanged: (v) {
            setState(() {
              _selectedProvince = v;
              _selectedCity = null;
              _updateCities();
            });
            if (v != null && _selectedCity != null) {
              widget.onChanged(v, _selectedCity!);
            }
          },
        ),
        const SizedBox(height: 16),
        Text('选择城市',
            style: theme.textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        _dropdown(
          value: _selectedCity,
          hint: '请选择城市',
          items: _cities,
          enabled: _selectedProvince != null,
          onChanged: (v) {
            setState(() => _selectedCity = v);
            if (_selectedProvince != null && v != null) {
              widget.onChanged(_selectedProvince!, v);
            }
          },
        ),
      ],
    );
  }

  Widget _dropdown({
    required String? value,
    required String hint,
    required List<String> items,
    required void Function(String?) onChanged,
    bool enabled = true,
  }) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: enabled
            ? theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3)
            : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButton<String>(
        value: value,
        hint: Text(hint,
            style: TextStyle(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.3))),
        isExpanded: true,
        underline: const SizedBox(),
        dropdownColor: theme.colorScheme.surface,
        items: items
            .map((c) => DropdownMenuItem(value: c, child: Text(c)))
            .toList(),
        onChanged: enabled ? onChanged : null,
      ),
    );
  }
}

Future<String?> showLocationPickerDialog(
  BuildContext context, {
  String? currentProvince,
  String? currentCity,
}) {
  String? province = currentProvince;
  String? city = currentCity;

  return showDialog<String>(
    context: context,
    builder: (ctx) {
      return StatefulBuilder(
        builder: (ctx, setDialogState) {
          return AlertDialog(
            title: const Text('选择出生地点'),
            content: SizedBox(
              width: double.maxFinite,
              child: LocationPicker(
                initialProvince: province,
                initialCity: city,
                onChanged: (p, c) {
                  province = p;
                  city = c;
                },
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('取消'),
              ),
              FilledButton(
                onPressed: (province != null && city != null)
                    ? () => Navigator.pop(ctx, '$province $city')
                    : null,
                child: const Text('确定'),
              ),
            ],
          );
        },
      );
    },
  );
}
