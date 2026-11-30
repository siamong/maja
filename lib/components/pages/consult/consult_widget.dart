import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '/auth/custom_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';

const _kConsultUrl =
    'https://fbnrwitpeoccobpqkzxw.supabase.co/functions/v1/maja-consult';
const _kMaxChars = 1000;

const _kSuggestions = [
  '제 체질의 특징을 쉽게 설명해 주세요',
  '제 체질에 좋은 음식과 피할 음식은요?',
  '저에게 맞는 운동과 생활 습관 알려주세요',
  '스토어에서 저에게 맞는 상품 추천해 주세요',
];

class _ChatMessage {
  const _ChatMessage(this.role, this.content);
  final String role; // 'user' | 'assistant'
  final String content;
  Map<String, String> toJson() => {'role': role, 'content': content};
}

/// 마자 상담 AI 채팅 화면.
class ConsultWidget extends StatefulWidget {
  const ConsultWidget({super.key});

  static String routeName = 'consult';
  static String routePath = '/consult';

  @override
  State<ConsultWidget> createState() => _ConsultWidgetState();
}

class _ConsultWidgetState extends State<ConsultWidget> {
  final _messages = <_ChatMessage>[];
  final _input = TextEditingController();
  final _scroll = ScrollController();
  final _focus = FocusNode();
  bool _sending = false;

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  Future<void> _send([String? preset]) async {
    final text = (preset ?? _input.text).trim();
    if (text.isEmpty || _sending) return;
    if (text.length > _kMaxChars) {
      _showError('질문은 $_kMaxChars자 이내로 입력해 주세요.');
      return;
    }

    setState(() {
      _messages.add(_ChatMessage('user', text));
      _sending = true;
      _input.clear();
    });
    _scrollToEnd();

    String? reply;
    String? error;
    try {
      final res = await http
          .post(
            Uri.parse(_kConsultUrl),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${currentAuthenticationToken ?? ''}',
            },
            body: jsonEncode({
              'messages': _messages.map((m) => m.toJson()).toList(),
            }),
          )
          .timeout(const Duration(seconds: 90));
      final body = jsonDecode(utf8.decode(res.bodyBytes));
      if (res.statusCode == 200 && body['reply'] is String) {
        reply = body['reply'] as String;
      } else if (res.statusCode == 401) {
        error = '로그인이 만료되었어요. 다시 로그인해 주세요.';
      } else if (res.statusCode == 429) {
        error = '지금 상담 요청이 많아요. 잠시 후 다시 시도해 주세요.';
      } else {
        error = '답변을 받지 못했어요. 잠시 후 다시 시도해 주세요.';
      }
    } catch (_) {
      error = '네트워크 연결을 확인하고 다시 시도해 주세요.';
    }

    if (!mounted) return;
    setState(() {
      _sending = false;
      if (reply != null) {
        _messages.add(_ChatMessage('assistant', reply));
      } else {
        // 실패한 질문은 대화에서 빼고 입력창에 되돌려 둔다.
        _messages.removeLast();
        _input.text = text;
      }
    });
    if (error != null) _showError(error);
    _scrollToEnd();
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: theme.primaryBackground,
        appBar: AppBar(
          backgroundColor: theme.primaryBackground,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: theme.primaryText),
            onPressed: () => context.safePop(),
          ),
          title: Text(
            '마자 상담 AI',
            style: theme.titleMedium.override(
              fontFamily: theme.titleMediumFamily,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.0,
            ),
          ),
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: _messages.isEmpty
                    ? _buildWelcome(theme)
                    : ListView.builder(
                        controller: _scroll,
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                        itemCount: _messages.length + (_sending ? 1 : 0),
                        itemBuilder: (context, i) => i == _messages.length
                            ? _buildTyping(theme)
                            : _buildBubble(theme, _messages[i]),
                      ),
              ),
              _buildDisclaimer(theme),
              _buildInput(theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcome(FlutterFlowTheme theme) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
      children: [
        Row(children: const [
          _QuadDot(Color(0xFFFF8A00)),
          _QuadDot(Color(0xFF0E9F4D)),
          _QuadDot(Color(0xFFF0342F)),
          _QuadDot(Color(0xFF1E7BFF)),
        ]),
        const SizedBox(height: 14),
        Text(
          '안녕하세요, 마자 상담사예요.',
          style: theme.headlineSmall.override(
            fontFamily: theme.headlineSmallFamily,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.0,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '체질 검사 결과를 바탕으로 체질 해설, 식단과 생활 습관, 나에게 맞는 상품까지 편하게 물어보세요.',
          style: theme.bodyMedium.override(
            fontFamily: theme.bodyMediumFamily,
            color: const Color(0xFF5B6470),
            letterSpacing: 0.0,
            lineHeight: 1.6,
          ),
        ),
        const SizedBox(height: 20),
        for (final s in _kSuggestions)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () => _send(s),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: theme.secondaryBackground,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE6E9EE)),
                ),
                child: Row(children: [
                  Expanded(
                    child: Text(s,
                        style: theme.bodyMedium.override(
                          fontFamily: theme.bodyMediumFamily,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.0,
                        )),
                  ),
                  Icon(Icons.chevron_right, color: theme.primaryText, size: 20),
                ]),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildBubble(FlutterFlowTheme theme, _ChatMessage m) {
    final isUser = m.role == 'user';
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.78 > 520
              ? 520
              : MediaQuery.sizeOf(context).width * 0.78,
        ),
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: isUser ? theme.primary : theme.secondaryBackground,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),
        ),
        child: SelectableText(
          m.content,
          style: theme.bodyMedium.override(
            fontFamily: theme.bodyMediumFamily,
            color: isUser ? Colors.white : theme.primaryText,
            letterSpacing: 0.0,
            lineHeight: 1.55,
          ),
        ),
      ),
    );
  }

  Widget _buildTyping(FlutterFlowTheme theme) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: theme.secondaryBackground,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(
                strokeWidth: 2, color: theme.primaryText),
          ),
          const SizedBox(width: 10),
          Text('답변을 준비하고 있어요…',
              style: theme.bodySmall.override(
                fontFamily: theme.bodySmallFamily,
                color: const Color(0xFF5B6470),
                letterSpacing: 0.0,
              )),
        ]),
      ),
    );
  }

  Widget _buildDisclaimer(FlutterFlowTheme theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Text(
        'AI 상담은 참고용이며 의학적 진단을 대신하지 않아요. 증상이 있으면 전문의와 상담하세요.',
        textAlign: TextAlign.center,
        style: theme.bodySmall.override(
          fontFamily: theme.bodySmallFamily,
          color: const Color(0xFF8A929D),
          fontSize: 11,
          letterSpacing: 0.0,
        ),
      ),
    );
  }

  Widget _buildInput(FlutterFlowTheme theme) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 8, 12),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFFE6E9EE))),
      ),
      child: Row(children: [
        Expanded(
          child: TextField(
            controller: _input,
            focusNode: _focus,
            minLines: 1,
            maxLines: 4,
            maxLength: _kMaxChars,
            textInputAction: TextInputAction.send,
            onSubmitted: (_) => _send(),
            style: theme.bodyMedium.override(
              fontFamily: theme.bodyMediumFamily,
              letterSpacing: 0.0,
            ),
            decoration: InputDecoration(
              hintText: '체질, 식단, 건강 고민을 물어보세요',
              counterText: '',
              isDense: true,
              filled: true,
              fillColor: theme.secondaryBackground,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(22),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        // 앱이 Material 2(useMaterial3: false)라 IconButton.filled 대신 직접 그린다.
        Material(
          color: _sending ? const Color(0xFFC0C5CE) : theme.primary,
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: _sending ? null : () => _send(),
            child: const SizedBox(
              width: 44,
              height: 44,
              child: Icon(Icons.arrow_upward, color: Colors.white, size: 22),
            ),
          ),
        ),
      ]),
    );
  }
}

class _QuadDot extends StatelessWidget {
  const _QuadDot(this.color);
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
        width: 10,
        height: 10,
        margin: const EdgeInsets.only(right: 4),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(3),
        ),
      );
}
