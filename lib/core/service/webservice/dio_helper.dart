import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:fpdart/fpdart.dart';
import 'package:logger/logger.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../../../config/api_path.dart';
import '../../../config/constants.dart';
import '../../../features/splash/controllers/splash_controller.dart';
import '../../../main.dart';
import '../../errors/failure.dart';
import '../local_data_manager.dart';
import '../localization_service/localization_service.dart';

Logger logger = Logger();

enum _MethodType { post, get, put, patch, delete, download }

class ApiService {
  static const _connectTimeout = Duration(seconds: 30);
  static const _receiveTimeout = Duration(seconds: 30);
  static const _sendTimeout = Duration(seconds: 30);
  static bool _initialized = false;

  String get _acceptLanguage =>
      getIt<LocaleService>().handleLocaleInMain.languageCode;

  Map<String, String> get _commonHeaders => {
        'Accept-Language': _acceptLanguage,
        'Content-Type': Headers.jsonContentType,
        'Accept': Headers.jsonContentType,
      };

  Map<String, String> get _defaultHeaders {
    final token = dataManager.getToken();
    final hasValidToken =
        token != null && token.toString().trim().isNotEmpty;
    return {
      ..._commonHeaders,
      if (hasValidToken) 'Authorization': "Bearer $token",
    };
  }

  /// Headers without Authorization (for public endpoints that do not accept a token).
  Map<String, String> get _publicHeaders => _commonHeaders;

  static final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: _connectTimeout,
      receiveTimeout: _receiveTimeout,
      sendTimeout: _sendTimeout,
      baseUrl: ApiPath.baseurl,
      headers: {
        'Accept-Language': 'ar',
        'Content-Type': Headers.jsonContentType,
        'Accept': Headers.jsonContentType,
      },
    ),
  );

  static init() {
    (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient =
        () => HttpClient()..badCertificateCallback = (x, y, z) => true;

    if (_initialized) return;
    _initialized = true;

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers['Accept-Language'] =
              getIt<LocaleService>().handleLocaleInMain.languageCode;
          handler.next(options);
        },
      ),
    );
  }

  /// Headers for multipart requests (Content-Type is set by Dio).
  Map<String, String> get multipartHeaders {
    final token = dataManager.getToken();
    final hasValidToken =
        token != null && token.toString().trim().isNotEmpty;
    return {
      'Accept-Language': _acceptLanguage,
      'Accept': Headers.jsonContentType,
      if (hasValidToken) 'Authorization': 'Bearer $token',
    };
  }

  // POST method
  Future<T> post<T>({
    dynamic requestBody,
    Map<String, dynamic>? header,
    bool returnDataOnly = false,
    CancelToken? cancelToken,
    bool ignoreError = false,
    bool logging = true,
    Duration? sendTimeOut = _sendTimeout,
    Duration? receiveTimeout = _receiveTimeout,
    // bool automaticManageIndicator = true,
    required String url,
    Map<String, dynamic> additionalHeaders = const {},
    bool skipAuth = false,
  }) async {
    return _hitApi(
      cancelToken: cancelToken,
      url: url,
      header: header,
      returnDataOnly: returnDataOnly,
      methodType: _MethodType.post,
      requestBody: requestBody,
      logging: logging,
      additionalHeaders: additionalHeaders,
      receiveTimeout: receiveTimeout,
      ignoreError: ignoreError,
      sendTimeOut: sendTimeOut,
      skipAuth: skipAuth,
    );
  }

  Future<T> patch<T>({
    dynamic requestBody,
    Map<String, dynamic>? header,
    bool ignoreError = false,
    bool returnDataOnly = false,
    bool logging = true,
    bool waitError = false,
    CancelToken? cancelToken,
    Duration? sendTimeOut = _sendTimeout,
    Duration? receiveTimeout = _receiveTimeout,
    // bool automaticManageIndicator = true,
    required String url,
    Map<String, dynamic> additionalHeaders = const {},
  }) async {
    return _hitApi(
      cancelToken: cancelToken,
      url: url,
      header: header,
      returnDataOnly: returnDataOnly,
      methodType: _MethodType.patch,
      requestBody: requestBody,
      additionalHeaders: additionalHeaders,
      logging: logging,
      receiveTimeout: receiveTimeout,
      sendTimeOut: sendTimeOut,
    );
  }

  // PUT method
  Future<T> put<T>({
    dynamic requestBody,
    Map<String, dynamic>? header,
    bool returnDataOnly = false,
    bool logging = true,
    bool waitError = false,
    CancelToken? cancelToken,
    Duration? sendTimeOut = _sendTimeout,
    Duration? receiveTimeout = _receiveTimeout,
    bool automaticManageIndicator = true,
    required String url,
    Map<String, dynamic> additionalHeaders = const {},
  }) async {
    return _hitApi(
      cancelToken: cancelToken,
      url: url,
      header: header,
      returnDataOnly: returnDataOnly,
      methodType: _MethodType.put,
      requestBody: requestBody,
      additionalHeaders: additionalHeaders,
      logging: logging,
      receiveTimeout: receiveTimeout,
      sendTimeOut: sendTimeOut,
    );
  }

  Future<T> get<T>({
    required String url,
    bool returnDataOnly = false,
    bool automaticManageIndicator = true,
    dynamic queryParameters,
    Duration? sendTimeOut = _sendTimeout,
    CancelToken? cancelToken,
    bool logging = true,
    bool waitError = false,
    Duration? receiveTimeout = _receiveTimeout,
    bool ignoreError = false,
    Map<String, dynamic> additionalHeaders = const {},
    /// Set to true for public endpoints that do not use auth (e.g. mobile/colleges).
    bool skipAuth = false,
  }) async {
    return _hitApi(
      cancelToken: cancelToken,
      url: url,
      returnDataOnly: returnDataOnly,
      methodType: _MethodType.get,
      requestBody: queryParameters,
      additionalHeaders: additionalHeaders,
      logging: logging,
      receiveTimeout: receiveTimeout,
      sendTimeOut: sendTimeOut,
      skipAuth: skipAuth,
    );
  }

  Future<T> download<T>({
    required String url,
    CancelToken? cancelToken,
    bool waitError = false,
    dynamic queryParameters,
  }) async {
    return _hitApi(
      cancelToken: cancelToken,
      url: url,
      methodType: _MethodType.download,
      returnDataOnly: false,
      requestBody: queryParameters,
      receiveTimeout: Duration.zero,
      sendTimeOut: Duration.zero,
    );
  }

  Future<void> downloadToFile({
    required String url,
    required String savePath,
    CancelToken? cancelToken,
  }) async {
    await _dio.download(
      url,
      savePath,
      cancelToken: cancelToken,
      options: Options(headers: _defaultHeaders),
    );
  }

   Future<T> delete<T>({
    required String url,
    bool returnDataOnly = false,
    bool automaticManageIndicator = true,
    bool logging = true,
    CancelToken? cancelToken,
    dynamic queryParameters,
    Duration? sendTimeOut = _sendTimeout,
    bool ignoreError = false,
    Duration? receiveTimeout = _receiveTimeout,
    Map<String, dynamic> additionalHeaders = const {},
  }) async {
    return _hitApi(
      cancelToken: cancelToken,
      url: url,
      returnDataOnly: returnDataOnly,
      methodType: _MethodType.delete,
      requestBody: queryParameters,
      additionalHeaders: additionalHeaders,
      logging: logging,
      receiveTimeout: receiveTimeout,
      sendTimeOut: sendTimeOut,
    );
  }

  Future<T> _hitApi<T>({
    required _MethodType methodType,
    required String url,
    bool returnDataOnly = false,
    CancelToken? cancelToken,
    dynamic requestBody,
    bool logging = true,
    bool ignoreError = false,
    Map<String, dynamic>? header,
    Duration? sendTimeOut = _sendTimeout,
    Duration? receiveTimeout = _receiveTimeout,
    Map<String, dynamic> additionalHeaders = const {},
    bool skipAuth = false,
  }) async {
    providerContainer.refresh(hasInternetProvider2);
    final baseHeaders = skipAuth ? _publicHeaders : _defaultHeaders;
    final Map<String, dynamic> headers = {
      ...(header ?? baseHeaders),
      ...additionalHeaders,
      'Accept-Language': _acceptLanguage,
    };

    if (logging) {
      logger.f(
        "$methodType:${_dio.options.baseUrl + url}\n$headers\n${requestBody ?? ''}",
      );
      if (requestBody is FormData) {
        logger.f((requestBody).fields);
        logger.f((requestBody).files);
      }
    }

    late String path;
    Response<dynamic> response;
    try {
      switch (methodType) {
        case _MethodType.post:
          response = await _dio.post(
            url,
            options: Options(
              headers: headers,
              receiveTimeout: receiveTimeout,
              sendTimeout: sendTimeOut,
            ),
            data: requestBody,
            cancelToken: cancelToken,
          );
          break;
        case _MethodType.get:
          response = await _dio.get(
            url,
            options: Options(
              headers: headers,
            ),
            queryParameters: requestBody,
            cancelToken: cancelToken,
          );
          break;
        case _MethodType.put:
          response = await _dio.put(
            url,
            options: Options(
              headers: headers,
              receiveTimeout: receiveTimeout,
              sendTimeout: sendTimeOut,
            ),
            data: requestBody,
            cancelToken: cancelToken,
          );
          break;
        case _MethodType.patch:
          response = await _dio.patch(
            url,
            options: Options(
              headers: headers,
              receiveTimeout: receiveTimeout,
              sendTimeout: sendTimeOut,
            ),
            data: requestBody,
            cancelToken: cancelToken,
          );
          break;
        case _MethodType.delete:
          response = await _dio.delete(
            url,
            options: Options(
              headers: headers,
            ),
            queryParameters: requestBody,
            cancelToken: cancelToken,
          );
          break;
        case _MethodType.download:
          path = join(await (getTemporaryDirectory().then((value) => value.path)),
              "${DateTime.now().millisecondsSinceEpoch}.pdf");
          response = await _dio.download(url, path,
              cancelToken: cancelToken, queryParameters: requestBody);
          break;
      }

      if (response.statusCode! >= 200 && response.statusCode! < 300) {
        if (Constants.loggerResponse && logging) logger.w(response.data);
        if (_MethodType.download == methodType) {
          return (path as T);
        } else {
          if (returnDataOnly) {
            return (response.data['data'] as T);
          } else {
            return (response.data as T);
          }
        }
      } else {
        throw DioException(requestOptions: response.requestOptions);
      }
    } on DioException catch (e) {
      rethrow;
      // if (e.response?.statusCode == 401) {
      //   // Token expired, refresh the token
      //   // await getIt<AuthDataSource>().refreshToken();
      //   // Retry the request
      //   return _hitApi(
      //     methodType: methodType,
      //     url: url,
      //     returnDataOnly: returnDataOnly,
      //     cancelToken: cancelToken,
      //     requestBody: requestBody,
      //     logging: logging,
      //     ignoreError: ignoreError,
      //     header: header,
      //     sendTimeOut: sendTimeOut,
      //     receiveTimeout: receiveTimeout,
      //     additionalHeaders: additionalHeaders,
      //   );
      // } else {
      //   rethrow;
      // }
    }
  }
}

class APIError extends Failure {
  dynamic status = '';
  bool msgFromServer;

  APIError(
      {this.status,
      dynamic message,
      this.msgFromServer = false,
      required bool ignoreError})
      : super(message ?? '') {
    logger.e("code is $status , and the message is $message");
  }
}
