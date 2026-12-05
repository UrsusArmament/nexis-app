import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart' show mergeSort;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../nexis/media.dart';
import '../connector/meshcore_connector.dart';
import '../games/chess/ui/chess_games_sheet.dart';
import '../models/community.dart';
import '../storage/community_store.dart';
import '../utils/platform_info.dart';
import '../helpers/chat_jump.dart';
import '../helpers/chat_scroll_controller.dart';
import '../connector/meshcore_protocol.dart';
import '../helpers/cyr2lat.dart';
import '../helpers/gif_helper.dart';
import '../helpers/ipfs_link_attach_flow.dart';
import '../helpers/contact_share_message.dart';
import '../helpers/marker_message.dart';
import '../helpers/message_search.dart';
import '../widgets/chat_chrome.dart';
import '../widgets/chat_meta_below.dart';
import '../widgets/chat_search_results.dart';
import '../helpers/message_url_image_helper.dart';
import '../helpers/path_helper.dart';
import '../helpers/reaction_helper.dart';
import '../helpers/snack_bar_builder.dart';
import '../l10n/l10n.dart';
import '../models/channel.dart';
import '../models/channel_message.dart';
import '../models/contact.dart';
import '../models/bookmarked_message.dart';
import '../models/image_codec_support.dart' show aeicRatePointForUi;
import '../models/message_filter.dart';
import '../models/otp_theme.dart';
import '../services/chat_compression_strip.dart';
import '../services/app_settings_service.dart' show AppSettingsService;
import '../services/chat_text_scale_service.dart';
import '../services/contact_photos.dart';
import '../services/image_chunk_transport.dart';
import '../services/image_codec_service.dart';
import '../services/media_lockdown.dart';
import '../services/media_mesh.dart';
import '../services/message_filter/message_filter_service.dart';
import '../services/message_filter/message_filter_text.dart';
import '../services/alert_words_service.dart';
import '../services/notification_navigator.dart';
import '../services/otp_service.dart';
import '../services/received_image_store.dart';
import '../services/translation_service.dart';
import '../utils/image_save.dart';
import 'otp_pad_screen.dart';
import '../utils/lora_airtime.dart';
import '../utils/radio_guard.dart';
import '../widgets/mention_picker.dart';
import '../widgets/public_media_switch.dart';
import '../widgets/marker_label_dialog.dart';
import '../widgets/aeic_hd_resume_controls.dart';
import '../widgets/received_image_message.dart';
import '../widgets/channel_notification_mode_sheet.dart';
import '../widgets/chat_day_separator.dart';
import '../widgets/empty_state.dart';
import '../widgets/filter_rule_dialog.dart';
import '../widgets/filtered_message_ghost.dart';
import '../widgets/chat_composer.dart';
import '../widgets/alert_word_badge.dart';
import '../widgets/alert_words_editor.dart';
import '../widgets/chat_compression_selector.dart';
import '../widgets/chat_send_pipeline.dart';
import '../widgets/chat_zoom_wrapper.dart';
import '../widgets/message_bubble_frame.dart';
import '../widgets/reaction_chips.dart';
import '../widgets/repeater_path_list.dart';
import '../widgets/emoji_picker.dart';
import '../widgets/gif_message.dart';
import '../widgets/jump_to_bottom_button.dart';
import '../widgets/image_send_codec_binding.dart';
import '../widgets/image_send_preview_sheet.dart';
import '../widgets/message_status_icon.dart';
import '../widgets/media_mesh_nearby_icon.dart';
import '../nexis/appearance.dart';
import '../widgets/radio_stats_entry.dart';
import '../widgets/signal_grade_indicator.dart';
import '../widgets/sync_progress_overlay.dart';
import '../widgets/translated_message_content.dart';
import '../widgets/unread_divider.dart';
import '../theme/chat_look.dart';
import '../theme/mesh_theme.dart';
import '../theme/otp_bubble_colors.dart';
import '../widgets/future_timestamp_indicator.dart';
import '../widgets/mesh_ui.dart';
import '../widgets/edit_message_dialog.dart';
import '../widgets/share_contact_sheet.dart';
import '../widgets/shared_contact_card.dart';
import 'app_settings_screen.dart';
import 'channel_chat_transcript_grouping.dart';
import 'channels_screen.dart' show confirmDeleteChannel, showEditChannelSheet;
import 'channel_message_path_screen.dart';
import 'map_screen.dart';
import 'region_management_screen.dart';
import '../storage/region_store.dart';
import '../vox/aeic_hd_repair.dart';
import '../vox/aeic_hd_screens.dart';
import '../vox/aeic_hd_service.dart';
import '../vox/caption_field.dart';
import '../vox/image_send_sheet.dart';
import '../vox/video_send_sheet.dart';
import '../vox/video_source.dart';
import '../vox/voice_message_bubble.dart';
import '../vox/voice_record_sheet.dart';
import '../vox/voice_service.dart';
import '../vox/voice_wire.dart';
import '../vox/vox_sheet_header.dart';
import '../vox/vox_rx_path.dart' show VoxPathRadio, VoxRxPath;
import '../team/message_reach_screen.dart';
import '../vox/walkie_service.dart';
import '../vox/walkie_sheet.dart';
import '../vox/reply_media_preview.dart';
import '../utils/share_origin.dart';
import '../services/chat_background_service.dart';
import '../widgets/chat_background.dart';
import '../widgets/holiday_animations.dart';

class ChannelChatScreen extends StatefulWidget {
  final Channel channel;
  final int initialUnreadCount;

  /// Opens scrolled to this message, highlighted (a tapped notification).
  final String? initialMessageId;

  const ChannelChatScreen({
    super.key,
    required this.channel,
    this.initialUnreadCount = 0,
    this.initialMessageId,
  });

  @override
  State<ChannelChatScreen> createState() => _ChannelChatScreenState();
}

class _ChannelChatScreenState extends State<ChannelChatScreen>
    with WidgetsBindingObserver {
  final _holidayWatcher = HolidayTriggerWatcher();
  final _messageAreaKey = GlobalKey();
  final TextEditingController _textController = TextEditingController();
  final ChatScrollController _scrollController = ChatScrollController();
  final FocusNode _textFieldFocusNode = FocusNode();

  /// Everyone who has written in this channel's stored history, newest
  /// first, for the @ picker (channelSenderNames).
  List<String> _storedSenders = const [];
  bool _focusLostWhileAway = false;
  bool _focusLostToRoute = false;
  ChannelMessage? _replyingToMessage;
  bool _useReplyRegion = false;
  final CommunityStore _communityStore = CommunityStore();
  final CommunityPskIndex _communityIndex = CommunityPskIndex();
  final Map<String, GlobalKey> _messageKeys = {};
  bool _isLoadingOlder = false;

  /// Storage returned no more history; stop asking for older pages.
  bool _olderHistoryExhausted = false;

  /// Older pages loaded automatically because filtered messages left the
  /// list too short to scroll (and so to reach the load-older trigger).
  int _hiddenBackfillPages = 0;
  bool _hiddenBackfillScheduled = false;
  static const int _maxHiddenBackfillPages = 20;
  bool _communitiesLoaded = false;

  /// Per-screen image-id allocator. The id is 8 bits and the reassembly key also
  /// carries the sender prefix and channel, so a per-screen allocator is enough
  /// to keep two images in the same channel apart.
  final ImageIdAllocator _imageIds = ImageIdAllocator();

  /// Chunks acked so far / total, while an image send is in flight. Both 0 when
  /// nothing is being sent.
  int _imageSendSent = 0;
  int _imageSendTotal = 0;

  MeshCoreConnector? _connector;
  final ChatSendGuard _sendGuard = ChatSendGuard();
  bool _channelSkipNextBottomSnap = false;

  /// Newest entry and selection size seen by the last bottom-snap check, so
  /// a rebuild that only changed the selection is not mistaken for a new
  /// message.
  String? _snapNewestEntryId;
  int _snapSelectionCount = 0;

  String? _unreadDividerMessageId;
  _TranscriptLayout? _transcriptLayout;
  ReceivedImageStore? _watchedImageStore;
  int _imageStoreVersion = 0;
  ModalRoute<dynamic>? _route;

  // Participant sync strip (see _buildParticipantStrip): purely cosmetic
  // periodic rebuild so a participant who's gone quiet actually drops out
  // of the strip within a reasonable time of the 10-minute cutoff, rather
  // than only whenever some unrelated event happens to call
  // notifyListeners() next. No network activity, no pad bytes touched.
  Timer? _participantStripPruneTimer;

  /// The channel chat currently registered as the visible conversation. A
  /// screen only clears the registration it owns, so one disposed after the
  /// screen underneath re-registered cannot wipe that out.
  static _ChannelChatScreenState? _activeOwner;

  void _registerActive() {
    final connector = _connector;
    if (connector == null) return;
    _activeOwner = this;
    connector.setActiveChannel(widget.channel.index);
  }

  void _unregisterActive() {
    if (!identical(_activeOwner, this)) return;
    _activeOwner = null;
    _connector?.setActiveChannel(null);
  }

  /// Filtered messages the user tapped open on this screen. Session-only by
  /// design: leaving the chat hides them again.
  final Set<String> _revealedFilteredIds = <String>{};
  int _revealVersion = 0;

  /// Message ids picked for a bulk action. Non-empty means selection mode:
  /// taps toggle messages and the app bar shows the bulk actions.
  final Set<String> _selectedIds = <String>{};
  bool _showBookmarkedOnly = false;
  bool get _selecting => _selectedIds.isNotEmpty;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _textFieldFocusNode.addListener(_onTextFieldFocusChange);
    _scrollController.onScrollNearTop = _loadOlderMessages;
    _scrollController.showJumpToBottom.addListener(_clearDividerAtBottom);
    NotificationNavigator.channelJump.addListener(_onNotificationJump);
    _participantStripPruneTimer = Timer.periodic(const Duration(seconds: 30), (
      _,
    ) {
      if (mounted) setState(() {});
    });
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final connector = context.read<MeshCoreConnector>();
      final settings = context.read<AppSettingsService>().settings;
      final unread = widget.initialUnreadCount;
      final messages = connector.getChannelMessages(widget.channel);
      _loadCommunities();
      unawaited(
        connector.channelSenderNames(widget.channel).then((names) {
          if (mounted) setState(() => _storedSenders = names);
        }),
      );
      ChannelMessage? anchor;
      if (unread > 0) {
        anchor = _findOldestUnreadChannelAnchor(messages, unread);
      }
      setState(() {
        if (anchor != null) _unreadDividerMessageId = anchor.messageId;
      });
      _connector = connector;
      if (_route?.isCurrent ?? true) _registerActive();
      final notified = widget.initialMessageId;
      if (notified != null) {
        // Opened from a notification: go to the message it showed.
        _channelSkipNextBottomSnap = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) unawaited(_jumpToMessage(notified));
        });
      } else if (anchor != null && settings.jumpToOldestUnread) {
        _channelSkipNextBottomSnap = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          // Estimate from visible list entries: filtered messages collapse
          // into ghost rows (or vanish in hide mode), so raw message counts
          // would undershoot.
          var unreadEntries = unread;
          var totalEntries = messages.length;
          final layout = _transcriptLayout;
          if (layout != null && layout.length > 0) {
            final entryIndex = layout.ids.indexOf(
              layout.entryIdFor(anchor!.messageId),
            );
            if (entryIndex >= 0) {
              // Entries are newest first, so the anchor has entryIndex
              // newer entries below it.
              unreadEntries = entryIndex + 1;
              totalEntries = layout.length;
            }
          }
          _scrollController.jumpToEstimatedOffset(
            unreadCount: unreadEntries,
            totalMessages: totalEntries,
            onJumped: () {
              if (!mounted) return;
              _scrollToMessage(anchor!.messageId, quiet: true);
            },
          );
        });
      }
    });
  }

  /// Loads the community list; also re-run whenever a covering route pops
  /// (see [_onCoveringRouteStatus]).
  Future<void> _loadCommunities() async {
    final connector = context.read<MeshCoreConnector>();
    _communityStore.setPublicKeyHex = connector.storageKeyHex;
    final communities = await _communityStore.loadCommunities();
    if (mounted) {
      setState(() {
        _communityIndex.initialize(communities);
        _communitiesLoaded = true;
      });
    }
  }

  ChannelMessage? _findOldestUnreadChannelAnchor(
    List<ChannelMessage> messages,
    int unreadCount,
  ) {
    if (unreadCount <= 0 || messages.isEmpty) return null;
    var n = 0;
    ChannelMessage? oldest;
    for (final m in messages.reversed) {
      if (!_countsAsUnread(m)) continue;
      n++;
      oldest = m;
      if (n >= unreadCount) break;
    }
    return oldest;
  }

  void _clearDividerAtBottom() {
    if (!_scrollController.showJumpToBottom.value &&
        _unreadDividerMessageId != null) {
      setState(() => _unreadDividerMessageId = null);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    // The focus manager observes the lifecycle from app start, so its restore
    // is already queued and runs first. Clearing afterwards keeps a focus
    // that was not restored (the user clicked elsewhere) from swallowing the
    // next real tap on the composer.
    scheduleMicrotask(() => _focusLostWhileAway = false);
  }

  void _onTextFieldFocusChange() {
    if (!mounted) return;
    if (!_textFieldFocusNode.hasFocus) {
      final state = WidgetsBinding.instance.lifecycleState;
      _focusLostWhileAway = state != null && state != AppLifecycleState.resumed;
      _focusLostToRoute = !(ModalRoute.of(context)?.isCurrent ?? true);
      return;
    }
    final restored = _focusLostWhileAway || _focusLostToRoute;
    _focusLostWhileAway = false;
    _focusLostToRoute = false;
    if (!restored) _scrollController.handleKeyboardOpen();
    // About to send into this channel's pad — check it's still in sync now,
    // before any bytes get spent.
    _connector?.notifyComposeStartedForChannel(widget.channel.index);
  }

  Future<void> _loadOlderMessages() async {
    if (_isLoadingOlder || _olderHistoryExhausted) return;
    setState(() => _isLoadingOlder = true);

    final connector = context.read<MeshCoreConnector>();
    final older = await connector.loadOlderChannelMessages(
      widget.channel.index,
    );

    if (mounted) {
      setState(() {
        _isLoadingOlder = false;
        if (older.isEmpty) _olderHistoryExhausted = true;
      });
    }
  }

  /// When filtered messages are hidden or collapsed, the loaded window can
  /// leave nothing (or too little) on screen to scroll, so the scroll-near-top
  /// trigger for older history never fires. Keep loading older pages until
  /// the list can scroll, storage runs out, or the automatic page cap is hit.
  void _scheduleHiddenHistoryBackfill() {
    if (_hiddenBackfillScheduled ||
        _isLoadingOlder ||
        _olderHistoryExhausted ||
        _hiddenBackfillPages >= _maxHiddenBackfillPages) {
      return;
    }
    _hiddenBackfillScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _hiddenBackfillScheduled = false;
      if (!mounted || _isLoadingOlder || _olderHistoryExhausted) return;
      if (_scrollController.hasClients &&
          _scrollController.position.maxScrollExtent > 0) {
        return;
      }
      _hiddenBackfillPages++;
      unawaited(_loadOlderMessages());
    });
  }

  /// Loads an older page on request, restarting the automatic page cap.
  void _loadOlderHiddenHistory() {
    _hiddenBackfillPages = 0;
    unawaited(_loadOlderMessages());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (!identical(route, _route)) {
      _route?.secondaryAnimation?.removeStatusListener(_onCoveringRouteStatus);
      _route = route;
      route?.secondaryAnimation?.addStatusListener(_onCoveringRouteStatus);
    }
  }

  /// Reloads communities when a route pushed on top of this one is popped,
  /// so a community joined or created elsewhere gets its badge and type here.
  ///
  /// Also keeps the active conversation honest: a page pushed on top (e.g.
  /// another chat opened from a notification) hides this channel, so its
  /// messages must count as unread again until it is uncovered.
  void _onCoveringRouteStatus(AnimationStatus status) {
    if (!mounted) return;
    if (status == AnimationStatus.dismissed) {
      _registerActive();
      _loadCommunities();
    } else {
      // Not just `forward`: a page pushed without a transition jumps
      // straight to `completed`.
      _unregisterActive();
    }
  }

  @override
  void dispose() {
    _participantStripPruneTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _route?.secondaryAnimation?.removeStatusListener(_onCoveringRouteStatus);
    _watchedImageStore?.removeListener(_onImageStoreChanged);
    _unregisterActive();
    _scrollController.showJumpToBottom.removeListener(_clearDividerAtBottom);
    NotificationNavigator.channelJump.removeListener(_onNotificationJump);
    _textFieldFocusNode.removeListener(_onTextFieldFocusChange);
    _textFieldFocusNode.dispose();
    _textController.dispose();
    _searchController.dispose();
    _highlightTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _setReplyingTo(ChannelMessage message) {
    setState(() {
      _replyingToMessage = message;
      _useReplyRegion = message.region?.isNotEmpty ?? false;
    });
    // Replying means typing next: open the keyboard on the composer.
    _textFieldFocusNode.requestFocus();
  }

  void _cancelReply() {
    setState(() {
      _replyingToMessage = null;
      _useReplyRegion = false;
    });
  }

  /// ⋮ > Mute voice: this channel's talks don't play live and its voice
  /// messages don't play by themselves (WalkieService.setVoiceMuted).
  Future<void> _toggleVoiceMute() async {
    final walkie = context.read<WalkieService>();
    final l10n = context.l10n;
    final mute = !walkie.isVoiceMuted(widget.channel);
    await walkie.setVoiceMuted(widget.channel, mute);
    if (!mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(
        mute ? l10n.voiceMute_mutedNote : l10n.voiceMute_unmutedNote,
      ),
      duration: const Duration(seconds: 2),
    );
  }

  Future<void> _scrollToMessage(String messageId, {bool quiet = false}) async {
    // A message hidden by the filter is represented by its ghost row (or the
    // nearest visible row in hide mode).
    final key =
        _messageKeys[_transcriptLayout?.entryIdFor(messageId) ?? messageId];
    if (key == null) {
      // The auto unread-jump can resolve a frame after navigating away;
      // a deactivated context can't host a snackbar.
      if (quiet || !mounted || !context.mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.chat_originalMessageNotFound),
        duration: const Duration(seconds: 2),
      );
      return;
    }

    final targetContext = key.currentContext;
    if (targetContext == null) return;

    await Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      alignment: 0.3,
    );
  }

  /// The line under the channel's name: its type (not for a hashtag
  /// channel: the # already says it) and region.
  String _headerSubtitle(BuildContext context, MeshCoreConnector connector) {
    final privacy = switch (Channel.getChannelType(
      widget.channel,
      _communityIndex,
    )) {
      ChannelType.public => context.l10n.channels_public,
      ChannelType.hashtag => null,
      ChannelType.private => context.l10n.channels_private,
      ChannelType.communityPublic => context.l10n.community_publicChannel,
      ChannelType.communityHashtag => null,
    };
    final ownRegion = connector.getChannelRegion(widget.channel.index);
    final region = connector.getEffectiveChannelRegion(widget.channel.index);
    final defaultSuffix = ownRegion.isEmpty
        ? ' ${context.l10n.channels_regionDefaultSuffix}'
        : '';
    final radioDefault = connector.defaultFloodScopeName;
    final regionText = region.isNotEmpty
        ? '${context.l10n.channels_regionSetTo(region)}$defaultSuffix'
        : radioDefault != null &&
              connector.channelUsesRadioDefaultScope(widget.channel.index)
        ? '${context.l10n.channels_regionSetTo(radioDefault)} ${context.l10n.channels_regionRadioDefaultSuffix}'
        : null;
    return [?privacy, ?regionText].join(' • ');
  }

  /// The channel's icon, for the header's avatar in the styles that have one.
  IconData _channelIconData(Channel channel) =>
      switch (Channel.getChannelType(channel, _communityIndex)) {
        ChannelType.communityPublic => Icons.groups,
        ChannelType.communityHashtag || ChannelType.hashtag => Icons.tag,
        ChannelType.public => Icons.sensors,
        ChannelType.private => Icons.lock,
      };

  Widget _channelIcon(Channel channel) {
    // Determine icon based on channel type
    final ChannelType channelType = Channel.getChannelType(
      channel,
      _communityIndex,
    );
    final bool isCommunityChannel = Channel.isCommunityChannel(channelType);
    IconData icon;
    switch (channelType) {
      case ChannelType.communityPublic:
        icon = Icons.groups;
      case ChannelType.communityHashtag:
        icon = Icons.tag;
      case ChannelType.public:
        icon = Icons.public;
      case ChannelType.hashtag:
        icon = Icons.tag;
      case ChannelType.private:
        icon = Icons.lock;
    }
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: _communitiesLoaded
              ? Icon(icon, size: 20)
              : SizedBox.square(dimension: 20),
        ),
        if (isCommunityChannel)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: MeshPalette.magenta,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Theme.of(context).cardColor,
                  width: 2,
                ),
              ),
              child: const Icon(Icons.people, size: 8, color: MeshPalette.ink),
            ),
          ),
      ],
    );
  }

  // ── Participant sync strip ──────────────────────────────────────────
  // Per-person request: show who's in this channel and whether their pad
  // offset currently matches ours, right in the chat screen (not just the
  // OTP Pad settings screen's all-time sync-status list). A name here is
  // greyed out while its last-known status shows drift (still valid,
  // heard from recently, just not caught up right now) and disappears
  // entirely once nothing has been heard from them at all in the last 10
  // minutes — likely means they've stepped away or gone out of range,
  // not that they're still around but perpetually behind.
  //
  // Reuses the connector's existing per-channel-per-sender OtpSyncStatus
  // tracking (originally built for the OTP Pad screen's "Check sync"
  // card) rather than inventing separate state — this session also wired
  // ordinary offset-bearing chat messages (not just explicit sync-check
  // replies) into that same tracking, so the strip updates from normal
  // conversation, not only after a manual/periodic sync-check.
  static const Duration _participantStripMaxAge = Duration(minutes: 10);

  Widget _buildParticipantStrip(MeshCoreConnector connector) {
    if (!connector.isChannelOtpEnabled(widget.channel.index)) {
      return const SizedBox.shrink();
    }
    // Visibility toggle (see the app bar's "People" IconButton) — ports
    // OTP_3_RC1.lua's show_participant_strip. Defaults OFF per an explicit
    // follow-up request, matching Lua's own default there.
    if (!context
        .watch<AppSettingsService>()
        .settings
        .channelParticipantStripEnabled) {
      return const SizedBox.shrink();
    }
    final participants = connector.getActiveChannelParticipants(
      widget.channel.index,
      maxAge: _participantStripMaxAge,
    );
    if (participants.isEmpty) return const SizedBox.shrink();
    final scheme = Theme.of(context).colorScheme;
    final entries = participants.entries.toList()
      ..sort((a, b) => a.key.toLowerCase().compareTo(b.key.toLowerCase()));
    return SizedBox(
      height: 36,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        scrollDirection: Axis.horizontal,
        itemCount: entries.length,
        separatorBuilder: (_, _) => const SizedBox(width: 6),
        itemBuilder: (context, i) {
          final name = entries[i].key;
          final synced = entries[i].value.inSync == true;
          final color = synced ? MeshPalette.blue : scheme.onSurfaceVariant;
          return Chip(
            visualDensity: VisualDensity.compact,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            padding: const EdgeInsets.symmetric(horizontal: 4),
            avatar: Icon(
              synced ? Icons.check_circle : Icons.circle_outlined,
              size: 14,
              color: color,
            ),
            label: Text(
              name,
              style: TextStyle(
                fontSize: 11,
                color: synced ? null : scheme.onSurfaceVariant,
              ),
            ),
            backgroundColor: synced
                ? MeshPalette.blue.withValues(alpha: 0.12)
                : scheme.surfaceContainerHighest,
            side: BorderSide(color: color.withValues(alpha: 0.4)),
          );
        },
      ),
    );
  }

  bool _searching = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  bool get _showSearchResults => _searching && _searchQuery.trim().isNotEmpty;

  void _openSearch() => setState(() => _searching = true);

  void _closeSearch() {
    _searchController.clear();
    setState(() {
      _searching = false;
      _searchQuery = '';
    });
  }

  Widget _buildSearchField() {
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.escape): _closeSearch,
      },
      child: TextField(
        controller: _searchController,
        autofocus: true,
        textInputAction: TextInputAction.search,
        style: const TextStyle(fontSize: 16),
        decoration: InputDecoration(
          hintText: context.l10n.chatSearch_hint,
          border: InputBorder.none,
        ),
        onChanged: (value) => setState(() => _searchQuery = value),
      ),
    );
  }

  Widget _buildSearchResults(
    Future<List<ChatSearchEntry>> Function() loadEntries,
  ) {
    return ChatSearchResults(
      query: _searchQuery.trim(),
      loadEntries: loadEntries,
      textScale: context.watch<ChatTextScaleService>().scale,
      onSelect: (entry) => unawaited(_jumpToSearchResult(entry.id)),
    );
  }

  /// Message briefly highlighted after jumping to it from search.
  String? _highlightedMessageId;
  Timer? _highlightTimer;

  /// Closes search and scrolls the transcript to [messageId].
  Future<void> _jumpToSearchResult(String messageId) async {
    FocusScope.of(context).unfocus();
    _closeSearch();
    await _jumpToMessage(messageId);
  }

  /// A notification for this channel was tapped while it is open.
  void _onNotificationJump() {
    final jump = NotificationNavigator.channelJump.value;
    if (jump == null || jump.index != widget.channel.index) return;
    NotificationNavigator.channelJump.value = null;
    if (_searching) _closeSearch();
    unawaited(_jumpToMessage(jump.messageId));
  }

  /// Scrolls the transcript to [messageId] and highlights it briefly,
  /// loading older pages first when it is further back than what is loaded.
  Future<void> _jumpToMessage(String messageId) async {
    final connector = context.read<MeshCoreConnector>();
    bool loaded() => connector
        .getChannelMessages(widget.channel)
        .any((m) => m.messageId == messageId);
    for (var page = 0; page < 500 && !loaded(); page++) {
      if (!mounted || _olderHistoryExhausted) break;
      if (_isLoadingOlder) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        continue;
      }
      await _loadOlderMessages();
    }
    // Let the transcript (rebuilt after closing search) lay out.
    await WidgetsBinding.instance.endOfFrame;
    if (!mounted) return;
    final layout = _transcriptLayout;
    final index = layout == null || !loaded()
        ? -1
        : layout.ids.indexOf(layout.entryIdFor(messageId));
    final found =
        index >= 0 &&
        await scrollListToIndex(
          controller: _scrollController,
          targetIndex: index,
          itemCount: layout!.length,
          isMounted: () => mounted,
        );
    if (!mounted) return;
    if (!found) {
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.chatSearch_jumpFailed),
      );
      return;
    }
    _highlightTimer?.cancel();
    setState(() => _highlightedMessageId = layout.entryIdFor(messageId));
    _highlightTimer = Timer(const Duration(seconds: 2), () {
      if (mounted) setState(() => _highlightedMessageId = null);
    });
  }

  Widget _menuRow(IconData icon, String label, {Color? color}) =>
      MeshMenuItemRow(icon: icon, label: label, color: color);

  // Region lives here (and on a tap of the title) so the channel name keeps
  // its room in the app bar; so does the notification mode.
  Widget _buildOverflowMenu(BuildContext context) {
    final muteKey = widget.channel.muteKey;
    final error = Theme.of(context).colorScheme.error;
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      onSelected: (value) {
        final connector = context.read<MeshCoreConnector>();
        switch (value) {
          case 'search':
            _openSearch();
          case 'otpPad':
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => OtpPadScreen.forChannel(widget.channel),
              ),
            );
          case 'otpResync':
            // Ports OTP_3_RC1.lua's "ReSync": see resyncChannel's doc comment.
            final ok = connector.resyncChannel(widget.channel.index);
            showDismissibleSnackBar(
              context,
              content: Text(
                ok
                    ? 'Pad reloaded — sync check sent'
                    : 'No OTP pad for this channel',
              ),
            );
          case 'otpStrip':
            final settings = context.read<AppSettingsService>();
            settings.setChannelParticipantStripEnabled(
              !settings.settings.channelParticipantStripEnabled,
            );
          case 'messageFilter':
            _toggleChannelFiltering();
          case 'notifications':
            showChannelNotificationModeSheet(context, muteKey);
          case 'alertWords':
            showChannelAlertWordsSheet(context, widget.channel);
          case 'region':
            openRegionSelectDialog(widget.channel);
          case 'editChannel':
            showEditChannelSheet(
              context,
              connector,
              widget.channel,
              onSaved: _onChannelEdited,
            );
          case 'showBookmarks':
            setState(() {
              _showBookmarkedOnly = !_showBookmarkedOnly;
              _selectedIds.clear();
            });
          case 'background':
            showChatBackgroundSheet(
              context,
              ChatBackgroundService.channelKey(widget.channel),
            );
          case 'voiceMute':
            _toggleVoiceMute();
          case 'clearChat':
            _confirmClearChat();
          case 'deleteChannel':
            confirmDeleteChannel(
              context,
              connector,
              widget.channel,
              onDeleted: () {
                if (mounted) Navigator.of(context).pop();
              },
            );
        }
      },
      itemBuilder: (context) {
        final notificationMode = context
            .read<AppSettingsService>()
            .getChannelNotificationMode(muteKey);
        final readOnly = isRadioReadOnly(context.read<MeshCoreConnector>());
        final otpEnabled = context
            .read<MeshCoreConnector>()
            .isChannelOtpEnabled(widget.channel.index);
        final stripShown = context
            .read<AppSettingsService>()
            .settings
            .channelParticipantStripEnabled;
        return [
          if (!_searchInBar(context))
            PopupMenuItem(
              value: 'search',
              child: _menuRow(Icons.search, context.l10n.chatSearch_tooltip),
            ),
          if (!_padInBar(context))
            PopupMenuItem(
              value: 'otpPad',
              child: _menuRow(
                otpEnabled ? Icons.lock : Icons.lock_open,
                otpEnabled ? 'OTP Pad (encrypting)' : 'OTP Pad',
              ),
            ),
          if (otpEnabled) ...[
            PopupMenuItem(
              value: 'otpResync',
              child: _menuRow(Icons.sync, 'ReSync pad'),
            ),
            PopupMenuItem(
              value: 'otpStrip',
              child: _menuRow(
                stripShown ? Icons.people : Icons.people_outline,
                stripShown
                    ? 'Hide participant sync strip'
                    : 'Show participant sync strip',
              ),
            ),
          ],
          if (_messageFilter case final filter? when filter.settings.enabled)
            PopupMenuItem(
              value: 'messageFilter',
              child: _menuRow(
                filter.isChannelFiltered(_messageFilterChannelId)
                    ? Icons.check_box
                    : Icons.check_box_outline_blank,
                context.l10n.messageFilter_channelToggle,
              ),
            ),
          PopupMenuItem(
            value: 'notifications',
            child: _menuRow(
              channelNotificationModeIcon(notificationMode),
              context.l10n.channels_notificationModeTooltip(
                channelNotificationModeLabel(context, notificationMode),
              ),
            ),
          ),
          PopupMenuItem(
            value: 'alertWords',
            child: _menuRow(
              Icons.notifications_active_outlined,
              _alertWordsMenuLabel(context),
            ),
          ),
          PopupMenuItem(
            value: 'region',
            child: _menuRow(
              Icons.landscape,
              context.l10n.channels_regionSelect_Title,
            ),
          ),
          PopupMenuItem(
            value: 'editChannel',
            enabled: !readOnly,
            child: _menuRow(Icons.settings, context.l10n.channels_editChannel),
          ),
          PopupMenuItem(
            value: 'showBookmarks',
            child: _menuRow(
              _showBookmarkedOnly ? Icons.bookmark : Icons.bookmark_border,
              context.l10n.chat_showBookmarks,
              color: _showBookmarkedOnly ? const Color(0xFFFFE54A) : null,
            ),
          ),
          PopupMenuItem(
            value: 'background',
            child: _menuRow(Icons.wallpaper, context.l10n.chatBackground_title),
          ),
          PopupMenuItem(
            value: 'voiceMute',
            child: Builder(
              builder: (context) {
                final muted = context.read<WalkieService>().isVoiceMuted(
                  widget.channel,
                );
                return _menuRow(
                  muted ? Icons.volume_up : Icons.volume_off,
                  muted
                      ? context.l10n.voiceMute_menuUnmute
                      : context.l10n.voiceMute_menuMute,
                );
              },
            ),
          ),
          PopupMenuItem(
            value: 'clearChat',
            enabled: !readOnly,
            child: _menuRow(
              Icons.delete,
              context.l10n.contact_clearChat,
              color: readOnly ? null : error,
            ),
          ),
          PopupMenuItem(
            value: 'deleteChannel',
            enabled: !readOnly,
            child: _menuRow(
              Icons.delete_forever,
              context.l10n.channels_deleteChannel,
              color: readOnly ? null : error,
            ),
          ),
        ];
      },
    );
  }

  /// A rename or new PSK changes what this screen is keyed on (mute key,
  /// type, stored history), so reopen it on the saved channel.
  void _onChannelEdited(Channel saved) {
    if (!mounted) return;
    final old = widget.channel;
    if (saved.name == old.name && saved.pskHex == old.pskHex) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: Duration.zero,
        reverseTransitionDuration: Duration.zero,
        pageBuilder: (_, _, _) => ChannelChatScreen(channel: saved),
      ),
    );
  }

  Future<List<ChatSearchEntry>> _loadSearchEntries() async {
    final connector = context.read<MeshCoreConnector>();
    final messages = await connector.allChannelMessagesForSearch(
      widget.channel.index,
    );
    return [
      // Messages the filter caught stay out of search, as in the chat.
      for (final m in messages)
        if (!m.isFiltered)
          ChatSearchEntry(
            id: m.messageId,
            sender: m.senderName,
            text: m.fullText,
            translatedText: m.translatedText,
            time: m.receivedAt,
            matchSender: true,
          ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_searching && !_selecting,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_selecting) {
          _clearSelection();
        } else if (_searching) {
          _closeSearch();
        }
      },
      child: _buildScaffold(context),
    );
  }

  /// What gets a button in the bar rather than a ⋮ menu item, by the
  /// screen's width: the bar holds the back arrow, the title, the signal,
  /// MediaMesh and radio-stats indicators and the menu first. OTP ReSync and
  /// the participant strip are always menu items.
  static bool _searchInBar(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 480;
  static bool _padInBar(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 420;

  Widget _buildScaffold(BuildContext context) {
    final header = ChatHeaderLook.of(context);
    return Scaffold(
      // The chat style's own app background, when that's switched on
      // (Settings > Appearance > Chat style); else the theme's.
      backgroundColor: MeshChatLook.of(
        context,
      ).background(dark: Theme.of(context).brightness == Brightness.dark),
      appBar: _selecting
          ? _buildSelectionAppBar(context)
          : AppBar(
              // The chat style's app header (chat_chrome.dart); the app's
              // own when the style has none.
              backgroundColor: header.background,
              foregroundColor: header.foreground,
              surfaceTintColor: header.isPlain ? null : Colors.transparent,
              toolbarHeight: header.toolbarHeight,
              leading: _searching
                  ? IconButton(
                      tooltip: context.l10n.chatSearch_close,
                      icon: const Icon(Icons.arrow_back),
                      onPressed: _closeSearch,
                    )
                  : null,
              title: _searching
                  ? _buildSearchField()
                  : !header.isPlain
                  ? GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => openRegionSelectDialog(widget.channel),
                      child: Consumer<MeshCoreConnector>(
                        builder: (context, connector, _) {
                          final sub = _headerSubtitle(context, connector);
                          return ChatHeaderTitle(
                            look: header,
                            title: widget.channel.name.isEmpty
                                ? context.l10n.channels_channelIndex(
                                    widget.channel.index,
                                  )
                                : widget.channel.name,
                            avatar: (size) => ChatChannelAvatar(
                              icon: _channelIconData(widget.channel),
                              size: size,
                            ),
                            subtitle: sub.isEmpty
                                ? null
                                : Text(
                                    sub,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                            fallbackSubtitle: header.channelSubtitle
                                ? context.l10n.chat_channelMessages
                                : null,
                          );
                        },
                      ),
                    )
                  : GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => openRegionSelectDialog(widget.channel),
                      child: Row(
                        children: [
                          // A hashtag name already starts with '#'; a # icon
                          // before it would read "# #name".
                          if (!widget.channel.name.startsWith('#')) ...[
                            _channelIcon(widget.channel),
                            const SizedBox(width: 8),
                          ],
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.channel.name.isEmpty
                                      ? context.l10n.channels_channelIndex(
                                          widget.channel.index,
                                        )
                                      : widget.channel.name,
                                  style: const TextStyle(fontSize: 16),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Consumer<MeshCoreConnector>(
                                  builder: (context, connector, _) {
                                    final subtitle = _headerSubtitle(
                                      context,
                                      connector,
                                    );
                                    if (subtitle.isEmpty) {
                                      return const SizedBox.shrink();
                                    }
                                    return Text(
                                      subtitle,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 12),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
              centerTitle: header.centered,
              bottom: const SyncProgressAppBarBottom(),
              actionsPadding: const EdgeInsetsDirectional.only(end: 4),
              // While searching the field gets the whole bar; the leading
              // arrow closes the search.
              actions: _searching
                  ? null
                  : [
                      const SignalGradeIndicator(compact: true),
                      const MediaMeshNearbyIcon(),
                      if (nexisDiagnosticsInHeader) const RadioStatsIconButton(),
                      // On a narrow phone search moves into the ⋮ menu, so
                      // the fork's extra buttons still fit the bar.
                      if (_searchInBar(context))
                        IconButton(
                          tooltip: context.l10n.chatSearch_tooltip,
                          icon: const Icon(Icons.search),
                          onPressed: _openSearch,
                        ),
                      ..._otpActions(),
                      _buildOverflowMenu(context),
                    ],
            ),
      body: _showSearchResults
          ? _buildSearchResults(_loadSearchEntries)
          : SafeArea(
              top: false,
              // The composer panel pads the bottom inset itself, so the
              // background runs behind it to the screen edge.
              bottom: false,
              child: Column(
                children: [
                  Consumer<MeshCoreConnector>(
                    builder: (context, connector, _) =>
                        _buildParticipantStrip(connector),
                  ),
                  _buildCompressionSelector(),
                  Expanded(
                    child: ChatBackdrop(
                      contentKey: _messageAreaKey,
                      chatKey: ChatBackgroundService.channelKey(widget.channel),
                      child: Consumer<MeshCoreConnector>(
                        builder: (context, connector, child) {
                          final messages = connector.getChannelMessages(
                            widget.channel,
                          );
                          // A filtered message must not trigger holiday effects.
                          final newest = connector.latestVisibleChannelMessage(
                            widget.channel,
                          );
                          _holidayWatcher.onNewest(
                            context,
                            id: newest?.messageId,
                            texts: [
                              newest?.displayText,
                              newest?.translatedText,
                            ],
                            receivedAt: newest?.receivedAt,
                            originOf: () => newestMessageOrigin(
                              _messageAreaKey,
                              isOutgoing: newest?.isOutgoing ?? false,
                            ),
                          );
                          final layout = _transcriptLayoutFor(
                            context,
                            messages,
                            showBookmarkedOnly: _showBookmarkedOnly,
                          );
                          // Fewer entries than messages means the message filter
                          // hid or collapsed some; bookmark filtering is deliberate.
                          final hidesMessages =
                              !_showBookmarkedOnly &&
                              layout.length < messages.length;
                          if (hidesMessages) _scheduleHiddenHistoryBackfill();

                          if (layout.length == 0) {
                            if (_showBookmarkedOnly) {
                              return EmptyState(
                                icon: Icons.bookmark_border,
                                title: context.l10n.bookmarks_empty,
                              );
                            }
                            final canLoadOlder =
                                hidesMessages && !_olderHistoryExhausted;
                            return EmptyState(
                              icon: widget.channel.isPublicChannel
                                  ? Icons.public
                                  : Icons.tag,
                              title: context.l10n.chat_noMessages,
                              subtitle: context.l10n.chat_sendMessageTo(
                                widget.channel.name.isEmpty
                                    ? context.l10n.channels_channelIndex(
                                        widget.channel.index,
                                      )
                                    : widget.channel.name,
                              ),
                              // Past the automatic page cap, filtered messages may
                              // still hide older conversation: let the user ask.
                              action: canLoadOlder
                                  ? FilledButton.tonal(
                                      onPressed: _isLoadingOlder
                                          ? null
                                          : _loadOlderHiddenHistory,
                                      child: Text(
                                        context.l10n.chat_loadOlderMessages,
                                      ),
                                    )
                                  : null,
                            );
                          }

                          final urlImagesEnabled = connector
                              .isChannelUrlImagesEnabled(widget.channel.index);
                          final rowCount = layout.length;
                          final itemCount =
                              rowCount + (_isLoadingOlder ? 1 : 0);

                          // Auto-scroll to bottom if user is already at bottom
                          final newestEntryId = layout.ids.first;
                          final selectionCount = _selectedIds.length;
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            if (!mounted) return;
                            final newEntry =
                                newestEntryId != _snapNewestEntryId;
                            final selectionChanged =
                                selectionCount != _snapSelectionCount;
                            _snapNewestEntryId = newestEntryId;
                            _snapSelectionCount = selectionCount;
                            if (_channelSkipNextBottomSnap) {
                              _channelSkipNextBottomSnap = false;
                              return;
                            }
                            // Picking or clearing messages is not a new
                            // message: keep the reading position.
                            if (!newEntry && (_selecting || selectionChanged)) {
                              return;
                            }
                            _scrollController.scrollToBottomIfAtBottom();
                          });

                          return Stack(
                            children: [
                              ChatZoomWrapper(
                                child: ListView.builder(
                                  reverse: true, // List grows from bottom up
                                  controller: _scrollController,
                                  padding: const EdgeInsets.all(8),
                                  itemCount: itemCount,
                                  itemBuilder: (context, index) {
                                    // Loading indicator now appears at end (bottom) of reversed list
                                    if (_isLoadingOlder &&
                                        index == itemCount - 1) {
                                      return const Padding(
                                        padding: EdgeInsets.symmetric(
                                          vertical: 16,
                                        ),
                                        child: Center(
                                          child: SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    final row = layout.rowAt(index, messages);
                                    final GlobalKey messageKey;
                                    if (layout.keyedIndices.contains(index)) {
                                      messageKey = _messageKeys.putIfAbsent(
                                        row.id,
                                        GlobalKey.new,
                                      );
                                    } else {
                                      messageKey = GlobalKey();
                                    }
                                    final dividerId = _unreadDividerMessageId;
                                    final isUnreadAnchor =
                                        dividerId != null &&
                                        row.id == layout.entryIdFor(dividerId);
                                    return Container(
                                      key: messageKey,
                                      child: Builder(
                                        builder: (context) {
                                          final textScale = context
                                              .select<
                                                ChatTextScaleService,
                                                double
                                              >((service) => service.scale);
                                          final message = row.message;
                                          final ghost = row.ghost;
                                          Widget bubble;
                                          if (ghost != null) {
                                            bubble = _buildFilteredGhost(
                                              ghost,
                                              textScale,
                                              expanded: row.ghostExpanded,
                                              urlImagesEnabled:
                                                  urlImagesEnabled,
                                            );
                                          } else if (message != null) {
                                            bubble = _buildMessageBubble(
                                              message,
                                              textScale,
                                              urlImagesEnabled,
                                              showFilterBanner:
                                                  layout.filterActive &&
                                                  message.isFiltered,
                                              run: _runAt(
                                                layout,
                                                messages,
                                                index,
                                                rowCount,
                                              ),
                                            );
                                          } else {
                                            bubble = _buildImageBubble(
                                              row.image!,
                                              textScale,
                                            );
                                          }
                                          final startsDay =
                                              index == rowCount - 1 ||
                                              !isSameChatDay(
                                                layout
                                                    .rowAt(index + 1, messages)
                                                    .receivedAt,
                                                row.receivedAt,
                                              );
                                          if (row.id == _highlightedMessageId) {
                                            bubble = AnimatedContainer(
                                              duration: const Duration(
                                                milliseconds: 300,
                                              ),
                                              decoration: BoxDecoration(
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .primary
                                                    .withValues(alpha: 0.18),
                                                borderRadius:
                                                    BorderRadius.circular(
                                                      MeshRadii.md,
                                                    ),
                                              ),
                                              child: bubble,
                                            );
                                          }
                                          // iMessage and Google Messages: a time
                                          // header after an hour's pause too.
                                          final pause =
                                              !startsDay &&
                                              MeshChatLook.of(
                                                context,
                                              ).pauseBetween(
                                                layout
                                                    .rowAt(index + 1, messages)
                                                    .receivedAt,
                                                row.receivedAt,
                                              );
                                          if (isUnreadAnchor ||
                                              startsDay ||
                                              pause) {
                                            return Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                if (startsDay || pause)
                                                  ChatDaySeparator(
                                                    day: row.receivedAt,
                                                  ),
                                                if (isUnreadAnchor)
                                                  const UnreadDivider(),
                                                bubble,
                                              ],
                                            );
                                          }
                                          return bubble;
                                        },
                                      ),
                                    );
                                  },
                                ),
                              ),
                              JumpToBottomButton(
                                scrollController: _scrollController,
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                  _buildPadStatusBar(),
                  _buildInputBar(),
                ],
              ),
            ),
    );
  }

  /// The OTP pad button, when the bar has room for it (else a ⋮ item).
  List<Widget> _otpActions() => [
    if (_padInBar(context))
      Consumer<MeshCoreConnector>(
        builder: (context, connector, _) {
          final otpEnabled = connector.isChannelOtpEnabled(
            widget.channel.index,
          );
          return IconButton(
            tooltip: otpEnabled ? 'OTP Pad (encrypting)' : 'OTP Pad',
            icon: Icon(
              otpEnabled ? Icons.lock : Icons.lock_open,
              color: otpEnabled ? MeshPalette.blue : null,
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => OtpPadScreen.forChannel(widget.channel),
              ),
            ),
          );
        },
      ),
  ];

  /// Whether [m] counts toward the unread badge and divider. Filtered
  /// messages don't while the filter hides them here (the connector never
  /// counts them on arrival); with filtering off for this channel they show
  /// as ordinary messages and count like ordinary messages.
  bool _countsAsUnread(ChannelMessage m) {
    if (m.isOutgoing) return false;
    if (!m.isFiltered) return true;
    return !(_messageFilter?.isChannelFiltered(_messageFilterChannelId) ??
        false);
  }

  // Matches the Wadamesh/Lua app's live "N bytes available" line just above
  // the compose box (see refresh_chat_bytes() in OTP_3_RC1.lua) — this app
  // otherwise only surfaces the pad budget on a separate screen (the lock
  // icon → OtpPadScreen), one tap away and not visible while actually
  // composing. Only shown for an OTP-enabled channel; hidden entirely
  // otherwise, unlike Lua where the whole app is OTP-only. For a channel's
  // shared-sequential pad there's one counter for everyone, same as the
  // "Group usage" meter on OtpPadScreen — myBytesRemaining is that counter.
  static const int _padLowBytesThreshold = 100;

  Widget _buildPadStatusBar() {
    final connector = context.watch<MeshCoreConnector>();
    if (!connector.isChannelOtpEnabled(widget.channel.index)) {
      return const SizedBox.shrink();
    }
    final pad = connector.getChannelOtpPad(widget.channel.index);
    if (pad == null) return const SizedBox.shrink();
    final remaining = pad.myBytesRemaining;
    final scheme = Theme.of(context).colorScheme;
    // Text matches Lua's refresh_chat_bytes() byte-for-byte ("%d bytes
    // available" + " - pad exhausted"/" - running low") so a screenshot from
    // either app reads identically — see the matching note in
    // chat_screen.dart's _buildPadStatusBar.
    final String label;
    final Color color;
    if (remaining <= 0) {
      label = '$remaining bytes available - pad exhausted';
      color = scheme.error;
    } else if (remaining < _padLowBytesThreshold) {
      label = '$remaining bytes available - running low';
      color = scheme.tertiary;
    } else {
      label = '$remaining bytes available';
      color = scheme.onSurfaceVariant;
    }
    return Container(
      color: scheme.surface,
      padding: const EdgeInsets.fromLTRB(14, 3, 14, 3),
      alignment: Alignment.centerLeft,
      child: Text(label, style: TextStyle(fontSize: 11, color: color)),
    );
  }

  // Mirrors OTP_3_RC1.lua's compose_counter_text() format, same as
  // ChatScreen's _otpComposeCounterText — see the note there. No chunking
  // ever applies to a channel send (OTP chunking is DM-only), so [max] here
  // is already the single-packet cap and there's no "(N chunks)" suffix.
  String _otpComposeCounterText(
    MeshCoreConnector connector,
    int used,
    int max,
  ) {
    final pad = connector.getChannelOtpPad(widget.channel.index);
    final avail = pad?.myBytesRemaining ?? 0;
    final headroom = (max - used).clamp(0, max);
    return '$headroom | $used/$avail';
  }

  Color _otpComposeCounterColor(MeshCoreConnector connector, int used) {
    final pad = connector.getChannelOtpPad(widget.channel.index);
    final avail = pad?.myBytesRemaining ?? 0;
    return used > avail
        ? Theme.of(context).colorScheme.error
        : Theme.of(context).colorScheme.onSurfaceVariant;
  }

  void _markAsUnread(ChannelMessage message) {
    final connector = context.read<MeshCoreConnector>();
    final messages = connector.getChannelMessages(widget.channel);
    var count = 0;
    var found = false;
    for (final m in messages) {
      if (m.messageId == message.messageId) found = true;
      if (found && _countsAsUnread(m)) count++;
    }
    connector.setChannelUnreadCount(widget.channel.index, count);
  }

  /// The default under a voice clip's or photo's hop count: "MediaMesh", once
  /// the radio has said one of its packets came over radio2 (the hop chip
  /// above then counts that path's hops, [_mediaPathView]). Nothing otherwise. The repeaters
  /// themselves and the other radios' paths are behind the "Repeaters under
  /// hop count" setting ([_buildRepeaterPath]).
  Widget _buildMediaMeshHops({
    required VoxVoiceEnvelope voxEnvelope,
    required Color color,
    required double textScale,
    required bool padSides,
  }) {
    final voice = context.read<VoxVoiceService>();
    return ListenableBuilder(
      listenable: voice,
      builder: (context, _) {
        final path = voice
            .stateFor(voxEnvelope)
            .viaPaths
            ?.byRadio[VoxPathRadio.mediaMesh];
        if (path == null) return const SizedBox.shrink();
        final l10n = context.l10n;
        // The hop chip above has the count: it's the media packets' now.
        return Padding(
          padding: padSides
              ? const EdgeInsets.symmetric(horizontal: 8)
              : EdgeInsets.zero,
          child: RepeaterPathList(
            hops: const [],
            label: l10n.chat_repeaterPathMediaMesh,
            color: color,
            textScale: textScale,
          ),
        );
      },
    );
  }

  /// The repeaters under the hop count (the "Repeaters under hop count"
  /// setting), in relay order from the sender to this radio. For a voice
  /// clip or photo, the path its media packets took on each radio, labelled
  /// with the radio, once one has arrived; otherwise the message's own path.
  Widget _buildRepeaterPath({
    required ChannelMessage message,
    required VoxVoiceEnvelope? voxEnvelope,
    required Uint8List path,
    required int hashWidth,
    required Color color,
    required double textScale,
    required bool padSides,
  }) {
    final textHops = splitPathHashes(path, hashWidth);
    Widget list(List<List<int>> hops, String? label) => Padding(
      padding: padSides
          ? const EdgeInsets.symmetric(horizontal: 8)
          : EdgeInsets.zero,
      child: RepeaterPathList(
        hops: hops,
        label: label,
        color: color,
        textScale: textScale,
      ),
    );
    Widget textPath() =>
        textHops.isEmpty ? const SizedBox.shrink() : list(textHops, null);
    if (voxEnvelope == null || message.isOutgoing) return textPath();
    final voice = context.read<VoxVoiceService>();
    return ListenableBuilder(
      listenable: voice,
      builder: (context, _) {
        final paths = voice.stateFor(voxEnvelope).viaPaths;
        if (paths == null || paths.isEmpty) return textPath();
        final l10n = context.l10n;
        // One list per radio the media came over: MediaMesh, then the main
        // mesh, then a radio that didn't say which.
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final e in paths.ordered)
              list(
                e.value.hops,
                [
                  l10n.chat_repeaterPathMedia,
                  switch (e.key) {
                    VoxPathRadio.mediaMesh => l10n.chat_repeaterPathMediaMesh,
                    VoxPathRadio.mainMesh => l10n.chat_repeaterPathMainMesh,
                    VoxPathRadio.unknown => l10n.chat_repeaterPathRadioUnknown,
                  },
                  e.value.hopCount == 0
                      ? l10n.chat_direct
                      : l10n.chat_hopsCount(e.value.hopCount),
                ].join(' · '),
              ),
          ],
        );
      },
    );
  }

  /// The message row at [index]'s place in a run of one sender's messages
  /// (Signal and Discord draw a run as one block). A run stops at another
  /// sender, a gap in time, a new day or the unread line.
  ChatRun _runAt(
    _TranscriptLayout layout,
    List<ChannelMessage> messages,
    int index,
    int rowCount,
  ) {
    final look = MeshChatLook.of(context);
    if (!look.groupsRuns) return ChatRun.solo;
    final row = layout.rowAt(index, messages);
    final message = row.message;
    if (message == null) return ChatRun.solo;
    final dividerId = _unreadDividerMessageId;
    final divider = dividerId == null ? null : layout.entryIdFor(dividerId);
    bool joins(_ChannelChatRow olderRow, _ChannelChatRow newerRow) {
      final older = olderRow.message;
      final newer = newerRow.message;
      if (older == null || newer == null) return false;
      if (newerRow.id == divider) return false;
      return older.isOutgoing == newer.isOutgoing &&
          older.senderName == newer.senderName &&
          look.continuesRun(olderRow.receivedAt, newerRow.receivedAt);
    }

    // The list is reversed: index + 1 is the older row, index - 1 the newer.
    return ChatRun(
      joinsAbove:
          index + 1 < rowCount && joins(layout.rowAt(index + 1, messages), row),
      joinsBelow: index > 0 && joins(row, layout.rowAt(index - 1, messages)),
    );
  }

  Widget _buildMessageBubble(
    ChannelMessage message,
    double textScale,
    bool urlImagesEnabled, {
    bool showFilterBanner = false,
    ChatRun run = ChatRun.solo,
  }) {
    final settingsService = context.watch<AppSettingsService>();
    final publicIpfsGateway = settingsService.settings.publicIpfsGateway;
    final enableTracing = settingsService.settings.enableMessageTracing;
    final regionOnHopsLine = settingsService.settings.regionOnHopsLine;
    final showRepeaterPath = settingsService.settings.showRepeaterPath;
    final showCompressionIndicator =
        settingsService.settings.showCompressionIndicator;
    final isOutgoing = message.isOutgoing;
    // In an OTP-active channel, bubble SIDE is mirrored (own messages on the
    // left, others' on the right) so an OTP conversation reads visually
    // distinct from a normal one; everything about a message's real
    // identity (color, sender-name visibility, status ticks, swipe-to-reply
    // eligibility) stays keyed to isOutgoing. See _MessageBubble in
    // chat_screen.dart for the DM-side twin of this.
    // Called from a Builder inside the transcript's Consumer<MeshCoreConnector>
    // (which already rebuilds on connector changes), so this reads instead of
    // selecting: select is only allowed in the calling widget's own build.
    final otpActive = context.read<MeshCoreConnector>().isChannelOtpEnabled(
      widget.channel.index,
    );
    // Log chat styles (mIRC, ICQ, Discord): every line on the left.
    final look = MeshChatLook.of(context);
    final log = look.isLog;
    final layoutOutgoing = log ? false : (otpActive ? !isOutgoing : isOutgoing);
    final scheme = Theme.of(context).colorScheme;
    final voxEnvelope = VoxVoiceEnvelope.tryParse(message.displayText);
    final gifId = voxEnvelope != null ? null : GifHelper.parseGif(message.text);
    final poi = voxEnvelope != null ? null : parseMarkerText(message.text);
    final contactShare = voxEnvelope != null
        ? null
        : parseContactShare(message.text);
    // displayText: the sender's own plaintext for an outgoing OTP message
    // (message.text is the ciphertext on the wire); otherwise the text.
    final baseDisplayText = message.displayText;
    final translatedDisplayText =
        message.translatedText != null &&
            message.translatedText!.trim().isNotEmpty
        ? message.translatedText!.trim()
        : baseDisplayText;
    final originalDisplayText = message.isOutgoing
        ? message.originalText
        : (translatedDisplayText != baseDisplayText ? baseDisplayText : null);
    // A voice clip's or photo's hops are its media packets' (MediaMesh first),
    // once one has arrived, not the announcing text's.
    if (voxEnvelope != null && !isOutgoing) {
      context.select<VoxVoiceService, String?>(
        (v) => v.stateFor(voxEnvelope).viaPaths?.toStorage(),
      );
    }
    final pathMessage = voxEnvelope == null
        ? message
        : _mediaPathView(message, voxEnvelope);
    final displayPath = pathMessage.pathBytes.isNotEmpty
        ? pathMessage.pathBytes
        : (pathMessage.pathVariants.isNotEmpty
              ? pathMessage.pathVariants.first
              : Uint8List(0));
    final displayPathHashWidth =
        pathMessage.pathHashWidth ??
        context.read<MeshCoreConnector>().pathHashByteWidth;
    final displayHopCount = _displayHopCount(
      displayPath,
      displayPathHashWidth,
      pathMessage.pathLength,
    );

    // Bubble colors: the usual outgoing/received ones, unless OTP is active
    // for this channel: then every bubble is colored by the chosen OTP theme
    // and the message's own state — same mapping as chat_screen.dart's DM
    // bubble, minus the delivered/waiting/retry states a channel broadcast
    // never has (ChannelMessageStatus has no equivalent - see
    // otp_bubble_colors.dart).
    final otpColors = otpActive
        ? (isOutgoing
              ? otpOutgoingBubbleColors(
                  theme: OtpTheme.all[settingsService.settings.otpThemeIndex],
                  textMode: settingsService.settings.otpTextMode,
                  failed: message.status == ChannelMessageStatus.failed,
                  pending: message.status == ChannelMessageStatus.pending,
                )
              : otpReceivedBubbleColors(
                  theme: OtpTheme.all[settingsService.settings.otpThemeIndex],
                  textMode: settingsService.settings.otpTextMode,
                  senderName: message.senderName,
                  failed: message.status == ChannelMessageStatus.failed,
                ))
        : null;
    final colors = otpColors != null
        ? MessageBubbleColors(
            background: otpColors.fill,
            border: otpColors.outline,
            text: otpColors.text,
            meta: otpColors.text.withValues(alpha: 0.65),
          )
        : MessageBubbleColors.of(
            context,
            isOutgoing: isOutgoing,
            senderName: message.senderName,
          );
    final textColor = colors.text;
    final metaColor = colors.meta;
    // An alert word in someone else's message: a blue frame, a bell chip
    // naming the word, the word highlighted (AlertWordsService).
    final alertWords = isOutgoing || message.isFiltered
        ? const <String>[]
        : AlertWordsService.instance.wordsFor(widget.channel.muteKey);
    final alertPattern = AlertWordsService.instance.patternFor(alertWords);
    final alertWord = alertWords.isEmpty
        ? null
        : MeshCoreConnector.channelMessageAlertWord(
            message,
            alertWords,
            alertPattern,
          );
    // Signal, iPhone, Android and Discord: a run from one sender drawn as one
    // block.
    final discord = look.style == ChatStyle.discord;
    final mirc = look.style == ChatStyle.mirc;
    final dark = Theme.of(context).brightness == Brightness.dark;
    // The name: on a run's first message (Discord's with the time beside
    // it). mIRC names the sender at the start of the line instead.
    final showName =
        (!isOutgoing || log) && !mirc && !(look.groupsRuns && run.joinsAbove);
    // The avatar: Discord's on a run's first message, the bubble styles' by
    // its last; the others keep its room.
    final showAvatar = discord
        ? !run.joinsAbove
        : look.bubbleRuns
        ? !run.joinsBelow
        : true;
    // The time under the text: Discord has it in the header and mIRC at the
    // start of the line; the bubble styles under a run's last message
    // (iMessage: never, its time headers say when).
    // MeshCore: the time, hops and hash size go on a line under the bubble.
    final metaBelow = look.metaBelow && !log;
    final showTime = discord || mirc || metaBelow
        ? false
        : look.bubbleRuns
        ? look.bubbleTimes && !run.joinsBelow
        : true;
    // mIRC: `/me waves` is an action line, `* nick waves`.
    final actionText = mirc ? mircAction(translatedDisplayText) : null;
    final mircPrefix = mirc
        ? Text.rich(
            TextSpan(
              children: [
                if (look.logTimestamps)
                  TextSpan(
                    text: '${mircTime(message.timestamp)} ',
                    style: MeshTheme.mono(
                      fontSize: 14 * textScale,
                      color: metaColor,
                    ),
                  ),
                TextSpan(
                  text: actionText != null
                      ? '* ${message.senderName} '
                      : '${look.logNick(message.senderName)} ',
                  style: MeshTheme.mono(
                    fontSize: 14 * textScale,
                    fontWeight: actionText != null ? null : FontWeight.w700,
                    color: actionText != null
                        ? mircActionColor(dark: dark)
                        : colors.name ?? textColor,
                  ),
                ),
              ],
            ),
          )
        : null;
    final avatarSize = discord
        ? discordAvatarSize * textScale.clamp(0.85, 1.4)
        : (32 * textScale).clamp(28.0, 56.0);
    final avatarGap = discord ? discordAvatarGap : 6.0;
    final timeStyle = look.groupsRuns
        ? TextStyle(fontSize: 11 * textScale, color: metaColor)
        : MeshTheme.mono(fontSize: 12 * textScale, color: metaColor);
    final bodyFontSize = discord ? discordBodySize : 14.0;

    Widget buildTextContent() {
      return Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Flexible(
            child: TranslatedMessageContent(
              displayText: actionText ?? translatedDisplayText,
              originalText: originalDisplayText,
              style: look.logMono
                  ? MeshTheme.mono(
                      color: actionText != null
                          ? mircActionColor(dark: dark)
                          : textColor,
                      fontSize: bodyFontSize * textScale,
                    )
                  : TextStyle(
                      color: textColor,
                      fontSize: bodyFontSize * textScale,
                    ),
              originalStyle: TextStyle(
                fontSize: bodyFontSize * textScale,
                fontStyle: FontStyle.italic,
                color: textColor.withValues(alpha: 0.72),
              ),
              backgroundColor: colors.background,
              onSecondaryTap: PlatformInfo.isDesktop
                  ? () => _showMessageActions(message)
                  : null,
            ),
          ),
        ],
      );
    }

    const maxSwipeOffset = 64.0;
    const replySwipeThreshold = 64.0;
    final messageBody = LayoutBuilder(
      builder: (context, constraints) => Column(
        crossAxisAlignment: layoutOutgoing
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: layoutOutgoing
                ? MainAxisAlignment.end
                : MainAxisAlignment.start,
            // The bubble styles' avatar sits by a run's last bubble.
            crossAxisAlignment: look.bubbleRuns
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: [
              if (!layoutOutgoing && (!log || look.logAvatars)) ...[
                if (showAvatar)
                  _buildAvatar(message.senderName, textScale, size: avatarSize)
                else
                  SizedBox(width: avatarSize),
                SizedBox(width: avatarGap),
              ],
              Flexible(
                child: GestureDetector(
                  // A tap on one of my messages: who got it. While
                  // selecting, the row takes the tap instead.
                  onTap: message.isOutgoing && !_selecting
                      ? () => _showReach(message)
                      : null,
                  onLongPress: () => _selecting
                      ? _toggleSelected(message)
                      : _showMessageActions(message),
                  onSecondaryTapUp: PlatformInfo.isDesktop
                      ? (_) => _showMessageActions(message)
                      : null,
                  child: MessageBubbleFrame(
                    isOutgoing: layoutOutgoing,
                    colors: colors,
                    isBookmarked: message.isBookmarked || _showBookmarkedOnly,
                    alert: alertWord != null,
                    compact: gifId != null,
                    maxWidth: constraints.maxWidth,
                    run: run,
                    leading: mircPrefix,
                    child: AlertWordHighlight(
                      pattern: alertWord == null ? null : alertPattern,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (alertWord != null && !(showName && !discord))
                            Padding(
                              padding: EdgeInsets.only(
                                left: gifId != null ? 8 : 0,
                                top: gifId != null ? 4 : 0,
                                bottom: 4,
                              ),
                              child: AlertWordChip(word: alertWord),
                            ),
                          if (showName && discord) ...[
                            // Discord's header: the name, the time beside it.
                            Padding(
                              padding: gifId != null
                                  ? const EdgeInsets.only(
                                      left: 8,
                                      top: 4,
                                      bottom: 4,
                                    )
                                  : EdgeInsets.zero,
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: '${message.senderName}  ',
                                      style: TextStyle(
                                        fontSize: 15 * textScale,
                                        fontWeight: FontWeight.w600,
                                        color: colors.name ?? textColor,
                                      ),
                                    ),
                                    TextSpan(
                                      text: formatChatTime(
                                        context,
                                        message.timestamp,
                                      ),
                                      style: timeStyle,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            if (gifId == null) const SizedBox(height: 2),
                          ] else if (showName) ...[
                            Padding(
                              padding: gifId != null
                                  ? const EdgeInsets.only(
                                      left: 8,
                                      top: 4,
                                      bottom: 4,
                                    )
                                  : EdgeInsets.zero,
                              child: _withAlertChip(
                                alertWord,
                                Text(
                                  log
                                      ? look.logNick(
                                          message.senderName,
                                          time:
                                              MaterialLocalizations.of(
                                                context,
                                              ).formatTimeOfDay(
                                                TimeOfDay.fromDateTime(
                                                  message.timestamp,
                                                ),
                                              ),
                                        )
                                      : message.senderName,
                                  style: look.logMono
                                      ? MeshTheme.mono(
                                          fontSize: 13 * textScale,
                                          fontWeight: FontWeight.w700,
                                          color: colors.name ?? textColor,
                                        )
                                      : TextStyle(
                                          fontSize: 13 * textScale,
                                          fontWeight: FontWeight.w700,
                                          color: colors.name ?? textColor,
                                        ),
                                ),
                              ),
                            ),
                            if (gifId == null) const SizedBox(height: 2),
                          ],
                          if (showFilterBanner)
                            FilteredMessageBanner(
                              reason: messageFilterReasonLabel(
                                context.l10n,
                                message.filterReason,
                                message.filterDetail,
                              ),
                              color: textColor,
                              textScale: textScale,
                              onNotSpam: () => _markNotSpam(message),
                              onHide: () => _hideFilteredMessage(message),
                            ),
                          if (message.replyToMessageId != null) ...[
                            _buildReplyPreview(message, textScale),
                            const SizedBox(height: 8),
                          ],
                          if (voxEnvelope != null)
                            VoxVoiceMessageContent(
                              envelope: voxEnvelope,
                              isOutgoing: isOutgoing,
                              textColor: textColor,
                              channelIndex: widget.channel.index,
                              sender: isOutgoing
                                  ? null
                                  : context
                                        .read<VoxVoiceService>()
                                        .contactByName(message.senderName),
                            )
                          else if (contactShare != null)
                            SharedContactCard(
                              share: contactShare,
                              isOutgoing: isOutgoing,
                              textScale: textScale,
                              textColor: textColor,
                              metaColor: textColor.withValues(alpha: 0.7),
                            )
                          else if (poi != null)
                            _buildPoiMessage(
                              context,
                              poi,
                              isOutgoing,
                              textScale,
                              message.senderName,
                            )
                          else if (gifId != null)
                            Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: GifMessage(
                                    url:
                                        'https://media.giphy.com/media/$gifId/giphy.gif',
                                    backgroundColor: Colors.transparent,
                                    fallbackTextColor: textColor.withValues(
                                      alpha: 0.7,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          else if (urlImagesEnabled)
                            MessageUrlImageFutureBuilder(
                              messageId: message.messageId,
                              text: message.text,
                              publicGateway: publicIpfsGateway,
                              builder: (context, snapshot) {
                                final imageAttachment = snapshot.data;

                                if (imageAttachment != null) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 4,
                                        ),
                                        child: Align(
                                          alignment: layoutOutgoing
                                              ? Alignment.centerRight
                                              : Alignment.centerLeft,
                                          child: MessageUrlImagePreview(
                                            imageUrl: imageAttachment,
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(top: 8),
                                        child: TranslatedMessageContent(
                                          displayText: translatedDisplayText,
                                          originalText: originalDisplayText,
                                          style: TextStyle(
                                            color: textColor,
                                            fontSize: bodyFontSize * textScale,
                                          ),
                                          originalStyle: TextStyle(
                                            fontSize: bodyFontSize * textScale,
                                            fontStyle: FontStyle.italic,
                                            color: textColor.withValues(
                                              alpha: 0.72,
                                            ),
                                          ),
                                          backgroundColor: colors.background,
                                          onSecondaryTap: PlatformInfo.isDesktop
                                              ? () =>
                                                    _showMessageActions(message)
                                              : null,
                                        ),
                                      ),
                                    ],
                                  );
                                }

                                return buildTextContent();
                              },
                            )
                          else
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (settingsService.settings.loadLinkImages &&
                                    MessageUrlImageHelper.hasPotentialImageUrl(
                                      message.text,
                                    ))
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 4),
                                    child: Text(
                                      context.l10n.urlImage_possible,
                                      style: TextStyle(
                                        color: metaColor,
                                        fontSize: 12 * textScale,
                                      ),
                                    ),
                                  ),
                                buildTextContent(),
                              ],
                            ),
                          if (displayPath.isNotEmpty && !metaBelow) ...[
                            const SizedBox(height: 3),
                            Padding(
                              padding: gifId != null
                                  ? const EdgeInsets.symmetric(horizontal: 8)
                                  : EdgeInsets.zero,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _RouteRegionChips(
                                    sameLine: regionOnHopsLine,
                                    children: [
                                      RouteChip(
                                        isDirect:
                                            (pathMessage.pathLength ?? -1) >= 0,
                                        hops: displayHopCount,
                                      ),
                                      if (message.region?.isNotEmpty ?? false)
                                        Padding(
                                          padding: regionOnHopsLine
                                              ? EdgeInsets.zero
                                              : const EdgeInsets.only(top: 2),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 6,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color:
                                                  scheme.surfaceContainerHigh,
                                              borderRadius:
                                                  BorderRadius.circular(
                                                    MeshRadii.xs,
                                                  ),
                                              border: Border.all(
                                                color: scheme.outlineVariant,
                                              ),
                                            ),
                                            child: Text(
                                              _displayRegion(message.region!),
                                              style: MeshTheme.mono(
                                                fontSize: 12 * textScale,
                                                color: metaColor,
                                              ),
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  if (enableTracing) ...[
                                    const SizedBox(width: 4),
                                    Flexible(
                                      child: Text(
                                        context.l10n.channels_via(
                                          _formatPathPrefixes(
                                            displayPath,
                                            displayPathHashWidth,
                                          ),
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: MeshTheme.mono(
                                          fontSize: 12 * textScale,
                                          color: metaColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                          if (showRepeaterPath)
                            _buildRepeaterPath(
                              message: message,
                              voxEnvelope: voxEnvelope,
                              path: displayPath,
                              hashWidth: displayPathHashWidth,
                              color: metaColor,
                              textScale: textScale,
                              padSides: gifId != null,
                            )
                          else if (voxEnvelope != null && !isOutgoing)
                            _buildMediaMeshHops(
                              voxEnvelope: voxEnvelope,
                              color: metaColor,
                              textScale: textScale,
                              padSides: gifId != null,
                            ),
                          const SizedBox(height: 3),
                          Padding(
                            padding: gifId != null
                                ? const EdgeInsets.only(
                                    left: 8,
                                    right: 8,
                                    bottom: 4,
                                  )
                                : EdgeInsets.zero,
                            child: Wrap(
                              spacing: 4,
                              runSpacing: 2,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                if (showTime)
                                  Text(
                                    formatChatTime(context, message.timestamp),
                                    style: timeStyle,
                                  ),
                                if (message.isEdited)
                                  Text(
                                    context.l10n.chat_edited,
                                    style: timeStyle,
                                  ),
                                if (message.hasFutureTimestamp)
                                  FutureTimestampIndicator(
                                    size: 16 * textScale,
                                  ),
                                if (showCompressionIndicator &&
                                    message.isSmazCompressed)
                                  CompressionIndicator(
                                    size: 14 * textScale,
                                    color: metaColor,
                                  ),
                                if (enableTracing &&
                                    !isOutgoing &&
                                    message.repeatCount > 0)
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.repeat,
                                        size: 14 * textScale,
                                        color: metaColor,
                                      ),
                                      const SizedBox(width: 2),
                                      Text(
                                        '${message.repeatCount}',
                                        style: MeshTheme.mono(
                                          fontSize: 12 * textScale,
                                          color: metaColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                // Slick-UI: mirrors chat_screen.dart's DM
                                // bubble — see Message.chunkIndex/chunkTotal
                                // (ChannelMessage carries the same fields).
                                if (isOutgoing &&
                                    !metaBelow &&
                                    message.status ==
                                        ChannelMessageStatus.pending &&
                                    message.chunkTotal != null &&
                                    message.chunkTotal! > 1)
                                  Text(
                                    '${(message.chunkIndex ?? 0) + 1}/${message.chunkTotal}',
                                    style: MeshTheme.mono(
                                      fontSize: 9.5 * textScale,
                                      color: metaColor,
                                    ),
                                  ),
                                if (isOutgoing && !metaBelow)
                                  MessageStatusIcon(
                                    size: 16 * textScale,
                                    isAcked: false,
                                    isChannel: true,
                                    repeatCount: message.repeatCount,
                                    resendProgress: context
                                        .read<MeshCoreConnector>()
                                        .channelResendProgress(
                                          message.messageId,
                                        ),
                                    hopShortfall: context
                                        .read<MeshCoreConnector>()
                                        .channelHopShortfall(message.messageId),
                                    isPending:
                                        message.status ==
                                        ChannelMessageStatus.pending,
                                    isFailed:
                                        message.status ==
                                        ChannelMessageStatus.failed,
                                    onColor: metaColor,
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          if (metaBelow)
            ChatMetaBelow(
              time: message.timestamp,
              hops: isOutgoing ? null : displayHopCount,
              hashBytes: displayPathHashWidth,
              region: message.region?.isNotEmpty ?? false
                  ? _displayRegion(message.region!)
                  : null,
              textScale: textScale,
              edited: message.isEdited,
              // Mine: "Heard N Repeats" once repeats are heard, as the
              // MeshCore app; until then the time and the send's status.
              heardRepeats: isOutgoing ? message.repeatCount : null,
              trailing: isOutgoing
                  ? MessageStatusIcon(
                      size: 16 * textScale,
                      isAcked: false,
                      isChannel: true,
                      repeatCount: message.repeatCount,
                      resendProgress: context
                          .read<MeshCoreConnector>()
                          .channelResendProgress(message.messageId),
                      hopShortfall: context
                          .read<MeshCoreConnector>()
                          .channelHopShortfall(message.messageId),
                      isPending: message.status == ChannelMessageStatus.pending,
                      isFailed: message.status == ChannelMessageStatus.failed,
                      onColor: classicMetaInk(
                        dark: Theme.of(context).brightness == Brightness.dark,
                      ),
                    )
                  : null,
              padding: EdgeInsets.only(
                top: 4,
                left: layoutOutgoing ? 0 : avatarSize + avatarGap + 12,
                right: layoutOutgoing ? 12 : 0,
              ),
            ),
          if (message.reactions.isNotEmpty) ...[
            const SizedBox(height: 4),
            Padding(
              padding: EdgeInsets.only(
                left: layoutOutgoing ? 0 : avatarSize + avatarGap + 4,
              ),
              child: ReactionChips(
                reactions: message.reactions,
                onTap: (_) => _showReactionsReport(message.reactionList()),
              ),
            ),
          ],
        ],
      ),
    );

    // Signal and Discord: a little more room above a run than between its
    // messages.
    final Widget body = look.groupsRuns && !run.joinsAbove
        ? Padding(padding: const EdgeInsets.only(top: 6), child: messageBody)
        : messageBody;
    if (_selecting) {
      return _buildSelectableRow(message, body);
    }
    if (!isOutgoing &&
        !PlatformInfo.isDesktop &&
        !isRadioReadOnly(context.read<MeshCoreConnector>())) {
      return _SwipeReplyBubble(
        maxSwipeOffset: maxSwipeOffset,
        replySwipeThreshold: replySwipeThreshold,
        onReplyTriggered: () => _setReplyingTo(message),
        hintBuilder: ({required isStart}) =>
            _buildReplySwipeHint(isStart: isStart),
        child: body,
      );
    } else {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: body,
      );
    }
  }

  Widget _buildReplySwipeHint({required bool isStart}) {
    final colorScheme = Theme.of(context).colorScheme;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.reply, color: colorScheme.primary),
        const SizedBox(width: 6),
        Text(
          context.l10n.chat_reply,
          style: TextStyle(
            color: colorScheme.primary,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );

    return Container(
      alignment: isStart ? Alignment.centerLeft : Alignment.centerRight,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: colorScheme.primary.withValues(alpha: 0.08),
      child: isStart
          ? content
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  context.l10n.chat_reply,
                  style: TextStyle(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 6),
                Icon(Icons.reply, color: colorScheme.primary),
              ],
            ),
    );
  }

  /// Decoded preview of quoted text: a GIF thumbnail, a location label, or
  /// the text itself — never the raw `g:`/marker payload. Shared by the reply
  /// quote inside bubbles and the "Replying to" banner above the composer.
  Widget _buildReplyContent(
    String replyText,
    double textScale, {
    required Color color,
    int maxLines = 2,
    double gifSize = 80,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    // A photo, video or voice message: its picture and caption, not its
    // wire text.
    final media = voxReplyMediaPreview(
      context,
      replyText,
      textScale: textScale,
      color: color,
      size: maxLines == 1 ? 32 : 44,
    );
    if (media != null) return media;
    final gifId = GifHelper.parseGif(replyText);
    final poi = parseMarkerText(replyText);
    if (gifId != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: GifMessage(
          url: 'https://media.giphy.com/media/$gifId/giphy.gif',
          backgroundColor: colorScheme.surfaceContainerHighest,
          fallbackTextColor: color,
          maxSize: gifSize,
        ),
      );
    }
    final contactShare = parseContactShare(replyText);
    if (contactShare != null) {
      return Row(
        children: [
          Icon(Icons.person_add_alt, size: 16, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              context.l10n.contactShare_preview(
                contactShare.name.isEmpty
                    ? contactShare.shortKey
                    : contactShare.name,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12 * textScale, color: color),
            ),
          ),
        ],
      );
    }
    if (poi != null) {
      return Row(
        children: [
          Icon(Icons.location_on_outlined, size: 16, color: color),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              context.l10n.chat_location,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12 * textScale, color: color),
            ),
          ),
        ],
      );
    }
    return Text(
      replyText,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 12 * textScale,
        color: color,
        fontStyle: FontStyle.italic,
      ),
    );
  }

  Widget _buildReplyPreview(ChannelMessage message, double textScale) {
    final connector = context.read<MeshCoreConnector>();
    final isOwnNode = message.replyToSenderName == connector.selfName;
    final colorScheme = Theme.of(context).colorScheme;
    final previewColor = colorScheme.onSurface.withValues(alpha: 0.7);
    // The quoted text was copied when the reply arrived; if the quoted message
    // is hidden by the filter, don't spell it out until it is revealed.
    final quotedId = message.replyToMessageId;
    final quoted = quotedId == null
        ? null
        : _channelMessageById(
            connector.getChannelMessages(widget.channel),
            quotedId,
          );
    final concealed =
        quoted != null &&
        isReplyPreviewConcealed(
          quotedIsFiltered: quoted.isFiltered,
          filterActive:
              _messageFilter?.isChannelFiltered(_messageFilterChannelId) ??
              false,
          quotedRevealed: _revealedFilteredIds.contains(quoted.messageId),
        );
    final contentPreview = concealed
        ? Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.visibility_off_outlined,
                size: 16 * textScale,
                color: previewColor,
              ),
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  context.l10n.messageFilter_ghostSingle,
                  style: TextStyle(
                    fontSize: 13 * textScale,
                    fontStyle: FontStyle.italic,
                    color: previewColor,
                  ),
                ),
              ),
            ],
          )
        : _buildReplyContent(
            message.replyToText ?? '',
            textScale,
            color: previewColor,
          );

    return GestureDetector(
      onTap: () => _scrollToMessage(message.replyToMessageId!),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(MeshRadii.sm),
          border: Border(
            left: BorderSide(color: colorScheme.primary, width: 3),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.chat_replyTo(message.replyToSenderName ?? ''),
              style: TextStyle(
                fontSize: 12 * textScale,
                fontWeight: FontWeight.bold,
                color: isOwnNode ? colorScheme.primary : colorScheme.onSurface,
              ),
            ),
            const SizedBox(height: 2),
            contentPreview,
          ],
        ),
      ),
    );
  }

  void _showReactionsReport(List<ReactionInfo> reactions) {
    final scheme = Theme.of(context).colorScheme;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.reaction_report),
        content: SizedBox(
          width: double.maxFinite,
          child: Scrollbar(
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(vertical: 4),
              children: reactions.map((reaction) {
                return Container(
                  padding: const EdgeInsetsDirectional.symmetric(vertical: 4),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(MeshRadii.pill),
                      border: Border.all(
                        color: scheme.outlineVariant,
                        width: 1,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            reaction.emoji,
                            style: MeshTheme.emoji(fontSize: 16),
                            textHeightBehavior: const TextHeightBehavior(
                              applyHeightToFirstAscent: false,
                              applyHeightToLastDescent: false,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              reaction.senderName ??
                                  context.l10n.reaction_unknownSender,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPoiMessage(
    BuildContext context,
    MarkerPayload poi,
    bool isOutgoing,
    double textScale,
    String senderName, {
    Widget? trailing,
  }) {
    final scheme = Theme.of(context).colorScheme;
    final bubble = MeshBubbleTheme.of(context);
    final textColor = isOutgoing ? bubble.meInk : scheme.onSurface;
    final metaColor = textColor.withValues(alpha: 0.7);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          icon: Icon(Icons.location_on_outlined, color: scheme.primary),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
          onPressed: () {
            final selfName =
                context.read<MeshCoreConnector>().selfName ??
                context.l10n.chat_me;
            final fromName = isOutgoing ? selfName : senderName;
            final key = buildSharedMarkerKey(
              sourceId: 'channel:${widget.channel.index}',
              label: poi.label,
              fromName: fromName,
              flags: poi.flags,
              isChannel: true,
            );
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MapScreen(
                  highlightPosition: poi.position,
                  highlightLabel: poi.label,
                  highlightMarkerKey: key,
                ),
              ),
            );
          },
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.chat_poiShared,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 14 * textScale,
                ),
              ),
              if (poi.label.isNotEmpty)
                Text(
                  poi.label,
                  style: TextStyle(color: metaColor, fontSize: 12 * textScale),
                ),
            ],
          ),
        ),
        if (trailing != null) ...[const SizedBox(width: 4), trailing],
      ],
    );
  }

  /// The image codec, or null when it is not registered (screen tests).
  ImageCodecService? get _imageCodec {
    try {
      return context.read<ImageCodecService>();
    } on ProviderNotFoundException {
      return null;
    }
  }

  void _explainImageCodecNotReady(ImageCodecService codec) {
    final l10n = context.l10n;
    final availability = codec.availability;
    final String message;
    switch (availability) {
      case ImageCodecAvailability.downloading:
        message = l10n.imageSend_codecDownloading;
      case ImageCodecAvailability.unavailable:
        message = codec.unavailableReason ?? l10n.imageSend_codecUnavailable;
      case ImageCodecAvailability.disabled:
        message = codec.needsModelDownload
            ? l10n.imageSend_modelNotDownloaded
            : codec.statusReason ?? l10n.imageSend_codecDisabled;
      case ImageCodecAvailability.ready:
        return;
    }
    showDismissibleSnackBar(
      context,
      content: Text(message),
      action: availability == ImageCodecAvailability.disabled
          ? SnackBarAction(
              label: l10n.receivedImage_openSettings,
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      const AppSettingsScreen(focusImageMessages: true),
                ),
              ),
            )
          : null,
    );
  }

  Future<void> _sendImageViaIpfs() {
    final connector = context.read<MeshCoreConnector>();
    return attachIpfsLinkToDraft(
      context: context,
      controller: _textController,
      focusNode: _textFieldFocusNode,
      maxBytes: maxChannelMessageBytes(connector.selfName),
      encodeOutbound: (text) {
        final replyTo = _replyingToMessage;
        return connector.prepareChannelOutboundText(
          widget.channel.index,
          replyTo == null ? text : '${_replyPrefix(replyTo)}$text',
        );
      },
    );
  }

  /// Takes no [BuildContext]: it uses the [State]'s own, so the `mounted`
  /// checks around each `await` are the ones that actually govern it.
  ///
  /// MeshCore Open's own "Send low-res image over radio" (upstream code, kept
  /// as it is so syncs stay clean). Open TAK no longer offers it in the
  /// composer: AI sketches go from the photo sheet.
  // ignore: unused_element
  Future<void> _showImageSendPreview() async {
    final codec = _imageCodec;
    if (codec == null) return;
    if (codec.availability != ImageCodecAvailability.ready) {
      _explainImageCodecNotReady(codec);
      return;
    }

    // The picked bytes are kept past the preview on purpose: the sender's own
    // bubble falls back to them (see [_registerOutgoingImage]) when the sheet
    // could not decode the chosen version on this device.
    final XFile? picked;
    try {
      picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        // The codec centre-crops to 512x512 anyway, so there is nothing to
        // gain from decoding a 12 MP original — but stay well above 512 so the
        // crop still has detail to work with.
        maxWidth: 2048,
        maxHeight: 2048,
      );
    } on Exception catch (e) {
      debugPrint('image pick failed: $e');
      if (!mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.chat_imagePickFailed),
      );
      return;
    }
    if (picked == null) return; // cancelled at the picker

    final Uint8List sourceBytes;
    final int originalFileBytes;
    try {
      sourceBytes = await picked.readAsBytes();
      // XFile.length() is the on-disk size — what the sheet shows against the
      // transmitted size — and unlike dart:io it also works on web.
      originalFileBytes = await picked.length();
    } on Exception catch (e) {
      debugPrint('image read failed: $e');
      if (!mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.chat_imagePickFailed),
      );
      return;
    }

    if (!mounted) return;
    await _sendAiSketch(sourceBytes, originalFileBytes);
  }

  /// AEIC preview, then send. MeshCore Open's own AI sketch (ft32): Open TAK
  /// no longer offers it (only AI sketch HD), kept for clean syncs.
  // ignore: unused_element
  Future<void> _sendAiSketch(
    Uint8List sourceBytes,
    int originalFileBytes,
  ) async {
    final codec = _imageCodec;
    if (codec == null || !mounted) return;
    final connector = context.read<MeshCoreConnector>();
    final result = await showImageSendPreviewSheet(
      context: context,
      imageBytes: sourceBytes,
      originalFileBytes: originalFileBytes,
      codec: codec,
    );
    if (result == null) return; // cancelled at the preview
    if (!mounted) return;
    await _sendImage(connector, result, sourceBytes: sourceBytes);
  }

  /// AI sketch HD (lib/vox/aeic_hd_service.dart): encoded by the ncnn codec,
  /// then chunked onto the channel like any image message, on MediaMesh
  /// (radio2) like the app's own photos: the channel's traffic is put on
  /// radio2 for the burst and back after. Where radio2 can't take it, it isn't
  /// sent (the main-mesh developer switch aside). The regular AI sketch is
  /// MeshCore Open's own and stays as it is.
  // MeshCore Open TAK no longer offers AI sketch HD in the photo picker;
  // receiving, drawing and "ask for the rest" stay.
  // ignore: unused_element
  Future<void> _sendAiSketchHd(Uint8List sourceBytes) async {
    final result = await showAeicHdSendSheet(context, imageBytes: sourceBytes);
    if (result == null || !mounted) return;
    final connector = context.read<MeshCoreConnector>();
    final release = await MediaMeshChannelHold.hold(
      connector,
      widget.channel.index,
    );
    if (!mounted) {
      await release?.call();
      return;
    }
    if (release == null) {
      showDismissibleSnackBar(
        context,
        content: const Text(MediaLockdown.blockedMessage),
      );
      return;
    }
    try {
      await _sendImage(
        connector,
        result,
        sourceBytes: sourceBytes,
        hd: true,
        onRadio2: release != null,
        packetAirtime: release == null
            ? null
            : await _radio2PacketAirtime(connector),
      );
    } finally {
      await release?.call();
    }
  }

  /// Airtime of one full image chunk on radio2, or null when radio2 doesn't
  /// say its profile. The send sheet times packets for the main radio, which
  /// is far slower than radio2: paced for it, an HD image on radio2 left the
  /// air empty most of the time between packets.
  Future<Duration?> _radio2PacketAirtime(MeshCoreConnector connector) async {
    try {
      final reply = await connector
          .runLocalCliCommand('get radio2')
          .timeout(const Duration(seconds: 4));
      final r2 = Radio2Reply.tryParse(reply);
      final sf = r2?.spreadingFactor;
      final bw = r2?.bandwidth;
      final cr = r2?.codingRate;
      if (r2 == null || !r2.canTransmit || sf == null || bw == null) {
        return null;
      }
      if (cr == null) return null;
      return loraTimeOnAir(
        payloadBytes: kImageChunkBlobBytes + kMeshCoreOnAirOverheadBytes,
        spreadingFactor: sf.value,
        bandwidthHz: bw.hz,
        codingRate: cr.value,
        preambleSymbols: r2.preamble ?? meshCorePreambleSymbols(sf.value),
      );
    } catch (_) {
      return null;
    }
  }

  /// "Ask for the rest" of an incomplete AI sketch HD (aeic_hd_repair.dart).
  Future<void> _askForRest(ReceivedImageEntry entry) async {
    final AeicHdRepairService repair;
    try {
      repair = context.read<AeicHdRepairService>();
    } on ProviderNotFoundException {
      return;
    }
    final ok = await repair.requestRest(entry);
    if (!mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(
        ok ? context.l10n.aeicHd_askedForRest : MediaLockdown.blockedMessage,
      ),
    );
  }

  /// Chunks [result] and puts it on the channel as GRP_DATA packets.
  ///
  /// Chunk geometry, CRC and parity all come from [buildImageChunks] \u2014 the
  /// single source of truth for the wire format \u2014 and the blobs go out through
  /// [MeshCoreConnector.sendImageChunks] as one list, so the connector owns the
  /// inter-chunk pacing and the whole image sits inside one scoped send.
  ///
  /// [sourceBytes] is the original picked file. It is only ever used to draw
  /// the sender's own bubble; nothing about the transmission depends on it.
  Future<void> _sendImage(
    MeshCoreConnector connector,
    ImageSendPreviewResult result, {
    required Uint8List sourceBytes,
    bool hd = false,
    bool onRadio2 = false,
    Duration? packetAirtime,
  }) async {
    final l10n = context.l10n;
    // Open TAK's own packets beside the image: its sender's name (every AI
    // sketch) and, for HD, answers to "ask for the rest".
    AeicHdRepairService? repair;
    try {
      repair = context.read<AeicHdRepairService>();
    } on ProviderNotFoundException {
      repair = null;
    }

    // The image preview may still be open when the link drops.
    if (!ensureRadioConnected(context)) return;
    if (!connector.supportsChannelData) {
      showDismissibleSnackBar(
        context,
        content: Text(l10n.imageSend_deviceUnsupported),
      );
      return;
    }
    final senderPrefix = connector.imageSenderPrefix;
    if (senderPrefix == null) {
      showDismissibleSnackBar(
        context,
        content: Text(l10n.imageSend_deviceUnsupported),
      );
      return;
    }

    final ImageChunkSet chunkSet;
    try {
      chunkSet = buildImageChunks(
        payload: result.payload,
        metadata: ImageStreamMetadata(
          rate: result.rate,
          squareSize: kImageCodecSquareSize,
          // The codec stretched the whole frame into a square, which the
          // receiver cannot undo from pixels alone. Naming the source shape
          // here costs no extra bytes -- it rides in spare bits of the metadata
          // byte -- and lets the receiver letterbox back.
          aspectCode: await _aspectCodeOf(sourceBytes),
        ),
        senderPrefix: senderPrefix,
        imgId: _imageIds.next(),
        parity: result.includeParity,
      );
    } on ArgumentError {
      if (!mounted) return;
      showDismissibleSnackBar(context, content: Text(l10n.imageSend_tooLarge));
      return;
    }
    if (!mounted) return;

    // Pace on the measured per-packet airtime when the radio parameters are
    // known; fall back to the base gap when they are not, rather than
    // hammering the channel back-to-back.
    // An HD image on radio2 is paced for radio2 ([packetAirtime]).
    final total = result.airtime;
    final perPacket =
        packetAirtime ??
        (total == null
            ? Duration.zero
            : Duration(
                microseconds:
                    total.inMicroseconds ~/
                    (result.packetCount == 0 ? 1 : result.packetCount),
              ));

    setState(() {
      _imageSendTotal = chunkSet.blobs.length;
      _imageSendSent = 0;
    });
    try {
      // Its sender's name first, so Open TAK receivers show it instead of
      // "Node 2108" when the sender isn't in their contacts. A few bytes on
      // the channel the image goes on; MeshCore Open ignores the data type.
      await repair?.announce(
        widget.channel.index,
        senderPrefix,
        chunkSet.imgId,
      );
      final sent = await connector.sendImageChunks(
        chunkSet.blobs,
        channelIndex: widget.channel.index,
        interChunkDelay: imageSendChunkGap(perPacket),
        // Held on radio2: the main mesh's traffic doesn't hold it up.
        mainMeshQuiet: !onRadio2,
        onProgress: (sentChunks, totalChunks) {
          if (!mounted) return;
          setState(() => _imageSendSent = sentChunks);
        },
      );
      // Register before the snack bar, so the bubble is on screen by the time
      // the confirmation appears rather than a frame behind it.
      if (sent) {
        await _registerOutgoingImage(
          result: result,
          chunkSet: chunkSet,
          senderPrefix: senderPrefix,
          sourceBytes: sourceBytes,
          // Kept for AI sketch HD, so a receiver can ask for missing chunks.
          bitstream: hd ? result.payload : null,
        );
      }
      if (!mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(
          sent
              ? l10n.imageSend_sentConfirmation(chunkSet.blobs.length)
              : l10n.imageSend_deviceUnsupported,
        ),
      );
    } on Exception catch (error) {
      if (!mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(l10n.imageSend_sendFailed('$error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _imageSendTotal = 0;
          _imageSendSent = 0;
        });
      }
    }
  }

  /// Puts the image the user just sent into [ReceivedImageStore] so it appears
  /// in their own transcript.
  ///
  /// GRP_DATA is not echoed back to the sender and an image is not a
  /// [ChannelMessage], so without this the sender sees a "sent" snack bar and
  /// an otherwise empty conversation. The entry lands in `decoded` directly —
  /// an outgoing image is never queued for inference.
  ///
  /// The bubble shows the version the user picked, decoded as recipients see
  /// it ([ImageSendPreviewResult.previewPng]). Only when this device could not decode does it fall back
  /// to the stretched original.
  ///
  /// Best effort throughout: a failure here has already been preceded by a
  /// successful transmission, so it must not turn into an error the user sees.
  Future<void> _registerOutgoingImage({
    required ImageSendPreviewResult result,
    required ImageChunkSet chunkSet,
    required int senderPrefix,
    required Uint8List sourceBytes,
    Uint8List? bitstream,
  }) async {
    final ReceivedImageStore store;
    try {
      store = context.read<ReceivedImageStore>();
    } on ProviderNotFoundException {
      return; // screen test without the store
    }
    final previewPng =
        result.previewPng ?? await _squarePreviewPng(sourceBytes);
    if (previewPng == null) return;
    try {
      await store.registerOutgoing(
        channelIndex: widget.channel.index,
        channelId: widget.channel.storageId,
        // The same 16 bits the chunk header carries, so the entry keys the
        // same way an inbound one would.
        senderPrefix: senderPrefix,
        imgId: chunkSet.imgId,
        previewPng: previewPng,
        rate: aeicRatePointForUi(result.rate),
        chunkCount: chunkSet.dataChunkCount,
        aspectCode: await _aspectCodeOf(sourceBytes),
        bitstream: bitstream,
        // The decoded version is model output and carries the AI label; the
        // stretched-original fallback is the sender's own pixels.
        synthesized: result.previewPng != null,
        payloadBytes: result.payload.length,
        // Repeaters may already have echoed the first chunks while the rest
        // were still going out.
        chunkEchoes: mounted
            ? context.read<MeshCoreConnector>().ownImageEchoes(
                widget.channel.index,
                chunkSet.imgId,
              )
            : null,
      );
    } on Exception catch (error) {
      debugPrint('outgoing image registration failed: $error');
    }
  }

  /// The [kImageAspectCodes] entry matching [imageBytes]'s shape.
  ///
  /// Decodes only to read the dimensions. Falls back to "unknown" (rendered
  /// square) rather than guessing, because asserting the wrong shape would
  /// letterbox the receiver's copy incorrectly and look like a codec bug.
  static Future<int> _aspectCodeOf(Uint8List imageBytes) async {
    ui.Image? image;
    try {
      final codec = await ui.instantiateImageCodec(imageBytes);
      image = (await codec.getNextFrame()).image;
      return imageAspectCodeFor(image.width, image.height);
    } on Exception catch (error) {
      debugPrint('aspect probe failed: $error');
      return kImageAspectUnknown;
    } finally {
      image?.dispose();
    }
  }

  /// [imageBytes] stretched to 512x512, as PNG.
  ///
  /// Fallback for the sender's bubble when the preview sheet had no decoded
  /// version to hand over (a device that cannot decode). It is the input the
  /// codec stretched, not what recipients see, so it is only a stand-in.
  ///
  /// Returns null rather than throwing on an undecodable source — the send has
  /// already happened by the time this runs.
  static Future<Uint8List?> _squarePreviewPng(Uint8List imageBytes) async {
    ui.Image? source;
    ui.Image? square;
    try {
      final codec = await ui.instantiateImageCodec(imageBytes);
      source = (await codec.getNextFrame()).image;
      final dst = kImageCodecSquareSize.toDouble();
      final recorder = ui.PictureRecorder();
      ui.Canvas(recorder).drawImageRect(
        source,
        // Whole frame, matching _toSquareRgb in image_codec_service.dart. If
        // one of these two is a crop and the other a stretch, the sender's
        // bubble silently stops matching what the receiver sees.
        ui.Rect.fromLTWH(
          0,
          0,
          source.width.toDouble(),
          source.height.toDouble(),
        ),
        ui.Rect.fromLTWH(0, 0, dst, dst),
        ui.Paint()..filterQuality = ui.FilterQuality.medium,
      );
      square = await recorder.endRecording().toImage(
        kImageCodecSquareSize,
        kImageCodecSquareSize,
      );
      final data = await square.toByteData(format: ui.ImageByteFormat.png);
      return data?.buffer.asUint8List();
    } on Exception catch (error) {
      debugPrint('outgoing image preview render failed: $error');
      return null;
    } finally {
      source?.dispose();
      square?.dispose();
    }
  }

  /// The merged, ordered transcript (messages + AEIC images), memoised.
  ///
  /// Sorting the whole transcript and rebuilding the key bookkeeping on every
  /// connector notification is wasted work when this channel did not change
  /// (most notifications are about other chats, contacts or radio state), so
  /// the layout is only recomputed when the message list's identity, length or
  /// ends change, or the image store notified.
  ///
  /// Returns no images when [ReceivedImageStore] is not registered, so a screen
  /// test without the provider still renders. [context] must be the context
  /// of the element currently building (the `Consumer` builder's, not the
  /// `State`'s) — `watch` asserts on that.
  _TranscriptLayout _transcriptLayoutFor(
    BuildContext context,
    List<ChannelMessage> messages, {
    bool showBookmarkedOnly = false,
  }) {
    ReceivedImageStore? store;
    try {
      store = context.watch<ReceivedImageStore>();
    } on ProviderNotFoundException {
      store = null;
    }
    if (!identical(store, _watchedImageStore)) {
      _watchedImageStore?.removeListener(_onImageStoreChanged);
      _watchedImageStore = store;
      store?.addListener(_onImageStoreChanged);
      _imageStoreVersion++;
    }
    MessageFilterService? filter;
    try {
      filter = context.watch<MessageFilterService>();
    } on ProviderNotFoundException {
      filter = null;
    }
    final displayMode =
        filter?.settings.displayMode ?? FilterDisplayMode.placeholder;
    final filterActive =
        filter?.isChannelFiltered(_messageFilterChannelId) ?? true;
    // Spam / Not spam replace a message in place (same list, length and
    // ends), so the memo also keys on which messages are filtered.
    final filterVersion = Object.hash(
      displayMode,
      filterActive,
      _revealVersion,
      showBookmarkedOnly,
      _filteredMessagesSignature(messages),
      Object.hashAll(
        messages
            .where((message) => message.isBookmarked)
            .map((message) => message.messageId),
      ),
    );
    final cached = _transcriptLayout;
    if (!showBookmarkedOnly &&
        cached != null &&
        cached.matches(
          messages,
          _imageStoreVersion,
          widget.channel.index,
          filterVersion,
        )) {
      return cached;
    }
    final displayedMessages = showBookmarkedOnly
        ? messages.where((message) => message.isBookmarked).toList()
        : messages;
    final images = store == null || showBookmarkedOnly
        ? const <ReceivedImageEntry>[]
        : store.entriesForChannel(widget.channel.storageId);
    final layout = _TranscriptLayout.build(
      messages: displayedMessages,
      images: images,
      imageVersion: _imageStoreVersion,
      channelIndex: widget.channel.index,
      filterVersion: filterVersion,
      displayMode: displayMode,
      filterActive: filterActive,
      revealedIds: _revealedFilteredIds,
    );
    // Prune stale keys (deleted/cleared messages) to avoid unbounded growth.
    final liveIds = layout.ids.toSet();
    _messageKeys.removeWhere((id, _) => !liveIds.contains(id));
    _transcriptLayout = layout;
    return layout;
  }

  void _onImageStoreChanged() => _imageStoreVersion++;

  List<ChannelMessage>? _indexSource;
  int _indexSourceLength = -1;
  Map<String, int> _indexById = const {};

  /// The newest message with [id] in [messages], via an id -> index map
  /// rebuilt only when the list is replaced, changes length, or an entry
  /// moved. Reply previews call this per bubble on every rebuild; a linear
  /// scan each time made a busy transcript O(n^2).
  ChannelMessage? _channelMessageById(
    List<ChannelMessage> messages,
    String id,
  ) {
    if (!identical(messages, _indexSource) ||
        messages.length != _indexSourceLength) {
      _rebuildIndex(messages);
    }
    var index = _indexById[id];
    if (index != null &&
        (index >= messages.length || messages[index].messageId != id)) {
      _rebuildIndex(messages);
      index = _indexById[id];
    }
    return index == null ? null : messages[index];
  }

  void _rebuildIndex(List<ChannelMessage> messages) {
    final byId = <String, int>{};
    // Later entries win, matching the previous `lastOrNull` lookup.
    for (var i = 0; i < messages.length; i++) {
      byId[messages[i].messageId] = i;
    }
    _indexById = byId;
    _indexSource = messages;
    _indexSourceLength = messages.length;
  }

  /// Cheap fingerprint of which messages are filtered, so the layout memo
  /// notices a message being marked spam or not spam in place.
  static int _filteredMessagesSignature(List<ChannelMessage> messages) {
    var hash = 0;
    var count = 0;
    for (final m in messages) {
      if (!m.isFiltered) continue;
      count++;
      hash = Object.hash(hash, m.messageId);
    }
    return Object.hash(count, hash);
  }

  /// Bubble for one AEIC image, following the GIF-message precedent: minimal
  /// chrome, the renderer owns every state (receiving / decoding / failed) and
  /// the mandatory AI-reconstruction label.
  Widget _buildImageBubble(ReceivedImageEntry entry, double textScale) {
    final scheme = Theme.of(context).colorScheme;
    final isOutgoing = entry.isOutgoing;
    // Same OTP-mode side-mirroring as _buildMessageBubble above.
    // Called from a Builder inside the transcript's Consumer<MeshCoreConnector>
    // (which already rebuilds on connector changes), so this reads instead of
    // selecting: select is only allowed in the calling widget's own build.
    final otpActive = context.read<MeshCoreConnector>().isChannelOtpEnabled(
      widget.channel.index,
    );
    final look = MeshChatLook.of(context);
    final log = look.isLog; // log chat styles: every line left
    final layoutOutgoing = log ? false : (otpActive ? !isOutgoing : isOutgoing);
    // Same OTP-theme recoloring as _buildMessageBubble above. An AEIC
    // image's state machine (receiving/decoding/decoded/...) has no
    // delivered/retrying/waiting equivalent to carry over, so this only
    // distinguishes sent (outgoing) from failed-to-reassemble-or-decode.
    final otpTheme = otpActive
        ? OtpTheme.all[context
              .watch<AppSettingsService>()
              .settings
              .otpThemeIndex]
        : null;
    final otpTextMode = context
        .watch<AppSettingsService>()
        .settings
        .otpTextMode;
    final otpColors = otpTheme == null
        ? null
        : (isOutgoing
              ? otpOutgoingBubbleColors(theme: otpTheme, textMode: otpTextMode)
              : otpReceivedBubbleColors(
                  theme: otpTheme,
                  textMode: otpTextMode,
                  senderName: _imageSenderLabel(entry),
                  failed:
                      entry.state == ReceivedImageState.failedIncomplete ||
                      entry.state == ReceivedImageState.failedCorrupt,
                ));
    final bubbleTheme = MeshBubbleTheme.of(context);
    final textColor =
        otpColors?.text ?? (isOutgoing ? bubbleTheme.meInk : scheme.onSurface);
    final metaColor = textColor.withValues(alpha: 0.65);

    final bubble = Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: layoutOutgoing
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!layoutOutgoing && (!log || look.logAvatars)) ...[
            _buildAvatar(_imageSenderLabel(entry), textScale),
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color:
                    otpColors?.fill ??
                    (isOutgoing ? bubbleTheme.me : scheme.surfaceContainerLow),
                borderRadius: BorderRadius.circular(MeshRadii.lg),
                border: Border.all(
                  color:
                      otpColors?.outline ??
                      (isOutgoing
                          ? bubbleTheme.meBorder
                          : scheme.outlineVariant),
                  width: 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!isOutgoing)
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 8,
                        top: 4,
                        bottom: 4,
                      ),
                      child: Text(
                        _imageSenderLabel(entry),
                        style: TextStyle(
                          fontSize: 13 * textScale,
                          fontWeight: FontWeight.w700,
                          color: textColor,
                        ),
                      ),
                    ),
                  ReceivedImageMessage(
                    streamId: entry.streamId,
                    isOutgoing: isOutgoing,
                    fallbackTextColor: textColor,
                    // The placeholder's "no model installed" tap: AI sketch
                    // HD's setup, the only kind of AI sketch this app draws.
                    onOpenCodecSettings: () => AeicHdScreen.open(context),
                    codecSupported: AeicHdService.instance.supported,
                  ),
                  AeicHdResumeControls(
                    entry: entry,
                    onAskForRest: () => _askForRest(entry),
                    color: metaColor,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 8,
                      right: 8,
                      bottom: 4,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          formatChatTime(context, entry.firstSeen),
                          style: MeshTheme.mono(
                            fontSize: 12 * textScale,
                            color: metaColor,
                          ),
                        ),
                        if (isOutgoing) ...[
                          const SizedBox(width: 4),
                          // Same status as channel text: repeats heard, here
                          // for the least-heard data chunk.
                          MessageStatusIcon(
                            size: 16 * textScale,
                            isAcked: false,
                            isChannel: true,
                            repeatCount: entry.minDataChunkEchoes ?? 0,
                            resendProgress: context
                                .watch<MeshCoreConnector>()
                                .imageResendProgress(
                                  entry.channelIndex,
                                  entry.imgId,
                                ),
                            onColor: metaColor,
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (entry.reactions.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 8,
                        right: 8,
                        bottom: 6,
                      ),
                      child: ReactionChips(
                        reactions: entry.reactions,
                        onTap: (_) =>
                            _showReactionsReport(_imageReactionList(entry)),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
    return GestureDetector(
      onLongPress: () => _showImageActions(entry),
      onSecondaryTap: () => _showImageActions(entry),
      child: bubble,
    );
  }

  void _showImageActions(ReceivedImageEntry entry) {
    final l10n = context.l10n;
    final readOnly = isRadioReadOnly(context.read<MeshCoreConnector>());
    final canSave = entry.state == ReceivedImageState.decoded;
    final autoRepair = context.read<AeicHdRepairService?>();
    showMeshSheet(
      context,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BottomSheetHeader(
                title: l10n.receivedImage_awaiting(
                  entry.bitstreamByteCount,
                  entry.totalChunks,
                ),
                subtitle: _imageSenderLabel(entry),
              ),
              if (aeicHdResumable(entry))
                ListTile(
                  leading: const Icon(Icons.download_outlined),
                  title: Text(l10n.aeicHd_askForRest),
                  subtitle: Text(l10n.aeicHd_askForRestHint),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _askForRest(entry);
                  },
                ),
              if (autoRepair?.autoResumeFor(entry.streamId) != null)
                ListTile(
                  leading: const Icon(Icons.stop_circle_outlined),
                  title: Text(l10n.aeicHd_autoStopTitle),
                  subtitle: Text(l10n.aeicHd_autoStopHint),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    autoRepair!.stopAutoResume(entry.streamId);
                  },
                ),
              // Can't react to your own photo
              if (!entry.isOutgoing)
                ListTile(
                  leading: const Icon(Icons.add_reaction_outlined),
                  title: Text(l10n.chat_addReaction),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _showImageEmojiPicker(entry);
                  },
                ),
              ListTile(
                leading: const Icon(Icons.copy),
                title: Text(l10n.common_copy),
                onTap: () {
                  Navigator.pop(sheetContext);
                  copyChatMessageText(context, _imageCopyText(entry));
                },
              ),
              if (canSave)
                ListTile(
                  leading: const Icon(Icons.save_alt),
                  title: Text(l10n.receivedImage_save),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _saveImage(entry);
                  },
                ),
              ListTile(
                leading: const Icon(Icons.info_outline),
                title: Text(l10n.receivedImage_packetInfo),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _showImagePacketInfo(entry);
                },
              ),
              const Divider(height: 1),
              ListTile(
                enabled: !readOnly,
                leading: Icon(
                  Icons.delete_outline,
                  color: readOnly ? null : Theme.of(context).colorScheme.error,
                ),
                title: Text(
                  l10n.common_delete,
                  style: TextStyle(
                    color: readOnly
                        ? null
                        : Theme.of(context).colorScheme.error,
                  ),
                ),
                onTap: () async {
                  Navigator.pop(sheetContext);
                  await context.read<ReceivedImageStore>().deleteImage(
                    entry.streamId,
                  );
                  if (!mounted) return;
                  showDismissibleSnackBar(
                    context,
                    content: Text(l10n.chat_messageDeleted),
                  );
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  void _showImageEmojiPicker(ReceivedImageEntry entry) {
    showMeshSheet(
      context,
      builder: (_) => EmojiPicker(
        // An image's reaction has no MeshCore One form.
        classicOnly: true,
        onEmojiSelected: (emoji) {
          final index = ReactionHelper.emojiToIndex(emoji);
          if (index == null) return; // Unknown emoji, skip
          context.read<MeshCoreConnector>().sendChannelMessage(
            widget.channel,
            ReactionHelper.encodeReaction(entry.reactionHash, index),
          );
        },
      ),
    );
  }

  /// [entry]'s reactions as [_showReactionsReport] lists them.
  static List<ReactionInfo> _imageReactionList(ReceivedImageEntry entry) => [
    for (final r in entry.reactions.entries)
      for (final who in r.value)
        ReactionInfo(
          targetHash: entry.reactionHash,
          emoji: r.key,
          hashType: HashType.ours,
          senderName: who,
        ),
  ];

  String _alertWordsMenuLabel(BuildContext context) {
    final count = AlertWordsService.instance
        .channelWords(widget.channel.muteKey)
        .length;
    return count == 0
        ? context.l10n.alertWords_title
        : context.l10n.alertWords_menuWithCount(count);
  }

  /// [name] with the alert-word chip after it, when [word] is set.
  static Widget _withAlertChip(String? word, Widget name) {
    if (word == null) return name;
    return Wrap(
      spacing: 6,
      runSpacing: 2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        name,
        AlertWordChip(word: word),
      ],
    );
  }

  /// What Copy puts on the clipboard: the text as shown (an OTP message's
  /// plaintext), with the `@[sender] ` reply prefix it was sent with.
  static String _copyText(ChannelMessage message) {
    final name = message.replyToSenderName;
    if (message.replyToMessageId != null && name != null && name.isNotEmpty) {
      return '@[$name] ${message.displayText}';
    }
    return message.displayText;
  }

  String _imageCopyText(ReceivedImageEntry entry) {
    final l10n = context.l10n;
    final lines = <String>[
      '${_imageSenderLabel(entry)} (${formatChatTime(context, entry.firstSeen)})',
      l10n.receivedImage_awaiting(entry.bitstreamByteCount, entry.totalChunks),
      if (entry.state == ReceivedImageState.decoded && entry.synthesized)
        l10n.receivedImage_shareCaption(entry.bitstreamByteCount),
    ];
    return lines.join('\n');
  }

  Future<void> _saveImage(ReceivedImageEntry entry) async {
    final l10n = context.l10n;
    final shareOrigin = shareOriginOf(context);
    final png = await context.read<ReceivedImageStore>().ensurePng(
      entry.streamId,
    );
    if (!mounted) return;
    final shareText = l10n.receivedImage_shareCaption(entry.bitstreamByteCount);
    if (png == null ||
        !await saveImagePng(
          png,
          entry,
          shareText: shareText,
          sharePositionOrigin: shareOrigin,
        )) {
      if (!mounted) return;
      showDismissibleSnackBar(
        context,
        content: Text(l10n.receivedImage_saveFailed),
      );
    }
  }

  void _showImagePacketInfo(ReceivedImageEntry entry) {
    final l10n = context.l10n;
    final decodeMs = entry.decodeMs;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        scrollable: true,
        title: Text(l10n.receivedImage_packetInfo),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(_imageSenderLabel(entry)),
            Text(formatChatTime(context, entry.firstSeen)),
            Text(
              l10n.receivedImage_awaiting(
                entry.bitstreamByteCount,
                entry.totalChunks,
              ),
            ),
            if (entry.recoveredWithParity)
              Text(l10n.receivedImage_parityRecovered),
            if (decodeMs != null) Text(l10n.receivedImage_decodeTime(decodeMs)),
            if (entry.chunkEchoes case final echoes?) ...[
              const SizedBox(height: 8),
              for (var i = 0; i < echoes.length; i++)
                Text(
                  i < entry.totalChunks
                      ? l10n.receivedImage_packetEchoes(i + 1, echoes[i])
                      : l10n.receivedImage_recoveryPacketEchoes(echoes[i]),
                ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.common_close),
          ),
        ],
      ),
    );
  }

  /// GRP_DATA carries no sender name — only the 2-byte public-key prefix the
  /// chunk header stamps — so resolve that against the contact list and fall
  /// back to the raw prefix only when nobody matches.
  ///
  /// Two bytes is 65,536 values, so a collision between two known contacts is
  /// possible. When it happens the sender is genuinely ambiguous and naming
  /// either one would be a guess, so the prefix is shown instead.
  String _imageSenderLabel(ReceivedImageEntry entry) {
    final hex = entry.senderPrefix.toRadixString(16).padLeft(4, '0');
    final connector = context.read<MeshCoreConnector>();
    if (entry.isOutgoing) {
      return connector.selfName ?? context.l10n.receivedImage_senderPrefix(hex);
    }
    // The name its app announced (AI sketch HD), when it did.
    String? announced;
    try {
      announced = context.read<ReceivedImageStore>().senderNameFor(entry);
    } on ProviderNotFoundException {
      announced = null;
    }
    if (announced != null && announced.isNotEmpty) return announced;
    // Else a node whose key starts with the prefix: contacts first, then
    // every node heard advertising; among several, the chat nodes (phones
    // and standalones send pictures, repeaters don't).
    bool matches(Contact c) => c.publicKeyHex.toLowerCase().startsWith(hex);
    for (final pool in [connector.contacts, connector.allContactsUnfiltered]) {
      final found = pool.where(matches).toList();
      if (found.length == 1) return found.single.name;
      final chats = found.where((c) => c.type == advTypeChat).toList();
      if (chats.length == 1) return chats.single.name;
    }
    return context.l10n.receivedImage_senderPrefix(hex);
  }

  Widget _buildAvatar(String senderName, double textScale, {double? size}) {
    return AvatarCircle(
      name: senderName,
      size: size ?? (32 * textScale).clamp(28.0, 56.0),
      photoKey: _photoKeyForSender(senderName),
    );
  }

  /// The public key of the chat contact named [senderName], when exactly one
  /// has that name: a channel message names its sender, not their key. Null
  /// when no photo is set for them, so the usual avatar shows.
  String? _photoKeyForSender(String senderName) {
    final photos = ContactPhotos.instance;
    if (!photos.supported) return null;
    final named = context
        .read<MeshCoreConnector>()
        .contacts
        .where((c) => c.type == advTypeChat && c.name == senderName)
        .toList();
    if (named.length != 1) return null;
    return named.single.publicKeyHex;
  }

  Widget _buildComposerReplyQuote(double textScale) {
    final message = _replyingToMessage!;
    final scheme = Theme.of(context).colorScheme;
    final replyRegion = message.region;
    return ChatComposerQuote(
      title: context.l10n.chat_replyingTo(message.senderName),
      content: _buildReplyContent(
        message.text,
        textScale,
        color: scheme.onSurfaceVariant,
        maxLines: 1,
        gifSize: 48,
      ),
      onDismiss: _cancelReply,
      dismissTooltip: context.l10n.chat_cancelReply,
      trailing: (replyRegion?.isNotEmpty ?? false)
          ? InkWell(
              borderRadius: BorderRadius.circular(MeshRadii.xs),
              onTap: () => setState(() => _useReplyRegion = !_useReplyRegion),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(
                  color: _useReplyRegion
                      ? scheme.primaryContainer
                      : scheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(MeshRadii.xs),
                  border: Border.all(
                    color: _useReplyRegion
                        ? scheme.primary
                        : scheme.outlineVariant,
                  ),
                ),
                child: Text(
                  context.l10n.channels_regionSetTo(replyRegion!),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style:
                      MeshTheme.mono(
                        fontSize: 12 * textScale,
                        color: _useReplyRegion
                            ? scheme.onPrimaryContainer
                            : scheme.onSurfaceVariant,
                      ).copyWith(
                        decoration: _useReplyRegion
                            ? null
                            : TextDecoration.lineThrough,
                      ),
                ),
              ),
            )
          : null,
    );
  }

  /// "Sending image — packet 2 of 3", above the composer.
  ///
  /// A per-chunk figure rather than a spinner because an image occupies the
  /// channel for seconds and the user needs to see it advancing.
  Widget _buildImageSendProgress(ColorScheme scheme) {
    final total = _imageSendTotal;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        border: Border(
          bottom: BorderSide(color: scheme.outlineVariant, width: 1),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.imageSend_sendingProgress(_imageSendSent, total),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: total == 0 ? null : _imageSendSent / total,
          ),
        ],
      ),
    );
  }

  /// The @ picker's names: who wrote in the messages on screen, newest
  /// first, then the rest of the stored history.
  List<String> _mentionNames() {
    final names = <String>{};
    final messages = context.read<MeshCoreConnector>().getChannelMessages(
      widget.channel,
    );
    for (final m in messages.reversed) {
      final name = m.senderName.trim();
      if (!m.isOutgoing && name.isNotEmpty) names.add(name);
    }
    names.addAll(_storedSenders);
    return names.toList();
  }

  /// The `@[name] ` prefix a reply prepends to the outgoing text.
  static String _replyPrefix(ChannelMessage replyTo) =>
      '@[${replyTo.senderName}] ';

  /// Compression is stored on this phone under the channel's storage ID, so
  /// it can change while the radio is offline, but not before the slot has
  /// one.
  Widget _buildCompressionSelector() {
    final slot = widget.channel.index;
    return Consumer2<MeshCoreConnector, AppSettingsService>(
      builder: (context, connector, settingsService, _) => ListenableBuilder(
        listenable: ChatCompressionStrip.instance,
        builder: (context, _) {
          // Hidden unless App Settings › Messaging turns it on, or this channel
          // already compresses.
          if (!ChatCompressionStrip.instance.showFor(
            connector.channelCompressionMode(slot),
          )) {
            return const SizedBox.shrink();
          }
          final hasStorageId = connector.channelIdForSlot(slot) != null;
          return ChatCompressionSelector(
            mode: connector.channelCompressionMode(slot),
            enabled: hasStorageId,
            disabledReason: hasStorageId
                ? null
                : context.l10n.chatCompression_noStorageId,
            profiles: settingsService.settings.cyr2latProfiles,
            profileId: connector.getChannelCyr2LatProfileId(slot),
            defaultProfileId: settingsService.settings.selectedCyr2latProfileId,
            onModeChanged: (mode) =>
                connector.setChannelCompressionMode(slot, mode),
            onProfileChanged: (id) =>
                connector.setChannelCyr2LatProfileId(slot, id),
          );
        },
      ),
    );
  }

  Widget _buildInputBar() {
    // Only the fields the composer depends on, so unrelated connector
    // notifications (adverts, other chats, radio stats) don't rebuild it.
    final (selfName, useEncoder, otpEnabled) = context
        .select<MeshCoreConnector, (String?, bool, bool)>(
          (c) => (
            c.selfName,
            c.isChannelSmazEnabled(widget.channel.index) ||
                c.isChannelCyr2LatEnabled(widget.channel.index),
            c.isChannelOtpEnabled(widget.channel.index),
          ),
        );
    final walkieAvailable = context.select<WalkieService, bool>(
      (w) => w.available,
    );
    final showIpfsAction = context.select<AppSettingsService, bool>(
      (s) => s.settings.uploadIpfsEndpoint.trim().isNotEmpty,
    );
    final replyTo = _replyingToMessage;
    final replyPrefixBytes = replyTo == null
        ? 0
        : utf8.encode(_replyPrefix(replyTo)).length;
    // OTP: chunked sends are DM-only (see sendChannelMessage) - a channel
    // pad is one shared-sequential counter every participant must agree on,
    // so the limit here is the single-packet OTP cap.
    final maxBytes = math.max(
      0,
      (otpEnabled
              ? OtpService.maxPlaintextBytesForChannel(selfName)
              : maxChannelMessageBytes(selfName)) -
          replyPrefixBytes,
    );
    final scheme = Theme.of(context).colorScheme;
    // Text typed here goes out as the caption of a photo or voice message.
    final caption = VoxCaptionInput(
      _textController,
      maxTextBytes: context.read<VoxVoiceService>().maxChannelTextBytes(
        widget.channel,
      ),
    );
    return ChatComposer(
      controller: _textController,
      focusNode: _textFieldFocusNode,
      maxBytes: maxBytes,
      encoder: useEncoder
          ? (text) => context
                .read<MeshCoreConnector>()
                .prepareChannelOutboundText(widget.channel.index, text)
          : null,
      onSend: _sendMessage,
      sendTooltip: context.l10n.chat_sendMessage,
      hintTarget: widget.channel.name.startsWith('#')
          ? widget.channel.name
          : '#${widget.channel.name}',
      counterTextBuilder: otpEnabled
          ? (used, max) => _otpComposeCounterText(
              context.read<MeshCoreConnector>(),
              used,
              max,
            )
          : null,
      counterColorBuilder: otpEnabled
          ? (used, max, defaultColor) =>
                _otpComposeCounterColor(context.read<MeshCoreConnector>(), used)
          : null,
      // On Public and #public these are dimmed and explain why, until
      // "Photos and voice on Public" is switched on (emergencies only).
      idleTrailing: !nexisSendMedia ? null : PublicMediaGuard(
        channel: widget.channel,
        icon: Icons.mic_none,
        visible: context.select<VoxVoiceService, bool>((v) => v.isAvailable),
        child: VoxMicButton(
          recipientLabel: widget.channel.name,
          caption: caption,
          onSend: (clip, text) => context
              .read<VoxVoiceService>()
              .sendClipToChannel(widget.channel, clip, caption: text),
        ),
      ),
      header: [
        // Type "@": everyone who has written here, narrowed as you type.
        MentionPicker(
          controller: _textController,
          names: _mentionNames,
          avatarBuilder: (name) => _buildAvatar(name, 1.0, size: 36),
        ),
        if (_imageSendTotal > 0) _buildImageSendProgress(scheme),
      ],
      replyPreview: replyTo == null
          ? null
          : Builder(
              builder: (context) {
                final textScale = context.select<ChatTextScaleService, double>(
                  (service) => service.scale,
                );
                return _buildComposerReplyQuote(textScale);
              },
            ),
      actionsBuilder: () {
        final connector = context.read<MeshCoreConnector>();
        // One menu for everything: the photo (Mesh photo, or an AI sketch
        // from its sheet) and the walkie-talkie first. The legacy "Send
        // low-res image over radio" entry is gone: AI sketches are in the
        // photo sheet, and AEIC images from other apps still show here.
        return [
          if (nexisSendMedia)
            ChatComposerAction(
              id: 'photo',
              icon: Icons.add_photo_alternate_outlined,
              label: context.l10n.chat_sendPhoto,
            ),
          if (nexisSendMedia && VoxVideoSource.isSupported &&
              context.read<VoxVoiceService>().videosAvailable)
            ChatComposerAction(
              id: 'video',
              icon: Icons.videocam_outlined,
              label: context.l10n.chat_sendVideo,
            ),
          if (nexisSendMedia && walkieAvailable)
            ChatComposerAction(
              id: 'walkie',
              icon: Icons.record_voice_over_outlined,
              label: context.l10n.walkie_title,
            ),
          if (nexisSendMedia)
            ChatComposerAction(
              id: 'gif',
              icon: Icons.gif_box,
              label: context.l10n.chat_sendGif,
            ),
          if (nexisSendMedia && showIpfsAction)
            ChatComposerAction(
              id: 'ipfs-image',
              icon: Icons.cloud_upload_outlined,
              label: context.l10n.chat_sendImageIpfs,
            ),
          if (hasShareableLocation(
            connector.selfLatitude,
            connector.selfLongitude,
          ))
            ChatComposerAction(
              id: 'send-my-location',
              icon: Icons.my_location,
              label: context.l10n.chat_shareMyLocation,
            ),
          ChatComposerAction(
            id: 'share-contact',
            icon: Icons.person_add_alt,
            label: context.l10n.contactShare_shareAction,
          ),
          if (nexisGames)
            ChatComposerAction(
              id: 'games',
              icon: Icons.sports_esports_outlined,
              label: chessMenuLabel(context, widget.channel),
            ),
        ];
      },
      onAction: (action) {
        if (!mounted) return;
        // On Public and #public photos and voice stay off (and say why)
        // until "Photos and voice on Public" is switched on.
        final mediaOff =
            MediaLockdown.isPublicMediaChannel(widget.channel) &&
            !MediaLockdown.publicAllowed.value;
        switch (action) {
          case 'photo' when mediaOff:
          case 'video' when mediaOff:
          case 'walkie' when mediaOff:
            showPublicMediaOff(context);
          case 'photo':
            showVoxImagePicker(
              context,
              recipientLabel: widget.channel.name,
              caption: caption,
              onSend: (image, text) => context
                  .read<VoxVoiceService>()
                  .sendImageToChannel(widget.channel, image, caption: text),
            );
          case 'video':
            showVoxVideoPicker(
              context,
              recipientLabel: widget.channel.name,
              caption: caption,
              onSend: (video, text) => context
                  .read<VoxVoiceService>()
                  .sendVideoToChannel(widget.channel, video, caption: text),
            );
          case 'walkie':
            showWalkieSheet(context, widget.channel);
          case 'gif':
            showChatGifPicker(context, _textController);
          case 'ipfs-image':
            _sendImageViaIpfs();
          case 'send-my-location':
            _shareMyLocation(context.read<MeshCoreConnector>());
          case 'share-contact':
            showShareContactSheet(
              context,
              _textController,
              focusNode: _textFieldFocusNode,
            );
          case 'games':
            showChessGamesSheet(context, widget.channel);
        }
      },
    );
  }

  /// Shares the radio's own position as a map marker on this channel. It is
  /// not a reply, so any reply in progress stays open for the next message;
  /// it shares the text send guard and cooldown.
  Future<void> _shareMyLocation(MeshCoreConnector connector) async {
    if (!ensureRadioConnected(context)) return;
    return shareMyLocationMarker(
      context: context,
      connector: connector,
      guard: _sendGuard,
      logTag: 'ChannelChat',
      send: (markerText) =>
          connector.sendChannelMessage(widget.channel, markerText),
    );
  }

  Future<void> _sendMessage() {
    return _sendGuard.runExclusive(_sendMessageInner);
  }

  /// Sends one of your messages to the channel again, as it went the first
  /// time (its reply mention included; an OTP message is encrypted again
  /// from its plaintext). A failed one is taken out first, as a DM's retry
  /// does, so it isn't shown twice.
  Future<void> _editMessage(ChannelMessage message) async {
    final connector = context.read<MeshCoreConnector>();
    final newText = await showEditMessageDialog(
      context,
      text: message.text,
      check: (draft) => connector.checkChannelEdit(message, draft),
    );
    if (newText == null || !mounted) return;
    if (!ensureRadioConnected(context)) return;
    var sent = false;
    try {
      sent = await connector.editChannelMessage(
        widget.channel,
        message,
        newText,
      );
    } catch (_) {
      sent = false;
    }
    if (!sent && mounted) {
      showDismissibleSnackBar(
        context,
        content: Text(context.l10n.chat_editFailed),
      );
    }
  }

  Future<void> _resendMessage(ChannelMessage message) {
    return _sendGuard.runExclusive(() async {
      if (!ensureRadioConnected(context)) return;
      if (!_sendGuard.checkCooldown(context)) return;
      final connector = context.read<MeshCoreConnector>();
      final text = message.otpPlaintext ?? message.text;
      if (text.trim().isEmpty) return;
      if (message.status == ChannelMessageStatus.failed) {
        await connector.deleteChannelMessage(message);
        if (!mounted) return;
      }
      await connector.sendChannelMessage(
        widget.channel,
        text,
        region: message.region,
      );
    });
  }

  Future<void> _sendMessageInner() async {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    // Capture the reply target now; the user may change it while the
    // outgoing translation runs.
    final replyTo = _replyingToMessage;
    final replyRegion = _useReplyRegion ? replyTo?.region : null;

    // Before anything clears the text box: offline the draft must stay.
    if (!ensureRadioConnected(context)) return;
    if (!_sendGuard.checkCooldown(context)) return;

    final connector = context.read<MeshCoreConnector>();
    final translation = await translateOutgoingText(context, text);
    if (translation == null || !mounted) return;
    // The link can drop while the translation runs.
    if (!ensureRadioConnected(context)) return;

    String messageText = translation.text;
    if (replyTo != null) {
      messageText = '${_replyPrefix(replyTo)}$messageText';
    }

    final otpEnabled = connector.isChannelOtpEnabled(widget.channel.index);

    if (otpEnabled) {
      // Chunked OTP sends are DM-only - see the note on _buildInputBar's
      // maxBytes above. A channel message over one packet's worth of
      // plaintext is refused outright rather than split.
      final maxPlainBytes = OtpService.maxPlaintextBytesForChannel(
        connector.selfName,
      );
      if (OtpService.plaintextByteLength(messageText) > maxPlainBytes) {
        showDismissibleSnackBar(
          context,
          content: Text(context.l10n.chat_messageTooLong(maxPlainBytes)),
        );
        return;
      }
      // Skip Cyr2Lat — it would transliterate the plaintext that's about
      // to be encrypted, corrupting what the recipient decrypts to.
    } else {
      final maxBytes = maxChannelMessageBytes(connector.selfName);
      final outboundText = connector.prepareChannelOutboundText(
        widget.channel.index,
        messageText,
      );
      if (utf8.encode(outboundText).length > maxBytes) {
        showDismissibleSnackBar(
          context,
          content: Text(context.l10n.chat_messageTooLong(maxBytes)),
        );
        return;
      }

      // When messageText is transformed with cyr2lat, it (generally) hasn't visual differences,
      // but we getting messages doubles in chat screen (source text and transformed).
      // To prevent, we'll perform transform of source before pass to main sender logic.
      // We can pass whole text, senderName will be kept intact
      if (connector.isChannelCyr2LatEnabled(widget.channel.index)) {
        messageText = Cyr2Lat.encode(messageText);
      }
      // end transform
    }

    // Keep anything the user typed or a new reply picked during translation.
    if (_textController.text.trim() == text) {
      _textController.clear();
    }
    if (identical(_replyingToMessage, replyTo)) {
      _cancelReply();
    }
    _textFieldFocusNode.requestFocus();
    connector.sendChannelMessage(
      widget.channel,
      messageText,
      originalText: translation.originalText,
      translatedLanguageCode: translation.languageCode,
      translationModelId: translation.modelId,
      region: replyRegion,
      replyTo: replyTo,
    );
    // Only a dispatched send starts the cooldown.
    _sendGuard.markDispatched();
  }

  /// Who got one of my messages: repeaters and teammates on a map.
  void _showReach(ChannelMessage message) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) =>
            MessageReachScreen(message: message, channel: widget.channel),
      ),
    );
  }

  void _showMessagePathInfo(ChannelMessage message) {
    final env = VoxVoiceEnvelope.tryParse(message.displayText);
    final shown = env == null ? message : _mediaPathView(message, env);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ChannelMessagePathScreen(message: shown, channelMessage: true),
      ),
    );
  }

  /// [message] with the path its clip's or photo's media packets took instead
  /// of the announcing text's: MediaMesh's when they came over radio2, else
  /// the main mesh's or an untagged radio's, the others as path variants. The
  /// message as it is when it's ours or no media packet has arrived yet.
  ChannelMessage _mediaPathView(ChannelMessage message, VoxVoiceEnvelope env) {
    if (message.isOutgoing) return message;
    final VoxVoiceService voice;
    try {
      voice = context.read<VoxVoiceService>();
    } on ProviderNotFoundException {
      return message;
    }
    final paths = voice.stateFor(env).viaPaths;
    if (paths == null || paths.isEmpty) return message;
    Uint8List bytesOf(VoxRxPath p) =>
        Uint8List.fromList([for (final h in p.hops) ...h]);
    final ordered = paths.ordered;
    final best = ordered.first.value;
    return message.copyWith(
      pathBytes: bytesOf(best),
      pathHashWidth: best.hashWidth,
      pathLength: best.hopCount,
      pathVariants: [for (final e in ordered.skip(1)) bytesOf(e.value)],
      repeats: const [],
    );
  }

  void _showMessageActions(ChannelMessage message) {
    final readOnly = isRadioReadOnly(context.read<MeshCoreConnector>());
    final translationService = context.read<TranslationService>();
    final canTranslateMessage =
        translationService.canTranslateIncoming(
          text: message.text,
          isCli: false,
          isOutgoing: message.isOutgoing,
        ) &&
        (message.translatedText?.trim().isEmpty ?? true);
    // Filter actions apply to incoming messages in a channel the filter
    // covers; structured payloads (GIFs, markers) are never filtered.
    final filter = _messageFilter;
    final showFilterActions =
        !message.isOutgoing &&
        filter != null &&
        filter.isChannelFiltered(_messageFilterChannelId) &&
        (message.isFiltered ||
            !MessageFilterText.isStructuredPayload(message.text));

    showMeshSheet(
      context,
      builder: (sheetContext) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              messageSheetHeader(
                context,
                text: message.displayText,
                sender: message.senderName.isNotEmpty
                    ? message.senderName
                    : null,
              ),
              ListTile(
                enabled: !readOnly,
                leading: const Icon(Icons.reply),
                title: Text(context.l10n.chat_reply),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _setReplyingTo(message);
                },
              ),
              // Send it again: a failed one is replaced, a sent one is sent
              // once more (a channel has no delivery receipt to go by).
              if (message.isOutgoing)
                ListTile(
                  enabled: !readOnly,
                  leading: const Icon(Icons.refresh),
                  title: Text(context.l10n.chat_resend),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    unawaited(_resendMessage(message));
                  },
                ),
              if (context.read<MeshCoreConnector>().canEditChannelMessage(
                message,
              ))
                ListTile(
                  enabled: !readOnly,
                  leading: const Icon(Icons.edit_outlined),
                  title: Text(context.l10n.chat_edit),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    unawaited(_editMessage(message));
                  },
                ),
              if (message.isOutgoing)
                ListTile(
                  leading: const Icon(Icons.wifi_tethering),
                  title: Text(context.l10n.reach_action),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _showReach(message);
                  },
                ),
              // Can't react to your own messages
              if (!message.isOutgoing)
                ListTile(
                  enabled: !readOnly,
                  leading: const Icon(Icons.add_reaction_outlined),
                  title: Text(context.l10n.chat_addReaction),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _showEmojiPicker(message);
                  },
                ),
              ListTile(
                leading: const Icon(Icons.copy),
                title: Text(context.l10n.common_copy),
                onTap: () {
                  Navigator.pop(sheetContext);
                  copyChatMessageText(context, _copyText(message));
                },
              ),
              ListTile(
                leading: const Icon(Icons.checklist),
                title: Text(context.l10n.chat_selectMessages),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _toggleSelected(message);
                },
              ),
              ListTile(
                leading: const Icon(Icons.route),
                title: Text(context.l10n.chat_path),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _showMessagePathInfo(message);
                },
              ),
              if (message.pathBytes.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.map_outlined),
                  title: Text(context.l10n.chat_viewPathOnMap),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChannelMessagePathMapScreen(
                          message: message,
                          channelMessage: true,
                        ),
                      ),
                    );
                  },
                ),
              if (canTranslateMessage)
                ListTile(
                  leading: const Icon(Icons.translate),
                  title: Text(context.l10n.translation_translateMessage),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    unawaited(
                      context.read<MeshCoreConnector>().translateChannelMessage(
                        widget.channel.index,
                        message,
                        manualTranslation: true,
                      ),
                    );
                  },
                ),
              if (!message.isOutgoing)
                ListTile(
                  leading: const Icon(Icons.mark_chat_unread_outlined),
                  title: Text(context.l10n.chat_markAsUnread),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _markAsUnread(message);
                  },
                ),
              ListTile(
                leading: Icon(
                  message.isBookmarked
                      ? Icons.bookmark_remove_outlined
                      : Icons.bookmark_add_outlined,
                ),
                title: Text(
                  message.isBookmarked
                      ? context.l10n.chat_removeBookmark
                      : context.l10n.chat_bookmark,
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  final bookmark = BookmarkedMessage.fromChannel(
                    message: message,
                    channelId:
                        widget.channel.storageId ??
                        'slot:${widget.channel.index}',
                    channelName: widget.channel.name,
                    senderName: message.isOutgoing
                        ? (context.read<MeshCoreConnector>().selfName ??
                              context.l10n.chat_me)
                        : message.senderName,
                  );
                  unawaited(
                    context.read<MeshCoreConnector>().setBookmarkedMessage(
                      bookmark,
                      isBookmarked: !message.isBookmarked,
                    ),
                  );
                },
              ),
              if (showFilterActions) ...[
                const Divider(height: 1),
                if (message.isFiltered)
                  ListTile(
                    enabled: !readOnly,
                    leading: const Icon(Icons.visibility_outlined),
                    title: Text(context.l10n.messageFilter_notSpam),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _markNotSpam(message);
                    },
                  )
                else
                  ListTile(
                    enabled: !readOnly,
                    leading: const Icon(Icons.visibility_off_outlined),
                    title: Text(context.l10n.messageFilter_markSpam),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _markSpam(message);
                    },
                  ),
                if (message.senderName.trim().isNotEmpty)
                  ListTile(
                    leading: const Icon(Icons.person_off_outlined),
                    title: Text(context.l10n.messageFilter_filterSender),
                    onTap: () {
                      Navigator.pop(sheetContext);
                      _filterSender(message.senderName);
                    },
                  ),
                ListTile(
                  leading: const Icon(Icons.filter_alt_outlined),
                  title: Text(context.l10n.messageFilter_filterLikeThis),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _filterMessagesLike(message);
                  },
                ),
              ],
              const Divider(height: 1),
              ListTile(
                enabled: !readOnly,
                leading: Icon(
                  Icons.delete_outline,
                  color: readOnly ? null : Theme.of(context).colorScheme.error,
                ),
                title: Text(
                  context.l10n.common_delete,
                  style: TextStyle(
                    color: readOnly
                        ? null
                        : Theme.of(context).colorScheme.error,
                  ),
                ),
                onTap: () async {
                  Navigator.pop(sheetContext);
                  await _deleteMessage(message);
                },
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  // ---- bulk selection -------------------------------------------------------

  void _toggleSelected(ChannelMessage message) {
    HapticFeedback.selectionClick();
    setState(() {
      if (!_selectedIds.remove(message.messageId)) {
        _selectedIds.add(message.messageId);
      }
    });
  }

  void _clearSelection() => setState(_selectedIds.clear);

  /// Selected messages still in the transcript, oldest first.
  List<ChannelMessage> _selectedMessages() {
    final messages = context.read<MeshCoreConnector>().getChannelMessages(
      widget.channel,
    );
    return [
      for (final m in messages)
        if (_selectedIds.contains(m.messageId)) m,
    ];
  }

  /// Messages the user can currently see (filtered ones only once revealed).
  List<ChannelMessage> _visibleMessages() {
    final messages = context.read<MeshCoreConnector>().getChannelMessages(
      widget.channel,
    );
    final filterActive = _transcriptLayout?.filterActive ?? true;
    return [
      for (final m in messages)
        if ((!_showBookmarkedOnly || m.isBookmarked) &&
            !(filterActive &&
                m.isFiltered &&
                !_revealedFilteredIds.contains(m.messageId)))
          m,
    ];
  }

  bool _canMarkSpam(ChannelMessage m) =>
      !m.isOutgoing &&
      !m.isFiltered &&
      !MessageFilterText.isStructuredPayload(m.text);

  Widget _buildSelectableRow(ChannelMessage message, Widget messageBody) {
    final scheme = Theme.of(context).colorScheme;
    final selected = _selectedIds.contains(message.messageId);
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected
            ? scheme.primary.withValues(alpha: 0.16)
            : Colors.transparent,
        child: InkWell(
          onTap: () => _toggleSelected(message),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 3, horizontal: 8),
            child: Row(
              children: [
                Icon(
                  selected ? Icons.check_circle : Icons.radio_button_unchecked,
                  size: 28,
                  color: selected ? scheme.primary : scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 8),
                // Links, reply previews and reactions inside the bubble must
                // not react while picking messages.
                Expanded(child: AbsorbPointer(child: messageBody)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildSelectionAppBar(BuildContext context) {
    final l10n = context.l10n;
    final selected = _selectedMessages();
    final filter = _messageFilter;
    // Offline the stored conversation is read-only: no delete or spam marks.
    final readOnly = context.radioReadOnly;
    final filterCoversChannel =
        !readOnly &&
        filter != null &&
        filter.isChannelFiltered(_messageFilterChannelId);
    final spamCandidates = filterCoversChannel
        ? selected.where(_canMarkSpam).toList()
        : const <ChannelMessage>[];
    final notSpamCandidates = filterCoversChannel
        ? selected.where((m) => m.isFiltered).toList()
        : const <ChannelMessage>[];
    return AppBar(
      leading: IconButton(
        tooltip: l10n.chat_clearSelection,
        icon: const Icon(Icons.close),
        onPressed: _clearSelection,
      ),
      title: Text(l10n.chat_selectedCount(selected.length)),
      actions: [
        if (spamCandidates.isNotEmpty)
          IconButton(
            tooltip: l10n.messageFilter_markSpam,
            icon: const Icon(Icons.visibility_off_outlined),
            onPressed: () => _bulkMarkSpam(spamCandidates),
          ),
        if (notSpamCandidates.isNotEmpty)
          IconButton(
            tooltip: l10n.messageFilter_notSpam,
            icon: const Icon(Icons.visibility_outlined),
            onPressed: () => _bulkMarkNotSpam(notSpamCandidates),
          ),
        IconButton(
          tooltip: l10n.common_delete,
          icon: const Icon(Icons.delete_outline),
          onPressed: selected.isEmpty || readOnly
              ? null
              : () => _bulkDelete(selected),
        ),
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert),
          onSelected: (value) {
            switch (value) {
              case 'select_all':
                setState(() {
                  _selectedIds.addAll(
                    _visibleMessages().map((m) => m.messageId),
                  );
                });
              case 'copy':
                _bulkCopy(selected);
            }
          },
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'select_all',
              child: ListTile(
                leading: const Icon(Icons.select_all),
                title: Text(l10n.chat_selectAll),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            PopupMenuItem(
              value: 'copy',
              child: ListTile(
                leading: const Icon(Icons.copy),
                title: Text(l10n.common_copy),
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _bulkMarkSpam(List<ChannelMessage> messages) async {
    final connector = context.read<MeshCoreConnector>();
    final text = context.l10n.messageFilter_markedSpamCount(messages.length);
    setState(() {
      _selectedIds.clear();
      _revealedFilteredIds.removeAll(messages.map((m) => m.messageId));
      _revealVersion++;
    });
    await connector.markChannelMessagesSpam([
      for (final m in messages) (widget.channel, m),
    ]);
    if (!mounted) return;
    showDismissibleSnackBar(context, content: Text(text));
  }

  Future<void> _bulkMarkNotSpam(List<ChannelMessage> messages) async {
    final connector = context.read<MeshCoreConnector>();
    final text = context.l10n.messageFilter_markedNotSpamCount(messages.length);
    setState(() {
      _selectedIds.clear();
      _revealedFilteredIds.removeAll(messages.map((m) => m.messageId));
      _revealVersion++;
    });
    await connector.markChannelMessagesNotSpam([
      for (final m in messages) (widget.channel, m),
    ]);
    if (!mounted) return;
    showDismissibleSnackBar(context, content: Text(text));
  }

  Future<void> _bulkDelete(List<ChannelMessage> messages) async {
    final connector = context.read<MeshCoreConnector>();
    final confirmed = await confirmBulkDelete(context, messages.length);
    if (!confirmed || !mounted) return;
    setState(_selectedIds.clear);
    final removed = await connector.deleteChannelMessages(messages);
    if (!mounted || removed == 0) return;
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.chat_messagesDeleted(removed)),
    );
  }

  void _bulkCopy(List<ChannelMessage> messages) {
    final text = messages
        .map(
          (m) => m.senderName.isEmpty || m.isOutgoing
              ? m.fullText
              : '${m.senderName}: ${m.fullText}',
        )
        .join('\n');
    setState(_selectedIds.clear);
    copyChatMessageText(context, text);
  }

  // ---- message filter -------------------------------------------------------

  /// The message filter, or null when it is not registered (screen tests).
  MessageFilterService? get _messageFilter {
    try {
      return context.read<MessageFilterService>();
    } on ProviderNotFoundException {
      return null;
    }
  }

  String get _messageFilterChannelId =>
      MeshCoreConnector.messageFilterChannelId(widget.channel);

  void _setRevealed(Iterable<String> ids, {required bool revealed}) {
    setState(() {
      if (revealed) {
        _revealedFilteredIds.addAll(ids);
      } else {
        _revealedFilteredIds.removeAll(ids);
      }
      _revealVersion++;
    });
  }

  /// "Hide" on a revealed message collapses its whole run back into one
  /// ghost row, not just that message.
  void _hideFilteredMessage(ChannelMessage message) {
    final layout = _transcriptLayout;
    final messages = context.read<MeshCoreConnector>().getChannelMessages(
      widget.channel,
    );
    final ids = layout == null
        ? [message.messageId]
        : layout.revealedRunIdsFor(message.messageId, messages);
    _setRevealed(ids, revealed: false);
  }

  Future<void> _markSpam(ChannelMessage message) async {
    final connector = context.read<MeshCoreConnector>();
    // Collapse it straight away, even if it had been revealed before.
    _setRevealed([message.messageId], revealed: false);
    await connector.markChannelMessageSpam(widget.channel, message);
    if (!mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.messageFilter_markedSpam),
    );
  }

  Future<void> _markNotSpam(ChannelMessage message) async {
    final connector = context.read<MeshCoreConnector>();
    _setRevealed([message.messageId], revealed: false);
    await connector.markChannelMessageNotSpam(widget.channel, message);
    if (!mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.messageFilter_markedNotSpam),
    );
  }

  Future<void> _filterSender(String senderName) async {
    final filter = _messageFilter;
    if (filter == null) return;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.messageFilter_filterSender),
        content: Text(
          dialogContext.l10n.messageFilter_filterSenderConfirm(senderName),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(dialogContext.l10n.common_cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(dialogContext.l10n.messageFilter_filterSender),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await filter.addRule(
      FilterRule(
        id: MessageFilterService.newRuleId(),
        pattern: senderName,
        field: FilterRuleField.sender,
        match: FilterRuleMatch.exact,
      ),
    );
    if (!mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.messageFilter_ruleSaved),
    );
  }

  Future<void> _filterMessagesLike(ChannelMessage message) async {
    final filter = _messageFilter;
    if (filter == null) return;
    final rule = await showFilterRuleDialog(
      context,
      initialPattern: message.text,
      initialField: FilterRuleField.text,
    );
    if (rule == null) return;
    await filter.addRule(rule);
    if (!mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.messageFilter_ruleSaved),
    );
  }

  Future<void> _toggleChannelFiltering() async {
    final filter = _messageFilter;
    if (filter == null) return;
    final channelId = _messageFilterChannelId;
    await filter.setChannelExcluded(
      channelId,
      filter.isChannelFiltered(channelId),
    );
  }

  /// One entry for a run of hidden messages (newest first): a ghost header
  /// that animates the run's messages open and closed underneath it. Opening
  /// lasts for this visit to the chat.
  Widget _buildFilteredGhost(
    List<ChannelMessage> run,
    double textScale, {
    required bool expanded,
    required bool urlImagesEnabled,
  }) {
    final newest = run.first;
    return FilteredMessageRun(
      count: run.length,
      expanded: expanded,
      buildMessages: (context) => [
        for (final message in run.reversed)
          _buildMessageBubble(
            message,
            textScale,
            urlImagesEnabled,
            showFilterBanner: true,
          ),
      ],
      reason: messageFilterReasonLabel(
        context.l10n,
        newest.filterReason,
        newest.filterDetail,
      ),
      textScale: textScale,
      onToggle: () =>
          _setRevealed([for (final m in run) m.messageId], revealed: !expanded),
    );
  }

  void _showEmojiPicker(ChannelMessage message) {
    showMeshSheet(
      context,
      builder: (context) => EmojiPicker(
        onEmojiSelected: (emoji) {
          _sendReaction(message, emoji);
        },
      ),
    );
  }

  void _sendReaction(ChannelMessage message, String emoji) {
    if (!ensureRadioConnected(context)) return;
    final connector = context.read<MeshCoreConnector>();
    final emojiIndex = ReactionHelper.emojiToIndex(emoji);
    if (emojiIndex == null) {
      // Outside the classic set: MeshCore One's format carries any emoji.
      connector.sendChannelMessage(
        widget.channel,
        ReactionHelper.encodeReactionMC1(
          emoji: emoji,
          timestampSecs: message.timestamp.millisecondsSinceEpoch ~/ 1000,
          text: message.sentText,
          senderName: message.senderName,
        ),
      );
      return;
    }
    final hash = message.computeReactionHash();
    final reactionText = ReactionHelper.encodeReaction(hash, emojiIndex);
    connector.sendChannelMessage(widget.channel, reactionText);
  }

  Future<void> _confirmClearChat() async {
    final confirmed = await confirmClearChat(
      context,
      message: context.l10n.channels_clearChatConfirm,
    );
    if (confirmed) {
      if (!mounted || !ensureRadioConnected(context)) return;
      context.read<MeshCoreConnector>().clearMessagesForChannel(
        widget.channel.index,
      );
      final channelId = widget.channel.storageId;
      if (channelId == null) return;
      try {
        await context.read<ReceivedImageStore>().deleteImagesForChannelId(
          channelId,
        );
      } on ProviderNotFoundException {
        return;
      }
    }
  }

  Future<void> _deleteMessage(ChannelMessage message) async {
    if (!ensureRadioConnected(context)) return;
    await context.read<MeshCoreConnector>().deleteChannelMessage(message);
    if (!mounted) return;
    showDismissibleSnackBar(
      context,
      content: Text(context.l10n.chat_messageDeleted),
    );
  }

  String _formatPathPrefixes(Uint8List pathBytes, int pathHashByteWidth) {
    return PathHelper.splitPathBytes(
      pathBytes,
      pathHashByteWidth,
    ).map(PathHelper.formatHopHex).join(',');
  }

  int? _displayHopCount(
    Uint8List pathBytes,
    int pathHashByteWidth,
    int? fallbackPathLength,
  ) {
    if ((fallbackPathLength ?? -1) < 0) return null;
    if (pathBytes.isEmpty) return fallbackPathLength;
    return PathHelper.splitPathBytes(pathBytes, pathHashByteWidth).length;
  }

  String _displayRegion(String region) {
    return region.startsWith('#') ? region.substring(1) : region;
  }

  Future<void> openRegionSelectDialog(Channel channel) async {
    // The AppBar subtitle reads the region from the connector inside a
    // Consumer, so setChannelRegion's notifyListeners refreshes it directly —
    // no post-dialog setState needed.
    await showDialog(
      context: context,
      builder: (BuildContext context) => _RegionSelectDialog(channel: channel),
    );
  }
}

class _RegionSelectDialog extends StatefulWidget {
  final Channel channel;

  const _RegionSelectDialog({required this.channel});

  @override
  State<_RegionSelectDialog> createState() => _RegionSelectDialogState();
}

class _RegionSelectDialogState extends State<_RegionSelectDialog> {
  final RegionStore regionStore = RegionStore();

  bool _canForceUnscoped(BuildContext context) =>
      context.read<MeshCoreConnector>().supportsExplicitUnscopedFlood;

  bool _hasOwnAssignment(BuildContext context) {
    final connector = context.read<MeshCoreConnector>();
    final index = widget.channel.index;
    return connector.hasChannelRegion(index) ||
        connector.isChannelExplicitlyUnscoped(index);
  }

  /// On firmware that cannot force an unscoped flood, explain that floods
  /// without a region still use the radio's default region.
  List<Widget> _buildRadioDefaultNote(BuildContext context) {
    final connector = context.read<MeshCoreConnector>();
    final radioDefault = connector.defaultFloodScopeName;
    if (radioDefault == null || connector.supportsExplicitUnscopedFlood) {
      return const [];
    }
    return [
      const SizedBox(height: 8),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Text(
          context.l10n.channels_regionRadioDefaultApplies(radioDefault),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    ];
  }

  Widget _buildUnscopedTile(BuildContext context) {
    final connector = context.read<MeshCoreConnector>();
    final selected = connector.isChannelExplicitlyUnscoped(
      widget.channel.index,
    );
    final primary = Theme.of(context).colorScheme.primary;
    return ListTile(
      leading: Icon(Icons.public_off, color: selected ? primary : null),
      title: Text(context.l10n.settings_regionNoRegion),
      trailing: selected ? Icon(Icons.check, color: primary) : null,
      tileColor: selected ? primary.withValues(alpha: 0.16) : null,
      onTap: () {
        // Tapping the already-selected option clears it back to the default.
        connector.setChannelRegion(
          widget.channel.index,
          selected ? '' : kUnscopedRegion,
        );
        Navigator.pop(context);
      },
    );
  }

  List<Region> regions = [];
  int selectedIndex = -1;

  @override
  void initState() {
    super.initState();
    loadRegions();
  }

  void loadRegions() {
    setState(() {
      regions = regionStore.loadRegions();
      final channelRegion = context.read<MeshCoreConnector>().getChannelRegion(
        widget.channel.index,
      );
      selectedIndex = regions.indexOf(channelRegion);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AppBar(
              backgroundColor: Colors.transparent,
              title: Text(context.l10n.channels_regionSelect_Title),
              centerTitle: true,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                context.l10n.channels_regionSelectExplanation,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            ..._buildRadioDefaultNote(context),
            const SizedBox(height: 8),
            if (_canForceUnscoped(context)) _buildUnscopedTile(context),
            if (regions.isEmpty)
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(context.l10n.channels_regionEmpty),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: regions.length,
                  itemBuilder: (context, index) {
                    final selected = selectedIndex == index;
                    final primary = Theme.of(context).colorScheme.primary;
                    return ListTile(
                      leading: Icon(
                        Icons.landscape,
                        color: selected ? primary : null,
                      ),
                      title: Text(regions[index]),
                      trailing: selected
                          ? Icon(Icons.check, color: primary)
                          : null,
                      tileColor: selected
                          ? primary.withValues(alpha: 0.16)
                          : null,
                      onTap: () {
                        // Tapping the already-selected region clears it.
                        context.read<MeshCoreConnector>().setChannelRegion(
                          widget.channel.index,
                          selected ? '' : regions[index],
                        );
                        Navigator.pop(context);
                      },
                    );
                  },
                ),
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: !_hasOwnAssignment(context)
                      ? null
                      : () {
                          context.read<MeshCoreConnector>().setChannelRegion(
                            widget.channel.index,
                            '',
                          );
                          Navigator.pop(context);
                        },
                  child: Text(context.l10n.common_clear),
                ),
                TextButton(
                  onPressed: () async {
                    await pushRegionManagementScreen(context);
                    if (!mounted) return;
                    loadRegions();
                  },
                  child: Text(context.l10n.channels_manageRegions),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SwipeReplyBubble extends StatefulWidget {
  final double maxSwipeOffset;
  final double replySwipeThreshold;
  final VoidCallback onReplyTriggered;
  final Widget Function({required bool isStart}) hintBuilder;
  final Widget child;

  const _SwipeReplyBubble({
    required this.maxSwipeOffset,
    required this.replySwipeThreshold,
    required this.onReplyTriggered,
    required this.hintBuilder,
    required this.child,
  });

  @override
  State<_SwipeReplyBubble> createState() => _SwipeReplyBubbleState();
}

class _SwipeReplyBubbleState extends State<_SwipeReplyBubble> {
  Offset? _swipeStartPosition;
  double _swipeOffset = 0;
  double _maxSwipeDistance = 0;
  int? _swipePointerId;
  bool _swipeLockedToHorizontal = false;
  bool _isRtl = false;

  void _handleSwipeStart(Offset position) {
    _swipeStartPosition = position;
    _maxSwipeDistance = 0;
    if (_swipeOffset != 0) {
      setState(() => _swipeOffset = 0);
    }
  }

  void _handleSwipePointerDown(PointerDownEvent event) {
    _swipePointerId = event.pointer;
    _swipeLockedToHorizontal = false;
    _handleSwipeStart(event.position);
  }

  void _handleSwipePointerMove(PointerMoveEvent event) {
    if (_swipePointerId != event.pointer || _swipeStartPosition == null) {
      return;
    }

    final rawDx = event.position.dx - _swipeStartPosition!.dx;
    final dy = (event.position.dy - _swipeStartPosition!.dy).abs();
    // In LTR swipe left (rawDx < 0) triggers reply; in RTL swipe right (rawDx > 0).
    final signedDx = _isRtl ? rawDx : -rawDx;

    const axisLockThreshold = 12.0;
    if (!_swipeLockedToHorizontal) {
      // A gesture that moves vertically first is a scroll: give it up for
      // the rest of this pointer so a diagonal thumb drift while scrolling
      // cannot trigger a reply.
      if (dy >= axisLockThreshold && dy >= signedDx.abs()) {
        _resetSwipe();
        return;
      }
      // Lock only for a clearly horizontal drag.
      if (signedDx < axisLockThreshold || signedDx < dy * 2) {
        return;
      }
      _swipeLockedToHorizontal = true;
    } else if (dy > math.max(48.0, signedDx)) {
      // The finger wandered off vertically (list scrolled under it).
      _resetSwipe();
      return;
    }

    _handleSwipeUpdate(event.position);
  }

  void _handleSwipeUpdate(Offset position) {
    if (_swipeStartPosition == null) return;

    final rawDx = position.dx - _swipeStartPosition!.dx;
    final signedDx = _isRtl ? rawDx : -rawDx;
    if (signedDx <= 0) return;

    if (signedDx < 6) return;

    if (signedDx > _maxSwipeDistance) {
      _maxSwipeDistance = signedDx;
    }

    final double clamped = signedDx.clamp(0.0, widget.maxSwipeOffset);
    final adjusted = _applySwipeResistance(clamped, widget.maxSwipeOffset);
    // Translate in the gesture direction: negative for LTR (left), positive for RTL (right).
    final translationOffset = _isRtl ? adjusted : -adjusted;
    if (translationOffset != _swipeOffset) {
      setState(() => _swipeOffset = translationOffset);
    }
  }

  void _handleSwipePointerUp(Offset position) {
    if (_swipeLockedToHorizontal && _swipeStartPosition != null) {
      final rawDx = position.dx - _swipeStartPosition!.dx;
      final signedDx = _isRtl ? rawDx : -rawDx;
      final peak = math.max(
        _maxSwipeDistance,
        signedDx.clamp(0.0, double.infinity),
      );
      if (peak >= widget.replySwipeThreshold) {
        widget.onReplyTriggered();
        HapticFeedback.selectionClick();
      }
    }
    _resetSwipe();
  }

  void _resetSwipe() {
    if (_swipeOffset != 0) {
      setState(() => _swipeOffset = 0);
    }
    _swipeStartPosition = null;
    _maxSwipeDistance = 0;
    _swipePointerId = null;
    _swipeLockedToHorizontal = false;
  }

  double _applySwipeResistance(double rawOffset, double maxOffset) {
    final abs = rawOffset.abs();
    if (abs <= 0) return 0;
    final norm = (abs / maxOffset).clamp(0.0, 1.0);
    const deadZone = 0.18;
    if (norm <= deadZone) {
      return rawOffset.sign * maxOffset * (norm * 0.08);
    }
    final t = ((norm - deadZone) / (1 - deadZone)).clamp(0.0, 1.0);
    final curved = t < 0.5
        ? 16 * math.pow(t, 5)
        : 1 - math.pow(-2 * t + 2, 5) / 2;
    const deadZoneEnd = 0.0144;
    return rawOffset.sign *
        maxOffset *
        (deadZoneEnd + curved * (1 - deadZoneEnd));
  }

  @override
  Widget build(BuildContext context) {
    _isRtl = Directionality.of(context) == TextDirection.rtl;
    // In LTR, the bubble slides left and the hint appears on the right (isStart: false).
    // In RTL, the bubble slides right and the hint appears on the left (isStart: true).
    final hintIsStart = _isRtl;
    return Listener(
      onPointerDown: _handleSwipePointerDown,
      onPointerMove: _handleSwipePointerMove,
      onPointerUp: (event) => _handleSwipePointerUp(event.position),
      onPointerCancel: (_) => _resetSwipe(),
      // Same insets as the plain row in _buildMessageBubble, so a bubble is
      // as wide whether or not it can be swiped (offline, desktop, outgoing).
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned.fill(
              child: Opacity(
                opacity: _swipeOffset.abs() / widget.maxSwipeOffset,
                child: widget.hintBuilder(isStart: hintIsStart),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              transform: Matrix4.translationValues(_swipeOffset, 0, 0),
              curve: Curves.easeOut,
              child: widget.child,
            ),
          ],
        ),
      ),
    );
  }
}

/// One row of the channel transcript.
///
/// Exactly one of [message] / [image] / [ghost] is non-null. Images cannot be
/// `ChannelMessage`s: they arrive as GRP_DATA chunks with no text frame behind
/// them, are keyed on (sender prefix, img id, channel) rather than a message id,
/// and are persisted by [ReceivedImageStore] instead of the channel message
/// store.
@immutable
class _ChannelChatRow {
  final ChannelMessage? message;
  final ReceivedImageEntry? image;

  /// A run of consecutive messages hidden by the message filter, newest
  /// first, shown as one ghost row.
  final List<ChannelMessage>? ghost;

  /// [ghost] is a revealed run: its messages are shown under the header.
  final bool ghostExpanded;

  const _ChannelChatRow({
    this.message,
    this.image,
    this.ghost,
    this.ghostExpanded = false,
  });

  /// Local arrival time, used for ordering and day separators so a sender
  /// clock running ahead cannot pin a row to the bottom (#584). A ghost run
  /// never spans two days, so its newest member stands for it.
  DateTime get receivedAt =>
      message?.receivedAt ?? ghost?.first.receivedAt ?? image!.firstSeen;

  /// Stable identity for the scroll-to-message [GlobalKey] map. The `aeic:`
  /// and `ghost:` prefixes keep these from ever colliding with a message id.
  String get id {
    final run = ghost;
    // Same id open or closed, so the run keeps its State and can animate.
    if (run != null) return 'ghost:${run.first.messageId}';
    return message?.messageId ?? 'aeic:${image!.streamId}';
  }
}

/// Memoised ordering of a channel transcript, newest first.
///
/// Rows hold positions, not message objects: the connector replaces messages
/// in place (status, repeats, reactions) without changing their order or id,
/// so [rowAt] always reads the current object from the live list.
///
/// Messages hidden by the message filter are grouped by [groupFilteredRows]:
/// each visible entry is one row, or one ghost standing in for a run of
/// hidden messages (none at all in hide mode).
class _TranscriptLayout {
  final List<ChannelMessage> _source;
  final int _sourceLength;
  final String? _firstId;
  final String? _lastId;
  final int _imageVersion;
  final int _channelIndex;
  final int _filterVersion;

  /// Newest first. `>= 0` is a message index; `< 0` is image `-(i + 1)`.
  final List<int> _order;
  final List<ReceivedImageEntry> _images;

  /// Visible entries, newest first; their rows index into [_order].
  final List<TranscriptEntry> _entries;

  /// Whether filtered messages are being hidden in this channel. When false
  /// they render as ordinary bubbles, without the filter banner.
  final bool filterActive;

  /// Entry ids, aligned with the visible entries.
  final List<String> ids;

  /// Row id (message id) -> id of the entry that shows it, for rows that are
  /// not entries themselves (inside a ghost, or dropped in hide mode).
  final Map<String, String> _entryIdByRowId;

  /// Two messages can collide on messageId (same ms + name/text hash). Only
  /// the first occurrence owns the shared GlobalKey used for
  /// scroll-to-message; duplicates get a local key so no two widgets share
  /// one GlobalKey.
  final Set<int> keyedIndices;

  _TranscriptLayout._(
    this._source,
    this._sourceLength,
    this._firstId,
    this._lastId,
    this._imageVersion,
    this._channelIndex,
    this._filterVersion,
    this._order,
    this._images,
    this._entries,
    this.filterActive,
    this.ids,
    this._entryIdByRowId,
    this.keyedIndices,
  );

  factory _TranscriptLayout.build({
    required List<ChannelMessage> messages,
    required List<ReceivedImageEntry> images,
    required int imageVersion,
    required int channelIndex,
    required int filterVersion,
    required FilterDisplayMode displayMode,
    required bool filterActive,
    required Set<String> revealedIds,
  }) {
    DateTime timeOf(int code) =>
        code >= 0 ? messages[code].receivedAt : images[-code - 1].firstSeen;
    // Images are not ChannelMessages: they arrive as GRP_DATA chunks and are
    // owned by ReceivedImageStore, so the two sources are merged here in
    // arrival (receivedAt) order and the list indexes rows, not messages.
    final order = <int>[
      for (var i = 0; i < messages.length; i++) i,
      for (var i = 0; i < images.length; i++) -(i + 1),
    ];
    // Stable ascending sort, then reversed so newest appear at the bottom of
    // the reversed ListView.
    mergeSort<int>(order, compare: (a, b) => timeOf(a).compareTo(timeOf(b)));
    final reversed = order.reversed.toList(growable: false);
    final rowInfos = <TranscriptRowInfo>[
      for (final code in reversed)
        code >= 0
            ? TranscriptRowInfo(
                id: messages[code].messageId,
                receivedAt: messages[code].receivedAt,
                isFiltered: messages[code].isFiltered,
              )
            : TranscriptRowInfo(
                id: 'aeic:${images[-code - 1].streamId}',
                receivedAt: images[-code - 1].firstSeen,
                isImage: true,
              ),
    ];
    final entries = groupFilteredRows(
      rowInfos,
      mode: displayMode,
      revealedIds: revealedIds,
      filterActive: filterActive,
      sameDay: isSameChatDay,
    );
    final ids = <String>[for (final entry in entries) entry.id];
    final entryIdByRowId = <String, String>{};
    final entryByRow = entryIndexByRow(entries, rowInfos.length);
    for (var row = 0; row < rowInfos.length; row++) {
      final entry = entryByRow[row];
      if (entry == null) continue;
      final rowId = rowInfos[row].id;
      final entryId = ids[entry];
      // First occurrence wins, matching the GlobalKey ownership below.
      if (rowId != entryId) entryIdByRowId.putIfAbsent(rowId, () => entryId);
    }
    final seen = <String>{};
    final keyed = <int>{};
    for (var i = 0; i < ids.length; i++) {
      if (seen.add(ids[i])) keyed.add(i);
    }
    return _TranscriptLayout._(
      messages,
      messages.length,
      messages.isEmpty ? null : messages.first.messageId,
      messages.isEmpty ? null : messages.last.messageId,
      imageVersion,
      channelIndex,
      filterVersion,
      reversed,
      images,
      entries,
      filterActive,
      ids,
      entryIdByRowId,
      keyed,
    );
  }

  int get length => _entries.length;

  bool matches(
    List<ChannelMessage> messages,
    int imageVersion,
    int channel,
    int filterVersion,
  ) {
    return identical(messages, _source) &&
        messages.length == _sourceLength &&
        imageVersion == _imageVersion &&
        channel == _channelIndex &&
        filterVersion == _filterVersion &&
        (messages.isEmpty ? null : messages.first.messageId) == _firstId &&
        (messages.isEmpty ? null : messages.last.messageId) == _lastId;
  }

  /// Id of the visible entry that shows the row with [rowId]: the row itself,
  /// its ghost, or (hide mode) the nearest visible row.
  String entryIdFor(String rowId) => _entryIdByRowId[rowId] ?? rowId;

  /// Ids of every message in the revealed run containing [messageId], so
  /// "Hide" on one of them collapses the whole run; just [messageId] when it
  /// is not part of a revealed run.
  List<String> revealedRunIdsFor(
    String messageId,
    List<ChannelMessage> messages,
  ) {
    for (final entry in _entries) {
      if (!entry.expanded) continue;
      final ids = [
        for (final row in entry.rows)
          if (_order[row] >= 0) messages[_order[row]].messageId,
      ];
      if (ids.contains(messageId)) return ids;
    }
    return [messageId];
  }

  _ChannelChatRow rowAt(int index, List<ChannelMessage> messages) {
    final entry = _entries[index];
    if (entry.isGhost) {
      return _ChannelChatRow(
        ghost: [for (final row in entry.rows) messages[_order[row]]],
        ghostExpanded: entry.expanded,
      );
    }
    final code = _order[entry.row];
    return code >= 0
        ? _ChannelChatRow(message: messages[code])
        : _ChannelChatRow(image: _images[-code - 1]);
  }
}

/// A message's route chip and region chip: stacked by default, or side by
/// side (wrapping on narrow bubbles) when "Region next to hop count" is on.
class _RouteRegionChips extends StatelessWidget {
  const _RouteRegionChips({required this.sameLine, required this.children});

  final bool sameLine;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    if (sameLine) {
      // Flexible bounds the Wrap's width inside the bubble's Row so a long
      // region name wraps under the hop chip instead of overflowing.
      return Flexible(
        child: Wrap(
          spacing: 4,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: children,
        ),
      );
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }
}
