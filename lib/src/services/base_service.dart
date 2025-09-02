import "dart:convert";
import "dart:io";
import "package:dio/dio.dart";
import "package:fpdart/fpdart.dart";

enum HttpMethod { get, post, delete, patch }

class BaseService {
  BaseOptions get _options {
    return BaseOptions(
      baseUrl: "https://wfojiddmcmlagvemvmhe.supabase.co/rest/v1",
      headers: {
        // headers: {'Prefer': 'return=representation'}
        Headers.contentTypeHeader: "application/json",
        Headers.acceptHeader: "application/json",
        'Prefer': 'return=representation',
        "apikey":
            "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Indmb2ppZGRtY21sYWd2ZW12bWhlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDU0MzY4NTYsImV4cCI6MjA2MTAxMjg1Nn0.6dT4v5Gu_x7B8J17XB4t9tu1Pk2ce3s_b62PCareoB8",
        "Authorization":
            "Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Indmb2ppZGRtY21sYWd2ZW12bWhlIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDU0MzY4NTYsImV4cCI6MjA2MTAxMjg1Nn0.6dT4v5Gu_x7B8J17XB4t9tu1Pk2ce3s_b62PCareoB8",
      },
    );
  }

  String _cleanPath(String path) {
    if (!path.endsWith("/")) {
      return "$path/";
    }
    return path;
  }

  Future<Either<String, Map<String, dynamic>>> _handle({
    required HttpMethod method,
    required String path,
    Map<String, dynamic> data = const {},
  }) async {
    try {
      late Response<dynamic> response;

      switch (method) {
        case HttpMethod.get:
          response = await Dio(_options).get(path, queryParameters: data);
        case HttpMethod.post:
          response = await Dio(_options).post(path, data: data);
        case HttpMethod.patch:
          response = await Dio(_options).patch(path, data: data);
        case HttpMethod.delete:
          response = await Dio(_options).delete(path);
      }

      return Either.right({'data': response.data});
    } catch (e) {
      return Either.left(e.toString());
    }
  }

  // get
  Future<Either<String, Map<String, dynamic>>?> get({
    required String path,
    Map<String, dynamic> data = const {},
  }) {
    return _handle(method: HttpMethod.get, path: path, data: data);
  }

  // post
  Future<Either<String, Map<String, dynamic>>?> post({
    required String path,
    Map<String, dynamic> data = const {},
  }) {
    return _handle(method: HttpMethod.post, path: path, data: data);
  }

  // delete
  Future<Either<String, Map<String, dynamic>>?> delete({
    required String path,
    Map<String, dynamic> data = const {},
  }) {
    return _handle(method: HttpMethod.delete, path: path);
  }

  // patch
  Future<Either<String, Map<String, dynamic>>?> patch({
    required String path,
    Map<String, dynamic> data = const {},
  }) {
    return _handle(method: HttpMethod.patch, path: path, data: data);
  }
}
