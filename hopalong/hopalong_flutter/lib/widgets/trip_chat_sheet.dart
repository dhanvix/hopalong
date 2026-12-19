import 'dart:async';

// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:hopalong_client/hopalong_client.dart';

import '../client.dart';
import '../theme/milkar_theme.dart';
import 'milkar_card.dart';

/// Temporary live trip chat backed by Serverpod stream `watchTripChat`.
/// Locks cleanly and clears messages once dropped off ("strangers again").
class TripChatSheet extends StatefulWidget {
  const TripChatSheet({
    super.key,
    required this.trip,
    required this.currentUserId,
  });

  final TripSessionView trip;
  final int currentUserId;

  @override
  State<TripChatSheet> createState() => _TripChatSheetState();
}

class _TripChatSheetState extends State<TripChatSheet> {
  final _controller = TextEditingController();
  StreamSubscription<TripChatSnapshot>? _subscription;
  List<TripChatMessage> _messages = const [];
  late bool _chatActive;
  bool _isSending = false;
  String? _errorText;

  static const _quickReplies = [
    "I'm at the gate",
    '2 mins away',
    'Wearing blue jacket',
  ];

  @override
  void initState() {
    super.initState();
    _chatActive = widget.trip.chatActive;
    _subscription = client.trip
        .watchTripChat(widget.trip.tripId)
        .listen(
          (snap) {
            if (!mounted) return;
            setState(() {
              _chatActive = snap.chatActive;
              _messages = snap.messages;
            });
          },
          onError: (_) {
            // Keep current messages visible if stream temporarily drops.
          },
        );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty || !_chatActive || _isSending) return;

    setState(() {
      _isSending = true;
      _errorText = null;
    });
    try {
      await client.trip.sendTripChatMessage(
        widget.trip.tripId,
        widget.currentUserId,
        trimmed,
      );
      if (!mounted) return;
      _controller.clear();
      setState(() => _isSending = false);
    } on VerificationException catch (e) {
      if (!mounted) return;
      setState(() {
        _isSending = false;
        _errorText = e.message;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isSending = false;
        _errorText = 'Could not send message.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final counterpartName = widget.currentUserId == widget.trip.driverUserId
        ? widget.trip.riderName
        : widget.trip.driverName;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 4, 20, 20 + bottomInset),
        child: SizedBox(
          height: 440,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Trip Chat · $counterpartName',
                          style: textTheme.titleLarge,
                        ),
                        Text(
                          _chatActive
                              ? 'Temporary — cleared after drop-off.'
                              : 'Trip ended — chat cleared & closed.',
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  if (!_chatActive)
                    const Icon(
                      Icons.lock_outline_rounded,
                      color: MilkarColors.textSecondary,
                      size: 20,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              if (!_chatActive)
                Expanded(
                  child: Center(
                    child: MilkarCard(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const MilkarIconBadge(
                            icon: Icons.lock_outline_rounded,
                            size: 42,
                            iconSize: 20,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Trip ended — chat cleared & closed.',
                            style: textTheme.titleSmall,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Messages are deleted after drop-off so both riders return to privacy.',
                            style: textTheme.bodySmall,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else ...[
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: MilkarColors.background,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: MilkarColors.border),
                    ),
                    child: _messages.isEmpty
                        ? Center(
                            child: Text(
                              'Coordinate pickup without sharing phone numbers.',
                              style: textTheme.bodySmall,
                              textAlign: TextAlign.center,
                            ),
                          )
                        : ListView.separated(
                            itemCount: _messages.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 8),
                            itemBuilder: (_, index) {
                              final msg = _messages[index];
                              final isMine =
                                  msg.senderUserId == widget.currentUserId;
                              return Align(
                                alignment: isMine
                                    ? Alignment.centerRight
                                    : Alignment.centerLeft,
                                child: Container(
                                  constraints: const BoxConstraints(
                                    maxWidth: 260,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isMine
                                        ? MilkarColors.primary
                                        : MilkarColors.surface,
                                    borderRadius: BorderRadius.circular(12),
                                    border: isMine
                                        ? null
                                        : Border.all(
                                            color: MilkarColors.border,
                                          ),
                                  ),
                                  child: Text(
                                    msg.body,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: isMine
                                          ? Colors.white
                                          : MilkarColors.textPrimary,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ),
                if (widget.trip.tripStatus == 'awaiting_pickup') ...[
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: _quickReplies
                        .map(
                          (reply) => ActionChip(
                            label: Text(reply),
                            backgroundColor: MilkarColors.surface,
                            side: const BorderSide(color: MilkarColors.border),
                            labelStyle: textTheme.bodySmall?.copyWith(
                              color: MilkarColors.textPrimary,
                            ),
                            onPressed: _isSending ? null : () => _send(reply),
                          ),
                        )
                        .toList(),
                  ),
                ],
                if (_errorText != null) ...[
                  const SizedBox(height: 6),
                  MilkarPill(
                    label: _errorText!,
                    icon: Icons.info_outline_rounded,
                    backgroundColor: MilkarColors.warning.withValues(
                      alpha: 0.1,
                    ),
                    foregroundColor: MilkarColors.warning,
                  ),
                ],
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        onSubmitted: _send,
                        decoration: InputDecoration(
                          hintText: 'Message...',
                          filled: true,
                          fillColor: MilkarColors.background,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: MilkarColors.border,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: MilkarColors.border,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton.filled(
                      onPressed: _isSending
                          ? null
                          : () => _send(_controller.text),
                      style: IconButton.styleFrom(
                        backgroundColor: MilkarColors.primary,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.send_rounded, size: 18),
                    ),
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
