import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

void main() => runApp(const PTMApp());

class PTMApp extends StatelessWidget {
  const PTMApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PTM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF050A06),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00FF66),
          secondary: Color(0xFF00CC52),
          surface: Color(0xFF0A140C),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF071009),
          foregroundColor: Color(0xFF00FF66),
          elevation: 0,
        ),
        textTheme: ThemeData.dark().textTheme.apply(
              fontFamily: 'monospace',
              bodyColor: const Color(0xFFD4FFE4),
              displayColor: const Color(0xFF00FF66),
            ),
      ),
      home: const HomeScreen(),
    );
  }
}

class BrowserProfile {
  final int id;
  final String name;
  final String category; // MOBILE | DESKTOP | PRIVACY
  final String userAgent;
  final bool isPrivate;

  const BrowserProfile({
    required this.id,
    required this.name,
    required this.category,
    required this.userAgent,
    this.isPrivate = false,
  });
}

// ৬০টি ব্রাউজার প্রোফাইল জেনারেটর
List<BrowserProfile> build60Profiles() {
  const templates = >[
    {
      'name': 'Chrome Mobile',
      'cat': 'MOBILE',
      'ua':
          'Mozilla/5.0 (Linux; Android 14; Pixel 8) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/{v}.0.0.0 Mobile Safari/537.36',
    },
    {
      'name': 'Samsung Internet',
      'cat': 'MOBILE',
      'ua':
          'Mozilla/5.0 (Linux; Android 14; SAMSUNG SM-S918B) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/{v}.0 Chrome/121.0.0.0 Mobile Safari/537.36',
    },
    {
      'name': 'Safari iOS',
      'cat': 'MOBILE',
      'ua':
          'Mozilla/5.0 (iPhone; CPU iPhone OS 17_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/{v}.0 Mobile/15E148 Safari/604.1',
    },
    {
      'name': 'Tor Browser',
      'cat': 'PRIVACY',
      'ua':
          'Mozilla/5.0 (Windows NT 10.0; rv:128.0) Gecko/20100101 Firefox/128.0',
      'private': 'true',
    },
    {
      'name': 'Firefox Mobile',
      'cat': 'MOBILE',
      'ua':
          'Mozilla/5.0 (Android 14; Mobile; rv:{v}.0) Gecko/{v}.0 Firefox/{v}.0',
    },
    {
      'name': 'Brave Mobile',
      'cat': 'PRIVACY',
      'ua':
          'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/{v}.0.0.0 Mobile Safari/537.36',
      'private': 'true',
    },
    {
      'name': 'Edge Mobile',
      'cat': 'MOBILE',
      'ua':
          'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Mobile Safari/537.36 EdgA/{v}.0.0.0',
    },
    {
      'name': 'Opera Mobile',
      'cat': 'MOBILE',
      'ua':
          'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/126.0.0.0 Mobile Safari/537.36 OPR/{v}.0.0.0',
    },
    {
      'name': 'DuckDuckGo',
      'cat': 'PRIVACY',
      'ua':
          'Mozilla/5.0 (Linux; Android 14; DuckDuckGo/5) AppleWebKit/537.36 (KHTML, like Gecko) Mobile Safari/537.36',
      'private': 'true',
    },
    {
      'name': 'Chrome Desktop',
      'cat': 'DESKTOP',
      'ua':
          'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/{v}.0.0.0 Safari/537.36',
    },
    {
      'name': 'Safari macOS',
      'cat': 'DESKTOP',
      'ua':
          'Mozilla/5.0 (Macintosh; Intel Mac OS X 14_5) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/{v}.0 Safari/605.1.15',
    },
    {
      'name': 'Firefox Desktop',
      'cat': 'DESKTOP',
      'ua':
          'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:{v}.0) Gecko/20100101 Firefox/{v}.0',
    },
  ];

  final list = <BrowserProfile>[];
  for (int i = 0; i < 60; i++) {
    final t = templates[i % templates.length];
    final version = 110 + (i ~/ templates.length) * 4 + (i % 3);
    list.add(
      BrowserProfile(
        id: i + 1,
        name: '${t['name']} #${i + 1}',
        category: t['cat']!,
        userAgent: t['ua']!.replaceAll('{v}', '$version'),
        isPrivate: t['private'] == 'true',
      ),
    );
  }
  return list;
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String targetUrl = 'https://x.com/';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('> PTM_TERMINAL v1.0'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: const Color(0xFF00FF66)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0A140C),
                border: Border.all(color: const Color(0xFF00FF66), width: 1.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('SYSTEM   : PTM MULTI-ENGINE',
                      style: TextStyle(color: Color(0xFF00FF66), fontSize: 13)),
                  SizedBox(height: 6),
                  Text('TARGET   : https://x.com/',
                      style: TextStyle(color: Color(0xFFD4FFE4), fontSize: 13)),
                  SizedBox(height: 6),
                  Text('PROFILES : 60 READY',
                      style: TextStyle(color: Color(0xFFD4FFE4), fontSize: 13)),
                  SizedBox(height: 6),
                  Text('MODE     : IN-APP LOCKED',
                      style: TextStyle(color: Color(0xFF00FF66), fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00FF66),
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              icon: const Icon(Icons.public),
              label: const Text(
                '[ OPEN BROWSER ]',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  letterSpacing: 1.5,
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const BrowserListScreen(targetUrl: targetUrl),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class BrowserListScreen extends StatefulWidget {
  final String targetUrl;
  const BrowserListScreen({super.key, required this.targetUrl});

  @override
  State<BrowserListScreen> createState() => _BrowserListScreenState();
}

class _BrowserListScreenState extends State<BrowserListScreen> {
  final List<BrowserProfile> _all = build60Profiles();
  String _query = '';
  String _filter = 'ALL';

  @override
  Widget build(BuildContext context) {
    final filtered = _all.where((p) {
      final matchesFilter = _filter == 'ALL' || p.category == _filter;
      final q = _query.trim().toLowerCase();
      final matchesQuery = q.isEmpty ||
          p.name.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
      return matchesFilter && matchesQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: Text('> BROWSERS (${filtered.length}/60)')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              style: const TextStyle(color: Color(0xFF00FF66)),
              decoration: InputDecoration(
                hintText: 'search: chrome, tor, safari, samsung...',
                hintStyle:
                    const TextStyle(color: Colors.greenAccent, fontSize: 12),
                prefixIcon:
                    const Icon(Icons.search, color: Color(0xFF00FF66)),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Color(0xFF00FF66)),
                  borderRadius: BorderRadius.circular(6),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide:
                      const BorderSide(color: Color(0xFF00FF66), width: 2),
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              children: ['ALL', 'MOBILE', 'DESKTOP', 'PRIVACY'].map((cat) {
                final selected = _filter == cat;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: selected,
                    selectedColor: const Color(0xFF00FF66),
                    backgroundColor: const Color(0xFF0A140C),
                    labelStyle: TextStyle(
                      color: selected ? Colors.black : const Color(0xFF00FF66),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    onSelected: (_) => setState(() => _filter = cat),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              itemCount: filtered.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 1, color: Color(0xFF132E18)),
              itemBuilder: (context, index) {
                final p = filtered[index];
                return ListTile(
                  leading: Container(
                    width: 34,
                    height: 34,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFF00FF66)),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      '${p.id}',
                      style: const TextStyle(
                        color: Color(0xFF00FF66),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  title: Text(p.name,
                      style: const TextStyle(
                          color: Color(0xFFD4FFE4), fontSize: 14)),
                  subtitle: Text(
                    '${p.category}${p.isPrivate ? ' • PRIVATE' : ''} • x.com',
                    style: const TextStyle(
                        color: Color(0xFF56C97D), fontSize: 11),
                  ),
                  trailing: const Icon(Icons.chevron_right,
                      color: Color(0xFF00FF66)),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => LockedXBrowserScreen(
                          profile: p,
                          targetUrl: widget.targetUrl,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class LockedXBrowserScreen extends StatefulWidget {
  final BrowserProfile profile;
  final String targetUrl;

  const LockedXBrowserScreen({
    super.key,
    required this.profile,
    required this.targetUrl,
  });

  @override
  State<LockedXBrowserScreen> createState() => _LockedXBrowserScreenState();
}

class _LockedXBrowserScreenState extends State<LockedXBrowserScreen> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setUserAgent(widget.profile.userAgent)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() => _isLoading = true),
          onPageFinished: (_) => setState(() => _isLoading = false),
          onNavigationRequest: (request) {
            final host = Uri.parse(request.url).host.toLowerCase();
            if (host == 'x.com' ||
                host.endsWith('.x.com') ||
                host == 'twitter.com' ||
                host.endsWith('.twitter.com') ||
                host == 't.co') {
              return NavigationDecision.navigate;
            }
            return NavigationDecision.prevent;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.targetUrl));

    if (widget.profile.isPrivate) {
      _controller.clearCache();
      _controller.clearLocalStorage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('> ${widget.profile.name}',
            style: const TextStyle(fontSize: 13)),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_back_ios, size: 18),
            onPressed: () async {
              if (await _controller.canGoBack()) {
                _controller.goBack();
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, size: 18),
            onPressed: () async {
              if (await _controller.canGoForward()) {
                _controller.goForward();
              }
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _controller.reload(),
          ),
        ],
        bottom: _isLoading
            ? const PreferredSize(
                preferredSize: Size.fromHeight(2),
                child: LinearProgressIndicator(
                  color: Color(0xFF00FF66),
                  backgroundColor: Color(0xFF0A140C),
                ),
              )
            : null,
      ),
      body: WebViewWidget(controller: _controller),
    );
  }
}
