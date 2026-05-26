import 'package:flutter/material.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key, required this.type});
  final String type;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_title)),
      body: const Center(child: Text('暂无记录')),
    );
  }

  String get _title => switch (type) {
        'bazi' => '八字记录',
        'ziwei' => '紫微记录',
        'divination' => '占卜记录',
        'tarot' => '塔罗记录',
        _ => '全部记录',
      };
}
