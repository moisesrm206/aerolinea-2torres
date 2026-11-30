import 'package:flutter/material.dart';

class _Scratch extends StatelessWidget {
  const _Scratch({required this.data});

  final String data;

  @override
  Widget build(BuildContext context) {
    return const Text(
      'const text',
      style: TextStyle(color: Colors.blue),
    );
  }
}

class _Scratch2 extends StatelessWidget {
  const _Scratch2({required this.data});

  final String data;

  @override
  Widget build(BuildContext context) {
    return Text(
      data,
      style: const TextStyle(color: Colors.blue),
    );
  }
}
