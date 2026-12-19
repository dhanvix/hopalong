// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../theme/milkar_theme.dart';
import 'milkar_card.dart';

/// Modal bottom sheet allowing a driver to publish a multi-stop daily route.
class OfferRouteSheet extends StatefulWidget {
  const OfferRouteSheet({
    super.key,
    required this.driver,
    required this.stops,
    required this.onSaved,
  });

  final AppUser driver;
  final List<RouteStop> stops;
  final ValueChanged<DriverRouteView> onSaved;

  @override
  State<OfferRouteSheet> createState() => _OfferRouteSheetState();
}

class _OfferRouteSheetState extends State<OfferRouteSheet> {
  String _vehicleType = 'car';
  int _departureMinutes = 510; // 08:30
  int _totalSeats = 2;
  bool _womenOnlyOnly = false;
  final List<String> _selectedStops = [];

  bool _isBusy = false;
  String? _errorText;

  static const _timeOptions = <int, String>{
    480: '08:00',
    505: '08:25',
    510: '08:30',
    515: '08:35',
    540: '09:00',
    570: '09:30',
  };

  @override
  void initState() {
    super.initState();
    _vehicleType = widget.driver.rolePreference == 'driver_bike'
        ? 'bike'
        : 'car';
    _totalSeats = _vehicleType == 'bike' ? 1 : 2;
    _womenOnlyOnly = widget.driver.womenOnlyPreference;
  }

  void _toggleStop(String stopName) {
    setState(() {
      if (_selectedStops.contains(stopName)) {
        _selectedStops.remove(stopName);
      } else {
        _selectedStops.add(stopName);
      }
      _errorText = null;
    });
  }

  Future<void> _save() async {
    final driverId = widget.driver.id;
    if (driverId == null) return;
    if (_selectedStops.length < 2) {
      setState(() => _errorText = 'Pick at least 2 stops in order.');
      return;
    }

    setState(() {
      _isBusy = true;
      _errorText = null;
    });
    try {
      final created = await client.ride.saveOfferedRoute(
        driverUserId: driverId,
        vehicleType: _vehicleType,
        stopNames: _selectedStops,
        departureMinutes: _departureMinutes,
        repeatDays: 'Mon,Tue,Wed,Thu,Fri',
        totalSeats: _vehicleType == 'bike' ? 1 : _totalSeats,
        womenOnlyOnly: _womenOnlyOnly,
      );
      if (!mounted) return;
      widget.onSaved(created);
      Navigator.of(context).pop();
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isBusy = false;
        _errorText = 'Could not save route right now.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Offer Daily Route', style: textTheme.titleLarge),
            const SizedBox(height: 4),
            Text(
              'Tap stops in order to create relay-ready segments.',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),

            // Vehicle & Seats row
            Row(
              children: [
                Expanded(
                  child: _MiniSelectChip(
                    label: 'Car',
                    icon: Icons.directions_car_outlined,
                    isSelected: _vehicleType == 'car',
                    onTap: () => setState(() {
                      _vehicleType = 'car';
                      if (_totalSeats < 1) _totalSeats = 2;
                    }),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _MiniSelectChip(
                    label: 'Bike',
                    icon: Icons.two_wheeler_outlined,
                    isSelected: _vehicleType == 'bike',
                    onTap: () => setState(() {
                      _vehicleType = 'bike';
                      _totalSeats = 1;
                    }),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Departure time chips
            Text('Departure (Mon–Fri)', style: textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _timeOptions.entries.map((entry) {
                final selected = _departureMinutes == entry.key;
                return ChoiceChip(
                  label: Text(entry.value),
                  selected: selected,
                  selectedColor: MilkarColors.mint,
                  backgroundColor: MilkarColors.background,
                  side: BorderSide(
                    color: selected
                        ? MilkarColors.primary
                        : MilkarColors.border,
                  ),
                  labelStyle: textTheme.bodySmall?.copyWith(
                    color: selected
                        ? MilkarColors.primary
                        : MilkarColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) =>
                      setState(() => _departureMinutes = entry.key),
                );
              }).toList(),
            ),
            if (_vehicleType == 'car') ...[
              const SizedBox(height: 14),
              Row(
                children: [
                  Text('Seats offered', style: textTheme.titleSmall),
                  const Spacer(),
                  for (final count in [1, 2, 3])
                    Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: ChoiceChip(
                        label: Text('$count'),
                        selected: _totalSeats == count,
                        selectedColor: MilkarColors.mint,
                        backgroundColor: MilkarColors.background,
                        side: BorderSide(
                          color: _totalSeats == count
                              ? MilkarColors.primary
                              : MilkarColors.border,
                        ),
                        onSelected: (_) => setState(() => _totalSeats = count),
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 14),

            // Ordered stop picker
            Text('Stops in order', style: textTheme.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: widget.stops.map((stop) {
                final orderIndex = _selectedStops.indexOf(stop.name);
                final isSelected = orderIndex >= 0;
                return FilterChip(
                  label: Text(
                    isSelected ? '${orderIndex + 1}. ${stop.name}' : stop.name,
                  ),
                  selected: isSelected,
                  selectedColor: MilkarColors.mint,
                  checkmarkColor: MilkarColors.primary,
                  backgroundColor: MilkarColors.background,
                  side: BorderSide(
                    color: isSelected
                        ? MilkarColors.primary
                        : MilkarColors.border,
                  ),
                  labelStyle: textTheme.bodySmall?.copyWith(
                    color: isSelected
                        ? MilkarColors.primary
                        : MilkarColors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                  onSelected: (_) => _toggleStop(stop.name),
                );
              }).toList(),
            ),
            if (_selectedStops.length >= 2) ...[
              const SizedBox(height: 10),
              Text(
                _selectedStops.join(' → '),
                style: textTheme.bodySmall?.copyWith(
                  color: MilkarColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 14),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: MilkarColors.background,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: MilkarColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Women-Only route',
                      style: textTheme.titleSmall,
                    ),
                  ),
                  Switch(
                    value: _womenOnlyOnly,
                    activeThumbColor: MilkarColors.primary,
                    onChanged: (v) => setState(() => _womenOnlyOnly = v),
                  ),
                ],
              ),
            ),

            if (_errorText != null) ...[
              const SizedBox(height: 10),
              MilkarPill(
                label: _errorText!,
                icon: Icons.info_outline_rounded,
                backgroundColor: MilkarColors.warning.withValues(alpha: 0.1),
                foregroundColor: MilkarColors.warning,
              ),
            ],
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isBusy ? null : _save,
              child: Text(_isBusy ? 'Publishing...' : 'Publish Route'),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniSelectChip extends StatelessWidget {
  const _MiniSelectChip({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? MilkarColors.mint : MilkarColors.background,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? MilkarColors.primary : MilkarColors.border,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 16,
                color: isSelected
                    ? MilkarColors.primary
                    : MilkarColors.textSecondary,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isSelected
                      ? MilkarColors.primary
                      : MilkarColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
