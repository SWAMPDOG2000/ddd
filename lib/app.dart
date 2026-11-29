import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme.dart';
import 'home/home_shell.dart';

class ImanlyApp extends StatefulWidget {
  const ImanlyApp({super.key});

  @override
  State<ImanlyApp> createState() => _ImanlyAppState();
}

class _ImanlyAppState extends State<ImanlyApp> {
  @override
  void initState() {
    super.initState();
    initializeDateFormatting('tr_TR');
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Imanly',
      debugShowCheckedModeBanner: false,
      theme: ImanlyTheme.light(),
      darkTheme: ImanlyTheme.dark(),
      locale: const Locale('tr', 'TR'),
      home: const HomeShell(),
    );
  }
}
