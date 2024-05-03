// ignore_for_file: depend_on_referenced_packages

import 'package:dio/dio.dart' as form;
import 'package:get/get.dart';
import 'package:http_parser/http_parser.dart';
import 'package:image_picker/image_picker.dart';

multiPartingImage(Rx<XFile?> image) {
  return form.MultipartFile.fromFileSync(image.value!.path,
      filename: "Image.${image.value!.path.split(".").last}",
      contentType: MediaType("image", image.value!.path.split(".").last));
}

multiPartingImageNoObx(XFile? image) {
  return form.MultipartFile.fromFileSync(image!.path,
      filename: "Image.${image.path.split(".").last}",
      contentType: MediaType("image", image.path.split(".").last));
}

multiPartingVideo(video) {
  return form.MultipartFile.fromFileSync(video!.path,
      filename: "Video.${video!.path.split(".").last}",
      contentType: MediaType("video", video!.path.split(".").last));
}
