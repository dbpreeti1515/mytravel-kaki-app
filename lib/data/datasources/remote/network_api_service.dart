import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../../../utils/constants/enums.dart';
import '../local/user_prefrence.dart';
import '../../../utils/components/snackbar/app_snackbar.dart';

import '../../exceptions/app_exception.dart';
import '../../../utils/extensions/extensions.dart';

typedef MapSS = Map<String, String>;
typedef ResponseType = Map<String, dynamic>;
typedef MapSD = Map<String, dynamic>;

class NetworkApiServices {
  // -- Method to build the full URL with query parameters
  Future<Uri> buildUri(
    Uri uri,
    Map<String, String>? queryParams,
  ) async {
    // final uri = Uri.parse(baseUrl + endpoint);
    if (queryParams != null) {
      return uri.replace(queryParameters: queryParams);
    }
    return uri;
  }

  // SEND HTTP REQUEST WITH HEADER
  Future<MapSD> sendHttpRequest({
    required Uri url,
    required HttpMethod method,
    bool includeHeaders = true,
    MapSS? body,
    Map<String, String>? queryParams,
  }) async {
    final uri = url;
    if (body != null) (body).log(uri.path);
    dynamic responseJson;
    final getHeader = await UserPreferences().getHeader();

    try {
      late final http.Request request;
      switch (method) {
        case HttpMethod.get:
          request = http.Request('GET', uri);
          request.headers.addAll(getHeader);
          break;
        case HttpMethod.post:
          request = http.Request('POST', uri);
          if (body != null) {
            request.bodyFields = body;
          }
          request.headers.addAll(getHeader);
          break;
        case HttpMethod.put:
          request = http.Request('PUT', uri);
          request.body = json.encode(body);
          request.headers.addAll(getHeader);
          break;
        case HttpMethod.delete:
          request = http.Request('DELETE', uri);
          if (body != null) {
            request.bodyFields = body;
          }
          request.headers.addAll(getHeader);
          break;
      }
      // request.headers.log("Header");
      http.StreamedResponse streamedResponse =
          await request.send().timeout(const Duration(seconds: 30));
      http.Response response = await http.Response.fromStream(streamedResponse);
      //  response.body.log(uri.path);

      // log("--------------------ds ${response.statusCode}-----//////////////////////");
      responseJson = errorHandling(response);
      (response.statusCode).log(response.request!.url.path.toString());
      return responseJson;
    } on SocketException {
      throw FetchDataException("No Internet Connection");
    } on TimeoutException {
      AppSnackBar.showToast(
        message:
            "We are unable to connect to the server. Please try again later.",
      );
      throw FetchDataException("Request timed out. Please try again later.");
    }
  }

  // SEND HTTP REQUEST WITHOUT HEADER
  Future sendHttpRequestWithoutToken({
    required Uri url,
    required HttpMethod method,
    MapSS? body,
  }) async {
    final uri = url;
    if (body != null) (body).log(uri.path);
    dynamic responseJson;
    try {
      late final http.Request request;
      switch (method) {
        case HttpMethod.get:
          request = http.Request('GET', uri);
          break;
        case HttpMethod.post:
          request = http.Request('POST', uri);
          if (body != null) {
            request.bodyFields = body;
          }
          break;
        case HttpMethod.put:
          request = http.Request('PUT', uri);
          request.body = json.encode(body);
          break;
        case HttpMethod.delete:
          request = http.Request('DELETE', uri);
          if (body != null) {
            request.bodyFields = body;
          }
          break;
      }
      request.headers.addAll({'Accept': 'application/json'});
      http.StreamedResponse streamedResponse = await request.send();
      http.Response response = await http.Response.fromStream(streamedResponse);
      response.body.log();
      (response.statusCode).log(response.request!.url.path.toString());
      //return _handleResponse(response);
      responseJson = errorHandling(response);
      return responseJson;
    } on SocketException {
      throw FetchDataException("No Internet Connection");
    }
  }

  // Method to send a multipart request with both data and a file
  Future<Map<String, dynamic>> sendMultipartRequest({
    required Uri url,
    Map<String, XFile>? file,
    Map<String, String>? data,
    bool includeHeader = true,
  }) async {
    if (data != null) (data).toString().log(url.path);
    final request = http.MultipartRequest("POST", url);

    if (data != null) {
      request.fields.addAll(data);
    }

    // Add headers
    if (includeHeader) {
      final getHeader = await UserPreferences().getHeader();
      request.headers.addAll(getHeader);
    }
    //  else {
    //   request.headers.addAll({
    //     'Accept': 'application/json',
    //     'Content-Type': 'multipart/form-data',
    //   });
    // }

    if (file != null) {
      for (var entries in file.entries) {
        var data = entries.value;
        final fileStream = http.ByteStream(data.openRead());
        final fileLength = await data.length();
        final multipartFile = http.MultipartFile(
          entries.key,
          fileStream,
          fileLength,
          filename: data.path.split('/').last,
        );
        request.files.add(multipartFile);
      }
    }

    try {
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      // response.body.log();
      final responseJson = errorHandling(response);
      response.statusCode.log(response.request!.url.path.toString());
      return responseJson;
    } on SocketException {
      throw FetchDataException("No Internet Connection");
    }
  }

// for using to
  Future<dynamic> sendHttpRequest0({
    required Uri url,
    required HttpMethod method,
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParams,
    List<Map<String, dynamic>>? files, // List of file maps
    Map<String, String>? headers,
    bool useToken = false,
  }) async {
    // Check for internet connection
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      throw FetchDataException(
          "No Internet Connection. Please check your network settings.");
    }

    // Append query params if any
    final uri = queryParams != null && queryParams.isNotEmpty
        ? url.replace(queryParameters: {
            ...url.queryParameters,
            ...queryParams,
          })
        : url;

    print('🌐 Full URI: $uri');

    // Get headers
    Map<String, String> requestHeaders = headers ?? {};

    if (headers == null && useToken) {
      requestHeaders =
          await UserPreferences().getHeader(); // from local storage
    }

    print('📦 Final Headers: $requestHeaders');

    try {
      http.BaseRequest request;

      // If files are present, use Multipart request
      if (files != null && files.isNotEmpty) {
        print('📁 Preparing Multipart Request...');
        if (method == HttpMethod.get) {
          throw FetchDataException(
              "GET method is not supported for multipart requests.");
        }

        final multipartRequest = http.MultipartRequest(method.name, uri)
          ..headers.addAll(requestHeaders);

        // Add body
        body?.forEach((key, value) {
          multipartRequest.fields[key] = value.toString();
        });

        // Add files
        for (var fileMap in files) {
          for (var entry in fileMap.entries) {
            final key = entry.key;
            final path = entry.value;
            print("🖼️ Adding file to multipart - key: $key, path: $path");
            multipartRequest.files
                .add(await http.MultipartFile.fromPath(key, path));
          }
        }

        print("🧾 Multipart Fields: ${multipartRequest.fields}");
        request = multipartRequest;
      } else {
        print('📤 Preparing JSON Request...');
        final httpRequest = http.Request(method.name, uri)
          ..headers.addAll(requestHeaders);

        if (method != HttpMethod.get && body != null) {
          httpRequest.headers["Content-Type"] = "application/json";
          httpRequest.body = jsonEncode(body);
          print("🧾 JSON Body: ${httpRequest.body}");
        }

        request = httpRequest;
      }

      print("🚀 Sending ${method.name} request to: $uri");
      final streamedResponse =
          await request.send().timeout(const Duration(seconds: 30));
      final response = await http.Response.fromStream(streamedResponse);

      print("📬 Status Code: ${response.statusCode}");
      print("📨 Raw Response Body: ${response.body}");

      final responseJson = errorHandling(response);
      print("✅ Parsed Response JSON: $responseJson");

      return responseJson;
    } on SocketException {
      throw FetchDataException("No Internet Connection");
    } on TimeoutException {
      throw FetchDataException("Request timed out. Please try again later.");
    } catch (e) {
      print('❌ Error occurred: $e');
      throw FetchDataException(e.toString());
    }
  }

  // ERROR HANDLING
  Map<String, dynamic> errorHandling(http.Response response) {
    final code = response.statusCode;
    dynamic responseJson = code != 500 ? jsonDecode(response.body) : null;
    switch (response.statusCode) {
      case 200:
        return responseJson;
      case 201:
        return responseJson;
      case 400:
      case 401:
      case 404:
        throw ApiException(responseJson['message']);
      case 500:
        throw InternalSeverException("");
      default:
        throw Exception('Failed to load data: ${response.statusCode}');
    }
  }
}
