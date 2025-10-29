import 'package:get/get.dart';
import '../api_service.dart';

class ApiController extends GetxController {
  final api = ApiService();

  var affirmation = ''.obs;
  var quote = ''.obs;
  var temperature = ''.obs;
  var loading = false.obs;
  var error = ''.obs;
  var errorComparisonResults = <String, dynamic>{}.obs;

  // HTTP
  Future<void> loadAffirmationHttp() async {
    try {
      loading.value = true;
      error.value = ''; // Clear previous errors
      affirmation.value = await api.fetchAffirmationHttp();
      print('✅ HTTP Affirmation loaded successfully');
    } catch (e) {
      error.value = e.toString();
      print('❌ HTTP Affirmation error: $e');
    } finally {
      loading.value = false;
    }
  }

  // DIO
  Future<void> loadAffirmationDio() async {
    try {
      loading.value = true;
      error.value = ''; // Clear previous errors
      affirmation.value = await api.fetchAffirmationDio();
      print('✅ DIO Affirmation loaded successfully');
    } catch (e) {
      error.value = e.toString();
      print('❌ DIO Affirmation error: $e');
    } finally {
      loading.value = false;
    }
  }

  // Async–await
  Future<void> loadAsyncMood() async {
    try {
      loading.value = true;
      error.value = ''; // Clear previous errors
      quote.value = ''; // Clear previous data
      temperature.value = ''; // Clear previous data
      
      final result = await api.getMoodInsightAsync();
      temperature.value = result['temperature'].toString();
      quote.value = result['quote'];
      print('✅ Async mood data loaded successfully');
    } catch (e) {
      error.value = e.toString();
      print('❌ Async mood error: $e');
    } finally {
      loading.value = false;
    }
  }

  // Callback chaining
  void loadCallbackMood() {
    loading.value = true;
    error.value = ''; // Clear previous errors
    quote.value = ''; // Clear previous data
    temperature.value = ''; // Clear previous data
    
    api.getMoodInsightCallback((result) {
      temperature.value = result['temperature'].toString();
      quote.value = result['quote'];
      loading.value = false;
      print('✅ Callback mood data loaded successfully');
    }, (err) {
      error.value = err;
      loading.value = false;
      print('❌ Callback mood error: $err');
    });
  }

  // Error Handling Comparison Methods
  Future<void> analyzeHttpErrors() async {
    try {
      loading.value = true;
      error.value = '';
      print('🔍 Starting HTTP error analysis...');
      final results = await api.analyzeHttpErrors();
      errorComparisonResults['http_analysis'] = results;
      print('✅ HTTP error analysis completed');
    } catch (e) {
      error.value = 'HTTP Analysis Error: $e';
      print('❌ HTTP analysis error: $e');
    } finally {
      loading.value = false;
    }
  }

  Future<void> analyzeDioErrors() async {
    try {
      loading.value = true;
      error.value = '';
      print('🔍 Starting DIO error analysis...');
      final results = await api.analyzeDioErrors();
      errorComparisonResults['dio_analysis'] = results;
      print('✅ DIO error analysis completed');
    } catch (e) {
      error.value = 'DIO Analysis Error: $e';
      print('❌ DIO analysis error: $e');
    } finally {
      loading.value = false;
    }
  }

  Future<void> compareErrorHandling() async {
    try {
      loading.value = true;
      error.value = '';
      print('🔄 Starting error handling comparison...');
      final results = await api.compareErrorHandling();
      errorComparisonResults.value = results;
      print('✅ Error handling comparison completed');
    } catch (e) {
      error.value = 'Comparison Error: $e';
      print('❌ Comparison error: $e');
    } finally {
      loading.value = false;
    }
  }
}
