import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../api_controller.dart';

class DailyJournalPage extends StatelessWidget {
  const DailyJournalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(ApiController());

    return Scaffold(
      backgroundColor: Colors.cyan.shade50,
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text("Daily Journal – API Experiments"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Obx(() {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ElevatedButton(
                onPressed: ctrl.loadAffirmationHttp,
                child: const Text('Fetch Affirmation (HTTP)'),
              ),
              ElevatedButton(
                onPressed: ctrl.loadAffirmationDio,
                child: const Text('Fetch Affirmation (DIO)'),
              ),
              ElevatedButton(
                onPressed: ctrl.loadAsyncMood,
                child: const Text('Async–Await (Weather + Quote)'),
              ),
              ElevatedButton(
                onPressed: ctrl.loadCallbackMood,
                child: const Text('Callback Chaining (Weather + Quote)'),
              ),
              const SizedBox(height: 20),
              if (ctrl.loading.value)
                const Center(child: CircularProgressIndicator()),
              Text('🧘 Affirmation: ${ctrl.affirmation.value}',
                  style: const TextStyle(fontSize: 16)),
              Text('💬 Quote: ${ctrl.quote.value}',
                  style: const TextStyle(fontSize: 16)),
              Text('🌡 Temp: ${ctrl.temperature.value} °C',
                  style: const TextStyle(fontSize: 16)),
              if (ctrl.error.isNotEmpty)
                Text('⚠️ Error: ${ctrl.error.value}',
                    style: const TextStyle(color: Colors.red)),
            ],
          );
        }),
      ),
    );
  }
}
