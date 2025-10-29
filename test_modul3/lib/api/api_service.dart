import 'dart:convert';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 15),
    sendTimeout: const Duration(seconds: 15),
  ));

  // -------------------------------
  // 1️⃣ Eksperimen Performa HTTP Library
  // -------------------------------

  // versi HTTP
  Future<String> fetchAffirmationHttp() async {
    final stopwatch = Stopwatch()..start();
    final url = Uri.parse('https://www.affirmations.dev/');
    
    try {
      print('🌐 Making HTTP request to: ${url.toString()}');
      final response = await http.get(url).timeout(const Duration(seconds: 15));
      stopwatch.stop();
      print('✅ HTTP Response Time: ${stopwatch.elapsedMilliseconds} ms');
      print('📊 HTTP Status Code: ${response.statusCode}');

      if (response.statusCode == 200) {
        try {
          final data = jsonDecode(response.body);
          if (data['affirmation'] != null) {
            print('✅ Successfully fetched affirmation');
            return data['affirmation'];
          } else {
            throw Exception('Invalid response format: missing affirmation field');
          }
        } on FormatException catch (e) {
          print('❌ JSON parsing error: $e');
          throw Exception('Invalid JSON response from server');
        }
      } else {
        print('❌ HTTP Error: ${response.statusCode}');
        throw Exception('Server returned error ${response.statusCode}');
      }
    } on http.ClientException catch (e) {
      print('❌ Network connection error: $e');
      throw Exception('Network Error: Unable to connect to server. Please check your internet connection.');
    } on TimeoutException catch (e) {
      print('❌ Request timeout: $e');
      throw Exception('Request Timeout: Server took too long to respond. Please try again.');
    } on FormatException catch (e) {
      print('❌ URL format error: $e');
      throw Exception('Invalid URL format');
    } catch (e) {
      print('❌ Unexpected error: $e');
      throw Exception('Unexpected error occurred: $e');
    }
  }

  // versi DIO
  Future<String> fetchAffirmationDio() async {
    final stopwatch = Stopwatch()..start();
    
    try {
      print('🌐 Making DIO request to: https://www.affirmations.dev/');
      final response = await _dio.get('https://www.affirmations.dev/');
      stopwatch.stop();
      print('✅ DIO Response Time: ${stopwatch.elapsedMilliseconds} ms');
      print('📊 DIO Status Code: ${response.statusCode}');
      print('📄 DIO Response Data: ${response.data}');

      if (response.statusCode == 200) {
        if (response.data != null && response.data['affirmation'] != null) {
          print('✅ Successfully fetched affirmation via DIO');
          return response.data['affirmation'];
        } else {
          throw Exception('Invalid response format: missing affirmation field');
        }
      } else {
        print('❌ DIO Error: ${response.statusCode}');
        throw Exception('Server returned error ${response.statusCode}');
      }
    } on DioException catch (e) {
      print('❌ DIO Exception: ${e.message}');
      print('🔍 DIO Error Type: ${e.type}');
      
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          throw Exception('Request Timeout: Server took too long to respond. Please try again.');
        case DioExceptionType.connectionError:
          throw Exception('Network Error: Unable to connect to server. Please check your internet connection.');
        case DioExceptionType.badResponse:
          throw Exception('Server Error: ${e.response?.statusCode} - ${e.response?.statusMessage}');
        case DioExceptionType.cancel:
          throw Exception('Request was cancelled');
        case DioExceptionType.unknown:
          throw Exception('Unknown network error: ${e.message}');
        default:
          throw Exception('DIO Error: ${e.message}');
      }
    } catch (e) {
      print('❌ Unexpected DIO error: $e');
      throw Exception('Unexpected error occurred: $e');
    }
  }

  // -------------------------------
  // 2️⃣ Analisis Error Handling & Logging - HTTP vs DIO Comparison
  // -------------------------------

  // HTTP Error Handling Analysis
  Future<Map<String, dynamic>> analyzeHttpErrors() async {
    print('=== 📊 HTTP Error Analysis ===');
    final results = <String, dynamic>{};
    
    // Test 1: Invalid URL
    try {
      print('🔍 Testing HTTP with invalid URL...');
      final url = Uri.parse('https://invalid.api.test');
      final response = await http.get(url).timeout(const Duration(seconds: 5));
      results['invalid_url'] = 'Unexpected success: ${response.statusCode}';
    } catch (e) {
      results['invalid_url'] = 'HTTP Error: ${e.runtimeType} - ${e.toString()}';
      print('❌ HTTP Invalid URL Error: ${e.runtimeType} - $e');
    }
    
    // Test 2: Timeout
    try {
      print('🔍 Testing HTTP timeout...');
      final url = Uri.parse('https://httpbin.org/delay/10');
      final response = await http.get(url).timeout(const Duration(seconds: 2));
      results['timeout'] = 'Unexpected success: ${response.statusCode}';
    } catch (e) {
      results['timeout'] = 'HTTP Timeout: ${e.runtimeType} - ${e.toString()}';
      print('❌ HTTP Timeout Error: ${e.runtimeType} - $e');
    }
    
    // Test 3: 404 Error
    try {
      print('🔍 Testing HTTP 404...');
      final url = Uri.parse('https://httpbin.org/status/404');
      final response = await http.get(url);
      results['404_error'] = 'HTTP 404: ${response.statusCode} - ${response.body}';
      print('📊 HTTP 404 Response: ${response.statusCode}');
    } catch (e) {
      results['404_error'] = 'HTTP 404 Exception: ${e.runtimeType} - $e';
      print('❌ HTTP 404 Error: ${e.runtimeType} - $e');
    }
    
    // Test 4: Network Unreachable
    try {
      print('🔍 Testing HTTP network unreachable...');
      final url = Uri.parse('http://192.168.1.999:8080/test');
      final response = await http.get(url).timeout(const Duration(seconds: 3));
      results['network_unreachable'] = 'Unexpected success: ${response.statusCode}';
    } catch (e) {
      results['network_unreachable'] = 'HTTP Network Error: ${e.runtimeType} - ${e.toString()}';
      print('❌ HTTP Network Error: ${e.runtimeType} - $e');
    }
    
    return results;
  }

  // DIO Error Handling Analysis
  Future<Map<String, dynamic>> analyzeDioErrors() async {
    print('=== 📊 DIO Error Analysis ===');
    final results = <String, dynamic>{};
    
    // Test 1: Invalid URL
    try {
      print('🔍 Testing DIO with invalid URL...');
      final response = await _dio.get('https://invalid.api.test');
      results['invalid_url'] = 'Unexpected success: ${response.statusCode}';
    } on DioException catch (e) {
      results['invalid_url'] = 'DIO Error: ${e.type} - ${e.message}';
      print('❌ DIO Invalid URL Error: ${e.type} - ${e.message}');
    } catch (e) {
      results['invalid_url'] = 'DIO Unexpected Error: ${e.runtimeType} - $e';
      print('❌ DIO Unexpected Error: ${e.runtimeType} - $e');
    }
    
    // Test 2: Timeout
    try {
      print('🔍 Testing DIO timeout...');
      final response = await _dio.get('https://httpbin.org/delay/10');
      results['timeout'] = 'Unexpected success: ${response.statusCode}';
    } on DioException catch (e) {
      results['timeout'] = 'DIO Timeout: ${e.type} - ${e.message}';
      print('❌ DIO Timeout Error: ${e.type} - ${e.message}');
    } catch (e) {
      results['timeout'] = 'DIO Unexpected Error: ${e.runtimeType} - $e';
      print('❌ DIO Unexpected Error: ${e.runtimeType} - $e');
    }
    
    // Test 3: 404 Error
    try {
      print('🔍 Testing DIO 404...');
      final response = await _dio.get('https://httpbin.org/status/404');
      results['404_error'] = 'DIO 404: ${response.statusCode} - ${response.data}';
      print('📊 DIO 404 Response: ${response.statusCode}');
    } on DioException catch (e) {
      results['404_error'] = 'DIO 404 Exception: ${e.type} - ${e.message}';
      print('❌ DIO 404 Error: ${e.type} - ${e.message}');
    } catch (e) {
      results['404_error'] = 'DIO Unexpected Error: ${e.runtimeType} - $e';
      print('❌ DIO Unexpected Error: ${e.runtimeType} - $e');
    }
    
    // Test 4: Network Unreachable
    try {
      print('🔍 Testing DIO network unreachable...');
      final response = await _dio.get('http://192.168.1.999:8080/test');
      results['network_unreachable'] = 'Unexpected success: ${response.statusCode}';
    } on DioException catch (e) {
      results['network_unreachable'] = 'DIO Network Error: ${e.type} - ${e.message}';
      print('❌ DIO Network Error: ${e.type} - ${e.message}');
    } catch (e) {
      results['network_unreachable'] = 'DIO Unexpected Error: ${e.runtimeType} - $e';
      print('❌ DIO Unexpected Error: ${e.runtimeType} - $e');
    }
    
    return results;
  }

  // Compare HTTP vs DIO Error Handling
  Future<Map<String, dynamic>> compareErrorHandling() async {
    print('=== 🔄 Comparing HTTP vs DIO Error Handling ===');
    
    final httpResults = await analyzeHttpErrors();
    final dioResults = await analyzeDioErrors();
    
    final comparison = <String, dynamic>{
      'http_results': httpResults,
      'dio_results': dioResults,
      'comparison_summary': <String, String>{},
    };
    
    // Compare each test case
    for (final testCase in httpResults.keys) {
      final httpError = httpResults[testCase].toString();
      final dioError = dioResults[testCase].toString();
      
      comparison['comparison_summary'][testCase] = '''
HTTP: $httpError
DIO:  $dioError
Difference: ${httpError != dioError ? 'Different error handling' : 'Similar error handling'}
''';
    }
    
    print('✅ Error handling comparison completed');
    return comparison;
  }

  // Legacy methods for backward compatibility
  Future<String> fetchBrokenHttp() async {
    final url = Uri.parse('https://invalid.api.test');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        return 'Success';
      } else {
        throw Exception('HTTP Error ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Handled HTTP Error: $e');
    }
  }

  Future<String> fetchBrokenDio() async {
    try {
      await _dio.get('https://invalid.api.test');
      return 'Success';
    } on DioException catch (e) {
      print('DIO LOG Error → ${e.message}');
      throw Exception('Handled DIO Error: ${e.message}');
    }
  }

  // -------------------------------
  // 3️⃣ Eksperimen Async Handling
  // -------------------------------

  // async–await version
  Future<Map<String, dynamic>> getMoodInsightAsync() async {
    print('=== 🌤️ Async–Await Version ===');
    
    try {
      print('🌐 Fetching weather data...');
      final weather = await _dio.get(
          'https://api.open-meteo.com/v1/forecast?latitude=-7.9839&longitude=112.6214&current_weather=true');
      
      print('🌐 Fetching quote data...');
      final quote = await _dio.get('https://zenquotes.io/api/random');
      
      // Validate weather data
      if (weather.data == null || weather.data['current_weather'] == null) {
        throw Exception('Invalid weather data received');
      }
      
      // Validate quote data
      if (quote.data == null || quote.data is! List || quote.data.isEmpty) {
        throw Exception('Invalid quote data received');
      }
      
      final result = {
        'temperature': weather.data['current_weather']['temperature'],
        'quote': quote.data[0]['q'],
      };
      
      print('✅ Successfully fetched mood insight data');
      return result;
      
    } on DioException catch (e) {
      print('❌ DIO Error in getMoodInsightAsync: ${e.message}');
      switch (e.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.sendTimeout:
          throw Exception('Request Timeout: Please check your internet connection and try again.');
        case DioExceptionType.connectionError:
          throw Exception('Network Error: Unable to connect to weather/quote services.');
        case DioExceptionType.badResponse:
          throw Exception('Server Error: ${e.response?.statusCode}');
        default:
          throw Exception('Network Error: ${e.message}');
      }
    } catch (e) {
      print('❌ Error in getMoodInsightAsync: $e');
      throw Exception('Failed to fetch mood insight: $e');
    }
  }

  // callback chaining version
  void getMoodInsightCallback(
      Function(Map<String, dynamic>) onSuccess, Function(String) onError) {
    print('=== 🔗 Callback Chaining Version ===');
    
    _dio
        .get('https://api.open-meteo.com/v1/forecast?latitude=-7.9839&longitude=112.6214&current_weather=true')
        .then((weather) {
      print('✅ Weather data received');
      
      // Validate weather data
      if (weather.data == null || weather.data['current_weather'] == null) {
        onError('Invalid weather data received');
        return;
      }
      
      _dio.get('https://zenquotes.io/api/random').then((quote) {
        print('✅ Quote data received');
        
        // Validate quote data
        if (quote.data == null || quote.data is! List || quote.data.isEmpty) {
          onError('Invalid quote data received');
          return;
        }
        
        final result = {
          'temperature': weather.data['current_weather']['temperature'],
          'quote': quote.data[0]['q'],
        };
        
        print('✅ Successfully fetched mood insight via callback');
        onSuccess(result);
      }).catchError((err) {
        print('❌ Quote fetch error: $err');
        onError('Failed to fetch quote: $err');
      });
    }).catchError((err) {
      print('❌ Weather fetch error: $err');
      onError('Failed to fetch weather: $err');
    });
  }
}
