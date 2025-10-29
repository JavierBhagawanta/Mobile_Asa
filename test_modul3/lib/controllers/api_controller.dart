import 'package:get/get.dart';
import '../api/api_service.dart';

class ApiController extends GetxController {
  final api = ApiService();

  var affirmation = ''.obs;
  var quote = ''.obs;
  var temperature = ''.obs;
  var loading = false.obs;
  var error = ''.obs;

  // HTTP
  Future<void> loadAffirmationHttp() async {
    try {
      loading.value = true;
      affirmation.value = await api.fetchAffirmationHttp();
    } catch (e) {
      error.value = e.toString();
    } finally {
      loading.value = false;
    }
  }

  // DIO
  Future<void> loadAffirmationDio() async {
    try {
      loading.value = true;
      affirmation.value = await api.fetchAffirmationDio();
    } catch (e) {
      error.value = e.toString();
    } finally {
      loading.value = false;
    }
  }

  // Async–await
  Future<void> loadAsyncMood() async {
    try {
      loading.value = true;
      final result = await api.getMoodInsightAsync();
      temperature.value = result['temperature'].toString();
      quote.value = result['quote'];
    } catch (e) {
      error.value = e.toString();
    } finally {
      loading.value = false;
    }
  }

  // Callback chaining
  void loadCallbackMood() {
    loading.value = true;
    api.getMoodInsightCallback((result) {
      temperature.value = result['temperature'].toString();
      quote.value = result['quote'];
      loading.value = false;
    }, (err) {
      error.value = err;
      loading.value = false;
    });
  }
}
