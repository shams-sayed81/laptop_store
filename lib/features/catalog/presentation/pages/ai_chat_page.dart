import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/design_system.dart';
import '../../../../core/widgets/custom_scaffold.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../core/widgets/glow_container.dart';
import '../../../../core/mock/mock_database.dart';
import '../../domain/entities/laptop.dart';

class Message {
  final String text;
  final bool isUser;
  final DateTime time;

  Message({required this.text, required this.isUser, required this.time});
}

class AiChatPage extends StatefulWidget {
  const AiChatPage({super.key});

  @override
  State<AiChatPage> createState() => _AiChatPageState();
}

class _AiChatPageState extends State<AiChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Message> _messages = [];
  bool _isTyping = false;

  bool _isWelcomeAdded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isWelcomeAdded) {
      _messages.add(
        Message(
          text: AppLocalizations.of(context)!.aiChatWelcome,
          isUser: false,
          time: DateTime.now(),
        ),
      );
      _isWelcomeAdded = true;
    }
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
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

  void _handleSend(String text) {
    if (text.trim().isEmpty) return;
    _controller.clear();

    setState(() {
      _messages.add(Message(text: text, isUser: true, time: DateTime.now()));
      _isTyping = true;
    });
    _scrollToBottom();

    // Simulate AI thinking and response
    Future.delayed(const Duration(milliseconds: 1200), () {
      if (!mounted) return;
      final response = _generateResponse(text);
      setState(() {
        _isTyping = false;
        _messages.add(Message(text: response, isUser: false, time: DateTime.now()));
      });
      _scrollToBottom();
    });
  }

  String _generateResponse(String query) {
    final cleanQuery = query.toLowerCase();
    final laptops = MockDatabase.laptops;

    // Check for budget filters (e.g. under $2000, under 1500)
    final budgetMatch = RegExp(r'(?:under|below|less than)\s*\$?\s*(\d+)').firstMatch(cleanQuery);
    if (budgetMatch != null) {
      final maxBudget = double.tryParse(budgetMatch.group(1) ?? '') ?? 0.0;
      if (maxBudget > 0) {
        final matches = laptops.where((l) => l.price <= maxBudget).toList();
        if (matches.isEmpty) {
          final lowestPrice = laptops.map((l) => l.price).reduce((a, b) => a < b ? a : b);
          return AppLocalizations.of(context)!.aiNoLaptopsUnderBudget('\$${maxBudget.toStringAsFixed(0)}', '\$${lowestPrice.toStringAsFixed(2)}');
        }
        final matchText = matches.map((l) => "• *${l.name}* (${l.brand}) - \$${l.price.toStringAsFixed(2)} (Rating: ${l.rating} ⭐)").join("\n");
        return AppLocalizations.of(context)!.aiLaptopsUnderBudget('\$${maxBudget.toStringAsFixed(0)}', matchText);
      }
    }

    // Check for programming/coding
    if (cleanQuery.contains('program') || cleanQuery.contains('code') || cleanQuery.contains('develop') || cleanQuery.contains('business')) {
      final matches = laptops.where((l) => l.category == 'Business Pro' || l.category == 'Ultrabooks' || l.brand == 'Apple').toList();
      final matchText = matches.map((l) => "• *${l.name}* - \$${l.price.toStringAsFixed(2)}: Features a high-quality keyboard, great battery life, and powerful multi-core processing (${l.specs['Processor']}).").join("\n\n");
      return AppLocalizations.of(context)!.aiCodingRecommendation(matchText);
    }

    // Check for gaming
    if (cleanQuery.contains('game') || cleanQuery.contains('gaming') || cleanQuery.contains('gpu') || cleanQuery.contains('graphics')) {
      final matches = laptops.where((l) => l.category == 'Gaming Laptops').toList();
      final matchText = matches.map((l) => "• *${l.name}* - \$${l.price.toStringAsFixed(2)}: Powered by NVIDIA ${l.specs['Graphics'] ?? 'RTX'} and a ${l.specs['Display'] ?? 'high refresh rate'} screen.").join("\n\n");
      return AppLocalizations.of(context)!.aiGamingRecommendation(matchText);
    }

    // Check for comparison
    if (cleanQuery.contains('compare') || (cleanQuery.contains('vs') && (cleanQuery.contains('macbook') || cleanQuery.contains('blade') || cleanQuery.contains('rog') || cleanQuery.contains('spectre') || cleanQuery.contains('carbon')))) {
      Laptop? laptopA;
      Laptop? laptopB;

      if (cleanQuery.contains('macbook') || cleanQuery.contains('apple')) {
        laptopA = laptops.firstWhere((l) => l.id == 'laptop_apple_mbp16');
      }
      if (cleanQuery.contains('razer') || cleanQuery.contains('blade')) {
        laptopB = laptops.firstWhere((l) => l.id == 'laptop_razer_blade16');
      }
      if (cleanQuery.contains('asus') || cleanQuery.contains('rog')) {
        laptopB ??= laptops.firstWhere((l) => l.id == 'laptop_asus_rog1');
      }
      
      // Default fallback comparison if not specific
      laptopA ??= laptops[0];
      laptopB ??= laptops[1];

      return AppLocalizations.of(context)!.aiCompareHeader(
        laptopA.name,
        laptopB.name,
        laptopA.brand,
        laptopB.brand,
        '\$${laptopA.price}',
        '\$${laptopB.price}',
        laptopA.specs['Processor'] ?? 'N/A',
        laptopB.specs['Processor'] ?? 'N/A',
        laptopA.specs['Graphics'] ?? 'N/A',
        laptopB.specs['Graphics'] ?? 'N/A',
        laptopA.specs['Display'] ?? 'N/A',
        laptopB.specs['Display'] ?? 'N/A',
        laptopA.specs['Weight'] ?? 'N/A',
        laptopB.specs['Weight'] ?? 'N/A',
      );
    }

    // Single product specs check
    for (var laptop in laptops) {
      if (cleanQuery.contains(laptop.brand.toLowerCase()) || cleanQuery.contains(laptop.name.toLowerCase().split(' ').last)) {
        final specsText = "${laptop.specs['Processor']}, ${laptop.specs['Memory']} RAM, ${laptop.specs['Storage']} SSD, and ${laptop.specs['Display']} display";
        return AppLocalizations.of(context)!.aiSummary(
          laptop.name,
          laptop.category,
          '\$${laptop.price.toStringAsFixed(2)}',
          specsText,
          laptop.storeName,
          laptop.stockCount,
        );
      }
    }

    // Default response
    return AppLocalizations.of(context)!.aiDefaultResponse;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return CustomScaffold(
      safeAreaTop: true,
      appBar: CustomAppBar(
        titleText: AppLocalizations.of(context)!.aiShoppingAssistant,
        showBackButton: true,
      ),
      body: Column(
        children: [
          // Chat Messages List
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16.0),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length) {
                  return _buildTypingIndicator(isDark);
                }
                final message = _messages[index];
                return _buildMessageBubble(message, isDark, theme);
              },
            ),
          ),

          // Suggestion Chips (only show if messages list is short or as helpers)
          if (_messages.length < 5)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Row(
                children: [
                  AppLocalizations.of(context)!.suggestionCoding,
                  AppLocalizations.of(context)!.suggestionGaming,
                  AppLocalizations.of(context)!.suggestionBudget,
                  AppLocalizations.of(context)!.suggestionCompare,
                ].map((suggestion) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ActionChip(
                      label: Text(
                        suggestion,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                        ),
                      ),
                      backgroundColor: isDark ? DesignSystem.darkSurface : Colors.white,
                      side: BorderSide(
                        color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
                      ),
                      onPressed: () => _handleSend(suggestion),
                    ),
                  );
                }).toList(),
              ),
            ),

          // Input text bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF0F172A) : Colors.grey.shade50,
              border: Border(
                top: BorderSide(
                  color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: isDark ? DesignSystem.darkSurface : Colors.white,
                      borderRadius: BorderRadius.circular(DesignSystem.radiusL),
                      border: Border.all(
                        color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: TextField(
                      controller: _controller,
                      onSubmitted: _handleSend,
                      decoration: InputDecoration(
                        hintText: AppLocalizations.of(context)!.chatInputPlaceholder,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: () => _handleSend(_controller.text),
                  style: IconButton.styleFrom(
                    backgroundColor: isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent,
                    foregroundColor: isDark ? Colors.black : Colors.white,
                  ),
                  icon: const Icon(Icons.send_rounded),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Message message, bool isDark, ThemeData theme) {
    final isUser = message.isUser;
    
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isUser
              ? (isDark ? DesignSystem.darkPrimary : DesignSystem.lightAccent)
              : (isDark ? DesignSystem.darkSurface : Colors.white),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),
          border: isUser
              ? null
              : Border.all(
                  color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
                ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.text,
              style: TextStyle(
                color: isUser
                    ? (isDark ? Colors.black : Colors.white)
                    : (isDark ? DesignSystem.darkTextPrimary : DesignSystem.lightTextPrimary),
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypingIndicator(bool isDark) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? DesignSystem.darkSurface : Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(4),
            bottomRight: Radius.circular(16),
          ),
          border: Border.all(
            color: isDark ? DesignSystem.darkBorder : DesignSystem.lightBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTypingDot(),
            const SizedBox(width: 4),
            _buildTypingDot(),
            const SizedBox(width: 4),
            _buildTypingDot(),
          ],
        ),
      ),
    );
  }

  Widget _buildTypingDot() {
    return Container(
      width: 6,
      height: 6,
      decoration: const BoxDecoration(
        color: Colors.grey,
        shape: BoxShape.circle,
      ),
    );
  }
}
