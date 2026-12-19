/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:hopalong_client/src/protocol/protocol.dart' as _i2mgi976;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../rides/ride_match_item.dart' as _irjb50mc;
import '../settlements/driver_cancellation_event.dart' as _it484uvh;

/// Response returned when a driver cancels late and backup options are prepared.
abstract class BackupSwapView
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BackupSwapView._({
    required this.event,
    required this.message,
    required this.backupOptions,
    required this.waitlistFallbackNote,
  });

  factory BackupSwapView({
    required _it484uvh.DriverCancellationEvent event,
    required String message,
    required List<_irjb50mc.RideMatchItem> backupOptions,
    required String waitlistFallbackNote,
  }) = _BackupSwapViewImpl;

  factory BackupSwapView.fromJson(Map<String, dynamic> jsonSerialization) {
    return BackupSwapView(
      event: _i2mgi976.Protocol()
          .deserialize<_it484uvh.DriverCancellationEvent>(
            jsonSerialization['event'],
          ),
      message: jsonSerialization['message'] as String,
      backupOptions: _i2mgi976.Protocol()
          .deserialize<List<_irjb50mc.RideMatchItem>>(
            jsonSerialization['backupOptions'],
          ),
      waitlistFallbackNote: jsonSerialization['waitlistFallbackNote'] as String,
    );
  }

  /// Saved DriverCancellationEvent row.
  _it484uvh.DriverCancellationEvent event;

  /// Clear reliability impact message (e.g. 'Driver cancelled late — reliability dipped (-5).').
  String message;

  /// Backup match options excluding the cancelled driver.
  List<_irjb50mc.RideMatchItem> backupOptions;

  /// Waitlist fallback note when no backup route is available.
  String waitlistFallbackNote;

  /// Returns a shallow copy of this [BackupSwapView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BackupSwapView copyWith({
    _it484uvh.DriverCancellationEvent? event,
    String? message,
    List<_irjb50mc.RideMatchItem>? backupOptions,
    String? waitlistFallbackNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BackupSwapView',
      'event': event.toJson(),
      'message': message,
      'backupOptions': backupOptions.toJson(valueToJson: (v) => v.toJson()),
      'waitlistFallbackNote': waitlistFallbackNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BackupSwapView',
      'event': event.toJsonForProtocol(),
      'message': message,
      'backupOptions': backupOptions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'waitlistFallbackNote': waitlistFallbackNote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BackupSwapViewImpl extends BackupSwapView {
  _BackupSwapViewImpl({
    required _it484uvh.DriverCancellationEvent event,
    required String message,
    required List<_irjb50mc.RideMatchItem> backupOptions,
    required String waitlistFallbackNote,
  }) : super._(
         event: event,
         message: message,
         backupOptions: backupOptions,
         waitlistFallbackNote: waitlistFallbackNote,
       );

  /// Returns a shallow copy of this [BackupSwapView]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BackupSwapView copyWith({
    _it484uvh.DriverCancellationEvent? event,
    String? message,
    List<_irjb50mc.RideMatchItem>? backupOptions,
    String? waitlistFallbackNote,
  }) {
    return BackupSwapView(
      event: event ?? this.event.copyWith(),
      message: message ?? this.message,
      backupOptions:
          backupOptions ??
          this.backupOptions.map((e0) => e0.copyWith()).toList(),
      waitlistFallbackNote: waitlistFallbackNote ?? this.waitlistFallbackNote,
    );
  }
}
