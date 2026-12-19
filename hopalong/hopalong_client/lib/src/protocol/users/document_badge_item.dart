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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// A single verified or submitted document badge displayed consistently across Milkar.
abstract class DocumentBadgeItem
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DocumentBadgeItem._({
    required this.documentName,
    required this.sourceLabel,
    required this.status,
    this.maskedRef,
  });

  factory DocumentBadgeItem({
    required String documentName,
    required String sourceLabel,
    required String status,
    String? maskedRef,
  }) = _DocumentBadgeItemImpl;

  factory DocumentBadgeItem.fromJson(Map<String, dynamic> jsonSerialization) {
    return DocumentBadgeItem(
      documentName: jsonSerialization['documentName'] as String,
      sourceLabel: jsonSerialization['sourceLabel'] as String,
      status: jsonSerialization['status'] as String,
      maskedRef: jsonSerialization['maskedRef'] as String?,
    );
  }

  /// Exact check/document name (e.g. Aadhaar, Driving License, RC, Phone OTP, MRCET Email, Live Selfie).
  String documentName;

  /// Method or review label (e.g. DigiLocker, Offline e-KYC, Submitted - Pending, Pending Review, Verified).
  String sourceLabel;

  /// Status key: 'verified' or 'pending'.
  String status;

  /// Optional masked identifier (e.g. •••• 4821). Never contains raw ID numbers.
  String? maskedRef;

  /// Returns a shallow copy of this [DocumentBadgeItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DocumentBadgeItem copyWith({
    String? documentName,
    String? sourceLabel,
    String? status,
    String? maskedRef,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DocumentBadgeItem',
      'documentName': documentName,
      'sourceLabel': sourceLabel,
      'status': status,
      if (maskedRef != null) 'maskedRef': maskedRef,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DocumentBadgeItem',
      'documentName': documentName,
      'sourceLabel': sourceLabel,
      'status': status,
      if (maskedRef != null) 'maskedRef': maskedRef,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DocumentBadgeItemImpl extends DocumentBadgeItem {
  _DocumentBadgeItemImpl({
    required String documentName,
    required String sourceLabel,
    required String status,
    String? maskedRef,
  }) : super._(
         documentName: documentName,
         sourceLabel: sourceLabel,
         status: status,
         maskedRef: maskedRef,
       );

  /// Returns a shallow copy of this [DocumentBadgeItem]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DocumentBadgeItem copyWith({
    String? documentName,
    String? sourceLabel,
    String? status,
    Object? maskedRef = _Undefined,
  }) {
    return DocumentBadgeItem(
      documentName: documentName ?? this.documentName,
      sourceLabel: sourceLabel ?? this.sourceLabel,
      status: status ?? this.status,
      maskedRef: maskedRef is String? ? maskedRef : this.maskedRef,
    );
  }
}
