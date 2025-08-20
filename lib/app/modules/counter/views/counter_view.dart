import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/counter_controller.dart';

class CounterView extends GetView<CounterController> {
  CounterView({super.key});
  CounterController c = Get.put(CounterController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CounterView'), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => Text('Hitungan ke: ${c.count.value}',
            style: TextStyle(fontSize: c.count.toDouble()),
            ),
            ),
            ElevatedButton(onPressed: c.increment, child: Text('Tambah')),
            ElevatedButton(onPressed: c.decrement, child: Text('Kurang')),
          ],
        ),
      ),
    );
  }
}
