import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';
import '../../../utils/constants/enums.dart';
import '../local/user_prefrence.dart';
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
    MapSS? body,
    MapSS? queryParams,
    Map<String, XFile>? files,
    String? id,
    bool includeHeaders = true,
    bool showToastOnError = true,
  }) async {
    // Process URL with ID and query parameters
    final processedUrl = _buildUrl(url, id, queryParams);
    log("👉 FINAL URL-----------------------: $processedUrl");

    try {
      if (files != null && files.isNotEmpty) {
        // Handle file upload requests
        return await _sendMultipartRequest(
          url: processedUrl,
          method: method,
          body: body,
          files: files,
          includeHeaders: includeHeaders,
          showToastOnError: showToastOnError,
        );
      } else {
        // Handle regular requests
        return await _sendRegularRequest(
          url: processedUrl,
          method: method,
          body: body,
          includeHeaders: includeHeaders,
          showToastOnError: showToastOnError,
        );
      }
    } on SocketException {
      Fluttertoast.showToast(msg: "No Internet Connection");
      throw FetchDataException("No Internet Connection");
    } on TimeoutException {
      Fluttertoast.showToast(msg: "Request timed out. Please try again later.");
      throw FetchDataException("Request timed out. Please try again later.");
    }
  }

  Uri _buildUrl(Uri url, String? id, MapSD? queryParams) {
    if (id != null && id.isNotEmpty) {
      final pathWithId = '${url.path}/$id';
      url = url.replace(path: pathWithId);
    }
    return queryParams != null
        ? Uri.https(url.authority, url.path, queryParams)
        : url;
  }

  // Private method to send regular HTTP requests
  Future<MapSD> _sendRegularRequest({
    required Uri url,
    required HttpMethod method,
    MapSS? body,
    bool includeHeaders = true,
    bool showToastOnError = true,
  }) async {
    final request = _createRequest(url, method, body);
    log("request: $request");
    if (includeHeaders) {
      final headers = await UserPreferences().getHeader();
      request.headers.addAll(headers);
    } else {
      request.headers.addAll({'Accept': 'application/json'});
    }

    request.headers.log("Headers");
    final response = await _sendAndHandleRequest(request);
    // return handleApiResponse(response);
    return handleApiResponse(response, showToastOnError: showToastOnError);
  }

  Future<http.Response> _sendAndHandleRequest(http.BaseRequest request) async {
    final streamedResponse =
        await request.send().timeout(const Duration(seconds: 30));
    return await http.Response.fromStream(streamedResponse);
  }

  MapSD handleApiResponse(http.Response response,
      {bool showToastOnError = true}) {
    try {
      final statusCode = response.statusCode;
      final responseJson = statusCode != 500 ? jsonDecode(response.body) : null;

      print("responseBody--------------------: ${response.body}");

      if (statusCode >= 200 && statusCode < 300) {
        print("responseBody--------------------: $statusCode");
        return responseJson;
      } else if (statusCode >= 400 && statusCode < 500) {
        if (responseJson != null && responseJson.containsKey('message')) {
          final dynamic message = responseJson['message'];
          String errorMessage = "An error occurred.";
          if (message is List && message.isNotEmpty) {
            errorMessage = message.join("\n");
          } else if (message is String) {
            errorMessage = message;
          }

          // 🔥 Show error message
          // Fluttertoast.showToast(msg: errorMessage);
          // 🔥 Conditionally show toast
          if (showToastOnError) {
            Fluttertoast.showToast(msg: errorMessage);
          }
          throw ApiException(errorMessage);
        } else {
          throw ApiException("An error occurred. Status code: $statusCode");
        }
      } else if (statusCode == 500) {
        throw InternalSeverException(
            "Internal server error. Please try again.");
      } else {
        throw Exception("Unexpected error. Status code: $statusCode");
      }
    } catch (e) {
      throw FetchDataException("Failed to process response: ${e.toString()}");
    }
  }

  // Private method to send multipart requests
  Future<MapSD> _sendMultipartRequest({
    required Uri url,
    required HttpMethod method,
    MapSS? body,
    required Map<String, XFile> files,
    bool includeHeaders = true,
    bool showToastOnError = true,
  }) async {
    final request = http.MultipartRequest(method.name.toUpperCase(), url);

    // Add fields to the request
    if (body != null) {
      request.fields.addAll(body);
    }

    // Add files to the request
    for (var entry in files.entries) {
      final file = entry.value;
      final fileStream = http.ByteStream(file.openRead());
      final fileLength = await file.length();
      final multipartFile = http.MultipartFile(
        entry.key,
        fileStream,
        fileLength,
        filename: file.path.split('/').last,
      );
      request.files.add(multipartFile);
    }

    // Add headers
    if (includeHeaders) {
      final headers = await UserPreferences().getHeader();
      request.headers.addAll(headers);
    } else {
      request.headers.addAll({'Accept': 'application/json'});
    }

    final response = await _sendAndHandleRequest(request);
    return handleApiResponse(response);
  }

  // Private helper to create a request for regular HTTP methods
  http.Request _createRequest(Uri url, HttpMethod method, MapSS? body) {
    final request = http.Request(method.name.toUpperCase(), url);
    if (body != null) {
      request.body = jsonEncode(body);
      request.headers['Content-Type'] = 'application/json';
    }

    // if (body != null) {
    //   if (method == HttpMethod.post || method == HttpMethod.delete) {
    //     // request.bodyFields = body;
    //     request.body = jsonEncode(body);
    //     request.headers['Content-Type'] = 'application/json';
    //   } else if (method == HttpMethod.put) {
    //     request.body = json.encode(body);
    //   }
    // }
    return request;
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
        case HttpMethod.patch:
          request = http.Request('PATCH', uri);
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
        print("URL------ $uri");
        final httpRequest = http.Request(method.name, uri)
          ..headers.addAll(requestHeaders);

        if (method != HttpMethod.get && body != null) {
          httpRequest.headers["Content-Type"] = "application/json";
          httpRequest.body = jsonEncode(body);
          print("🧾 JSON Body:--------- ${httpRequest.body}");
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
      case 403:
      case 404:
        throw ApiException(responseJson['message']);
      case 500:
        throw InternalSeverException("");
      default:
        throw Exception('Failed to load data: ${response.statusCode}');
    }
  }

  // Future sendHttpRequest1({
  //   required Uri url,
  //   required HttpMethod method,
  //   Map<String, dynamic>? body,
  //   Map<String, dynamic>? queryParams,
  //   String? id,
  //   bool useToken = false,
  // }) async {
  //   if (id != null) {
  //     url = Uri.parse(url.toString() + "/$id");
  //   }

  //   print('url: $url');

  //   final uri = _buildUrl(url, id, queryParams);
  //   print(uri);
  //   print(
  //       "(((((((((((((((((((((((((((((((((((((object)))))))))))))))))))))))))))))))))))))");
  //   if (body != null) (body).log(uri.path);
  //   dynamic responseJson;

  //   print(useToken);
  //   final getHeader = await UserPreferences().getHeader1(useToken);
  //   print(getHeader);
  //   try {
  //     late final http.Request request;
  //     switch (method) {
  //       case HttpMethod.get:
  //         request = http.Request('GET', uri);
  //         request.headers.addAll(getHeader);
  //         break;
  //       case HttpMethod.post:
  //         request = http.Request('POST', uri);
  //         if (body != null) {
  //           print("Request body before encoding: $body");

  //           request.body = jsonEncode(body); // Encode body as JSON
  //         }
  //         request.headers.addAll({
  //           ...getHeader,
  //           "Content-Type": "application/json", // Use JSON content-type
  //         });
  //         break;

  //       case HttpMethod.put:
  //         request = http.Request('PUT', uri);
  //         request.body = json.encode(body); // Encode body as JSON
  //         request.headers.addAll(getHeader);
  //         break;

  //       case HttpMethod.delete:
  //         request = http.Request('DELETE', uri);
  //         if (body != null) {
  //           request.body = jsonEncode(body); // Encode body as JSON
  //         }
  //         request.headers.addAll(getHeader);
  //         break;
  //       case HttpMethod.patch:
  //         request = http.Request('PATCH', uri);
  //         request.body = jsonEncode(body); // Encode body as JSON
  //         request.headers.addAll(getHeader);
  //         break;
  //     }

  //     request.headers.log("Header🎏🎎🎍🎋");
  //     http.StreamedResponse streamedResponse =
  //         await request.send().timeout(const Duration(seconds: 30));

  //     http.Response response = await http.Response.fromStream(streamedResponse);
  //     response.body.log(uri.path);
  //     print(response.statusCode);
  //     print(
  //         "responseJson ---------------------------- ${response.body} resssssssssssssssss");

  //     ///response handle
  //     responseJson = errorHandling(response);
  //     (response.statusCode).log(response.request!.url.path.toString());
  //     print(
  //         "responseJson ---------------------------- $responseJson resssssssssssssssss");
  //     return responseJson;
  //   } on SocketException {
  //     print(
  //         "responseJson -----------------444444----------- ${responseJson} resssssssssssssssss");

  //     throw FetchDataException("No Internet Connection");
  //   } on TimeoutException {
  //     print(
  //         "responseJson -----------------555555555----------- ${responseJson} resssssssssssssssss");

  //     throw FetchDataException("Request timed out. Please try again later.");
  //   } catch (e) {
  //     print(
  //         "responseJson -----------------66666666666----------- ${e.toString()} resssssssssssssssss");
  //     throw FetchDataException(e.toString());
  //   }
  // }
}
