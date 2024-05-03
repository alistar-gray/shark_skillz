import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;

class MultipartFileExtended extends MultipartFile {
  final String? filePath;

  MultipartFileExtended.fromStream(super.data, super.length,
      {this.filePath, super.filename, super.contentType})
      : super.fromStream();

  // MultipartFileExtended(
  //   Stream<List<int>> stream,
  //   length, {
  //   filename,
  //   this.filePath,
  //   contentType,
  // }) :
  //       super(stream, length,
  //         filename: filename,
  //         contentType: contentType);

  static MultipartFileExtended fromFileSync(
    String filePath, {
    String? filename,
    MediaType? contentType,
  }) =>
      multipartFileFromPathSync(filePath,
          filename: filename, contentType: contentType);
}

MultipartFileExtended multipartFileFromPathSync(
  String filePath, {
  String? filename,
  MediaType? contentType,
}) {
  filename ??= p.basename(filePath);
  var file = File(filePath);
  var length = file.lengthSync();
  return MultipartFileExtended.fromStream(
    () => _getStreamFromFilepath(file),
    length,
    filename: filename,
    contentType: contentType,
    filePath: filePath,
  );
}

Stream<List<int>> _getStreamFromFilepath(File file) {
  final stream = file.openRead();
  return stream;
}
