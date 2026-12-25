import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const ChampionProApp());
}

class ChampionProApp extends StatelessWidget {
  const ChampionProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'THE CHAMPION',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: const Color(0xFF16A34A),
      ),
      home: const ChampionHubScreen(),
    );
  }
}

class MatchFixture {
  final String id;
  final String title;
  final String subject;
  final String question;
  final List<String> options;
  final int correctIndex;
  String result;

  MatchFixture({
    required this.id,
    required this.title,
    required this.subject,
    required this.question,
    required this.options,
    required this.correctIndex,
    this.result = 'لم تُلعب',
  });
}

class ChampionHubScreen extends StatefulWidget {
  const ChampionHubScreen({super.key});

  @override
  State<ChampionHubScreen> createState() => _ChampionHubScreenState();
}

class _ChampionHubScreenState extends State<ChampionHubScreen> {
  int _tab = 0;
  int _ovr = 70;
  int _fitness = 65;
  int _streakDays = 1;
  String _playerName = 'حسين';
  String _clubName = 'نادي الخامس الملكي';
  String _position = 'RW / ST';
  bool _loaded = false;

  final Map<String, int> _subjectScores = {
    'الرياضيات': 55,
    'الفيزياء': 65,
    'الكيمياء': 60,
    'الأحياء': 58,
    'الإنكليزي': 70,
  };

  final List<MatchFixture> _matches = [
    MatchFixture(
      id: 'm1',
      title: 'ديربي الخامس — الدائرة القياسية',
      subject: 'الرياضيات',
      question: 'الصيغة القياسية لمعادلة الدائرة بمركز (h, k) ونصف قطر r هي:',
      options: [
        '(x - h)² + (y - k)² = r²',
        '(x + h)² - (y + k)² = r',
        'x² + y² + r² = 0',
      ],
      correctIndex: 0,
    ),
    MatchFixture(
      id: 'm2',
      title: 'الجولة الثانية — معادلة الدائرة العامة',
      subject: 'الرياضيات',
      question: 'في معادلة الدائرة العامة x² + y² + Ax + By + C = 0، إحداثي المركز هو:',
      options: ['(-A/2 , -B/2)', '(A/2 , B/2)', '(-A , -B)'],
      correctIndex: 0,
    ),
    MatchFixture(
      id: 'm3',
      title: 'كأس العلوم — قوانين الحركة',
      subject: 'الفيزياء',
      question: 'وحدة قياس القوة في النظام الدولي هي:',
      options: ['الجول', 'النيوتن', 'الواط'],
      correctIndex: 1,
    ),
    MatchFixture(
      id: 'm4',
      title: 'نصف النهائي — التفاعلات الكيميائية',
      subject: 'الكيمياء',
      question: 'العامل الذي يحفظ الكتلة في المعادلة الكيميائية الموزونة هو:',
      options: ['تساوي عدد الذرات', 'زيادة الحرارة', 'تغيير الضغط'],
      correctIndex: 0,
    ),
    MatchFixture(
      id: 'm5',
      title: 'مواجهة الأحياء — التغذية والهضم',
      subject: 'الأحياء',
      question: 'العضو الرئيسي المسؤول عن امتصاص معظم الغذاء المهضوم هو:',
      options: ['المعدة', 'الأمعاء الدقيقة', 'المريء'],
      correctIndex: 1,
    ),
    MatchFixture(
      id: 'm6',
      title: 'نهائي الأبطال — القواعد والمفردات',
      subject: 'الإنكليزي',
      question: 'Choose the correct form: "If he trains hard, he ___ win."',
      options: ['will', 'would', 'was'],
      correctIndex: 0,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _ovr = prefs.getInt('ovr') ?? 70;
      _fitness = prefs.getInt('fitness') ?? 65;
      _streakDays = prefs.getInt('streak') ?? 1;
      _playerName = prefs.getString('playerName') ?? 'حسين';
      _clubName = prefs.getString('clubName') ?? 'نادي الخامس الملكي';
      _position = prefs.getString('position') ?? 'RW / ST';
      for (final key in _subjectScores.keys.toList()) {
        _subjectScores[key] = prefs.getInt('score_$key') ?? _subjectScores[key]!;
      }
      for (final m in _matches) {
        m.result = prefs.getString('match_${m.id}') ?? 'لم تُلعب';
      }
      _loaded = true;
    });
  }

  Future<void> _saveProgress() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('ovr', _ovr);
    await prefs.setInt('fitness', _fitness);
    await prefs.setInt('streak', _streakDays);
    await prefs.setString('playerName', _playerName);
    await prefs.setString('clubName', _clubName);
    await prefs.setString('position', _position);
    for (final entry in _subjectScores.entries) {
      await prefs.setInt('score_${entry.key}', entry.value);
    }
    for (final m in _matches) {
      await prefs.setString('match_${m.id}', m.result);
    }
  }

  void _editPlayerCard() {
    final nameCtrl = TextEditingController(text: _playerName);
    final clubCtrl = TextEditingController(text: _clubName);
    final posCtrl = TextEditingController(text: _position);

    showDialog(
      context: context,
      builder: (ctx) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: const Text('تخصيص بطاقة اللاعب'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'اسم اللاعب'),
              ),
              TextField(
                controller: clubCtrl,
                decoration: const InputDecoration(labelText: 'اسم النادي'),
              ),
              TextField(
                controller: posCtrl,
                decoration: const InputDecoration(labelText: 'المركز (مثلاً: RW, CAM, ST)'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () async {
                setState(() {
                  if (nameCtrl.text.trim().isNotEmpty) {
                    _playerName = nameCtrl.text.trim();
                  }
                  if (clubCtrl.text.trim().isNotEmpty) {
                    _clubName = clubCtrl.text.trim();
                  }
                  if (posCtrl.text.trim().isNotEmpty) {
                    _position = posCtrl.text.trim();
                  }
                });
                await _saveProgress();
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('حفظ'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _resetSeason() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    setState(() {
      _ovr = 70;
      _fitness = 65;
      _streakDays = 0;
      _subjectScores.updateAll((key, value) {
        switch (key) {
          case 'الرياضيات':
            return 55;
          case 'الفيزياء':
            return 65;
          case 'الكيمياء':
            return 60;
          case 'الأحياء':
            return 58;
          default:
            return 70;
        }
      });
      for (final m in _matches) {
        m.result = 'لم تُلعب';
      }
    });
  }

  void _playMatch(MatchFixture match) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(match.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(match.question),
                const SizedBox(height: 14),
                ...List.generate(match.options.length, (i) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: SizedBox(
                      width: double.infinity,
                      child: FilledButton.tonal(
                        onPressed: () async {
                          final won = i == match.correctIndex;
                          setState(() {
                            match.result = won ? 'فوز' : 'خسارة';
                            final prev = _subjectScores[match.subject] ?? 50;
                            if (won) {
                              _subjectScores[match.subject] = (prev + 12).clamp(0, 100);
                              _ovr = (_ovr + 3).clamp(1, 99);
                              _streakDays += 1;
                            } else {
                              _subjectScores[match.subject] = (prev + 3).clamp(0, 100);
                              _ovr = (_ovr + 1).clamp(1, 99);
                            }
                          });
                          await _saveProgress();
                          if (ctx.mounted) Navigator.pop(ctx);
                        },
                        child: Text(match.options[i]),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  String get _weakestSubject {
    final entries = _subjectScores.entries.toList()
      ..sort((a, b) => a.value.compareTo(b.value));
    return entries.first.key;
  }

  String get _coachAdvice {
    final avgStudy = _subjectScores.values.reduce((a, b) => a + b) / _subjectScores.length;
    if (_fitness - avgStudy > 15) {
      return 'توازن المدرب: لياقتك أعلى من جاهزية الدراسة. ركّز اليوم على $_weakestSubject قبل التمرين المسائي.';
    }
    if (avgStudy - _fitness > 15) {
      return 'توازن المدرب: مستواك الدراسي متقدم، أضف حصة تحمل 15 دقيقة + إطالة لاستعادة التوازن.';
    }
    return 'أداء متوازن! ابدأ بمباراة $_weakestSubject لرفع التقييم ثم اختم بتدريب رشاقة.';
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final wins = _matches.where((m) => m.result == 'فوز').length;
    final tabs = [
      _matchesTab(wins),
      _coachTab(),
      _trophiesTab(wins),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('THE CHAMPION', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('كن بطل الملعب... وكن بطل مستقبلك.', style: TextStyle(fontSize: 12)),
            ],
          ),
          actions: [
            IconButton(
              tooltip: 'تعديل البطاقة',
              onPressed: _editPlayerCard,
              icon: const Icon(Icons.badge),
            ),
            IconButton(
              tooltip: 'موسم جديد',
              onPressed: _resetSeason,
              icon: const Icon(Icons.restart_alt),
            ),
          ],
        ),
        body: tabs[_tab],
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (i) => setState(() => _tab = i),
          destinations: const [
            NavigationDestination(icon: Icon(Icons.sports_soccer), label: 'المباريات'),
            NavigationDestination(icon: Icon(Icons.psychology), label: 'المدرب الذكي'),
            NavigationDestination(icon: Icon(Icons.emoji_events), label: 'الجوائز'),
          ],
        ),
      ),
    );
  }

  Widget _matchesTab(int wins) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFF123524),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _playerName,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        Text('$_clubName • المركز: $_position'),
                      ],
                    ),
                    CircleAvatar(
                      radius: 28,
                      backgroundColor: Colors.amber,
                      child: Text(
                        '$_ovr',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('الفوز: $wins  •  السلسلة: $_streakDays يوم  •  اللياقة: $_fitness'),
                    FilledButton(
                      onPressed: () async {
                        setState(() {
                          _fitness = (_fitness + 5).clamp(0, 100);
                          _ovr = (_ovr + 1).clamp(1, 99);
                        });
                        await _saveProgress();
                      },
                      child: const Text('+لياقة'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ..._matches.map(
          (m) => Card(
            child: ListTile(
              title: Text(m.title),
              subtitle: Text('${m.subject} • الحالة: ${m.result}'),
              trailing: FilledButton(
                onPressed: () => _playMatch(m),
                child: const Text('العب'),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _coachTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('توصية المدرب الذكي', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(_coachAdvice),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        ..._subjectScores.entries.map(
          (e) => Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e.key, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text('${e.value}%'),
                    ],
                  ),
                  const SizedBox(height: 6),
                  LinearProgressIndicator(value: e.value / 100),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _trophiesTab(int wins) {
    final trophies = [
      ('شارة البداية', 'إكمال أول مباراة دراسية', _ovr >= 71),
      ('قناص الخامس', 'تحقيق فوز واحد على الأقل في المباريات', wins >= 1),
      ('بطل التوازن', 'الوصول إلى تقييم 80 OVR أو أكثر', _ovr >= 80),
      ('أسطورة الموسم', 'سلسلة التزام 7 أيام متتالية', _streakDays >= 7),
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: trophies.map((t) {
        return Card(
          child: ListTile(
            leading: Icon(
              Icons.emoji_events,
              color: t.$3 ? Colors.amber : Colors.grey,
              size: 32,
            ),
            title: Text(t.$1),
            subtitle: Text(t.$2),
            trailing: Text(t.$3 ? 'مفتوح' : 'مغلق'),
          ),
        );
      }).toList(),
    );
  }
}
