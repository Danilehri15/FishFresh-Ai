import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import '../../../data/models/chat_message.dart';
import '../../../data/repositories/app_provider.dart';
import '../../core/theme.dart';
import '../../core/ui_kit.dart';

class ChatbotView extends StatefulWidget {
  final String? initialQuery;
  const ChatbotView({super.key, this.initialQuery});

  @override
  State<ChatbotView> createState() => _ChatbotViewState();
}

class _ChatbotViewState extends State<ChatbotView> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _typing = FocusNode();

  // short label -> full question
  static const _suggestions = {
    'Fried rohu recipe': 'Best recipe for Lahori Fried Rohu?',
    'Signs of bad fish': 'What are the signs of spoiled fish?',
    'Freeze fish': 'How to properly freeze whole fish?',
    'Fishing ban': 'When is the seasonal fishing ban in Pakistan?',
  };

  void _send(AppStateProvider state, String text) {
    if (text.trim().isEmpty || state.isChatLoading) return;
    state.sendChat(text);
    _textController.clear();
  }

  /// Keeps the cursor in the field, ready for the next message.
  void _sendTyped(AppStateProvider state) {
    _send(state, _textController.text);
    _typing.requestFocus();
  }

  void _sendSuggestion(AppStateProvider state, String text) {
    _send(state, text);
    // on a phone this would open the keyboard over the answer
    final phone = switch (defaultTargetPlatform) {
      TargetPlatform.android || TargetPlatform.iOS => true,
      _ => false,
    };
    if (!phone) _typing.requestFocus();
  }

  @override
  void dispose() {
    _typing.dispose();
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if (widget.initialQuery != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<AppStateProvider>().sendChat(widget.initialQuery!);
      });
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  /// Renders a small subset of Markdown (bold, italic, bullet lines) into a
  /// styled [TextSpan] without any external package.
  TextSpan _renderMarkdown(String text, TextStyle base) {
    final boldStyle = base.copyWith(fontWeight: FontWeight.bold);
    final italicStyle = base.copyWith(fontStyle: FontStyle.italic);

    // Normalize leading "- " / "* " bullets to a "• " marker, line by line.
    final normalized = text
        .split('\n')
        .map((line) {
          final trimmed = line.trimLeft();
          if (trimmed.startsWith('- ') || trimmed.startsWith('* ')) {
            final indent = line.substring(0, line.length - trimmed.length);
            return '$indent• ${trimmed.substring(2)}';
          }
          return line;
        })
        .join('\n');

    final spans = <TextSpan>[];
    // Matches **bold**, *italic*, or _italic_.
    final pattern = RegExp(r'\*\*(.+?)\*\*|\*(.+?)\*|_(.+?)_');
    int index = 0;
    for (final match in pattern.allMatches(normalized)) {
      if (match.start > index) {
        spans.add(
          TextSpan(text: normalized.substring(index, match.start), style: base),
        );
      }
      if (match.group(1) != null) {
        spans.add(TextSpan(text: match.group(1), style: boldStyle));
      } else if (match.group(2) != null) {
        spans.add(TextSpan(text: match.group(2), style: italicStyle));
      } else {
        spans.add(TextSpan(text: match.group(3), style: italicStyle));
      }
      index = match.end;
    }
    if (index < normalized.length) {
      spans.add(TextSpan(text: normalized.substring(index), style: base));
    }

    return TextSpan(style: base, children: spans);
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateProvider>();
    final messages = state.chatMessages;

    _scrollToBottom();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        titleSpacing: 4,
        title: const _FishBotTitle(),
      ),
      body: SafeArea(
        top: false,
        child: MaxWidth(
          width: 720,
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(18, 8, 18, 12),
                  itemCount: messages.length + (state.isChatLoading ? 1 : 0),
                  itemBuilder: (context, idx) => idx == messages.length
                      ? const _TypingBubble()
                      : _bubble(messages[idx], first: idx == 0),
                ),
              ),
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  children: [
                    for (final e in _suggestions.entries)
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ActionChip(
                          label: Text(e.key),
                          onPressed: () => _sendSuggestion(state, e.value),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 10, 18, 14),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _textController,
                        focusNode: _typing,
                        autofocus: true,
                        textInputAction: TextInputAction.send,
                        decoration: InputDecoration(
                          hintText: 'Ask about fish',
                          fillColor: context.surfaceColor,
                        ),
                        // without this, Enter would leave the field
                        onEditingComplete: () {},
                        onSubmitted: (_) => _sendTyped(state),
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton.filled(
                      tooltip: 'Send',
                      style: IconButton.styleFrom(
                        backgroundColor: AppTheme.primaryTeal,
                        foregroundColor: Colors.white,
                        fixedSize: const Size(52, 52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      icon: const Icon(Icons.arrow_upward_rounded),
                      onPressed: () => _sendTyped(state),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bubble(ChatMessage msg, {bool first = false}) {
    final mine = msg.isUser;
    final text = first && !mine
        ? "Hi, I'm FishBot! Ask me about cooking, storing or buying fish."
        : msg.text;
    const round = Radius.circular(22);
    const tip = Radius.circular(6);
    final style = TextStyle(
      color: mine ? Colors.white : context.textColor,
      fontSize: 14.5,
      height: 1.45,
    );
    return Rise(
      child: Align(
        alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width.clamp(0, 720) * 0.82,
          ),
          decoration: BoxDecoration(
            color: mine ? AppTheme.primaryTeal : context.surfaceColor,
            borderRadius: BorderRadius.only(
              topLeft: round,
              topRight: round,
              bottomLeft: mine ? round : tip,
              bottomRight: mine ? tip : round,
            ),
          ),
          child: mine
              ? Text(text, style: style)
              : Text.rich(_renderMarkdown(text, style)),
        ),
      ),
    );
  }
}

/// The logo fish, the name and what it is for.
class _FishBotTitle extends StatelessWidget {
  const _FishBotTitle();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(
          'assets/branding/app_logo.png',
          width: 42,
          height: 42,
          filterQuality: FilterQuality.medium,
          excludeFromSemantics: true,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'FishBot',
                style: TextStyle(
                  fontSize: 21,
                  height: 1.2,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.4,
                  color: context.headingColor,
                ),
              ),
              Text(
                'Your smart fish assistant',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.35,
                  fontWeight: FontWeight.w500,
                  color: context.mutedText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Three dots that wave while the answer is on its way.
class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.of(context).disableAnimations;
    return Align(
      alignment: Alignment.centerLeft,
      child: Semantics(
        label: 'Writing an answer',
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 17),
          decoration: BoxDecoration(
            color: context.surfaceColor,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < 3; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2.5),
                  child: _dot(context, i, still),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dot(BuildContext context, int i, bool still) {
    final dot = Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: context.accentColor,
        shape: BoxShape.circle,
      ),
    );
    if (still) return dot;
    return dot
        .animate(delay: (i * 140).ms, onPlay: (c) => c.repeat(reverse: true))
        .moveY(begin: 2, end: -4, duration: 420.ms, curve: Curves.easeInOut)
        .fade(begin: 0.45, end: 1, duration: 420.ms);
  }
}
