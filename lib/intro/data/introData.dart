import 'package:dio/dio.dart';
import 'package:sharkSkills/Components/Network/API.dart';
import 'package:sharkSkills/intro/model/topicsModel.dart';

class IntroData{
  // topics
  Future<TopicsModel> getTopics() async {

    final response = await Api.singleton.get(
        'topics',
    );
    if (response.statusCode == 200) {
      return TopicsModel.fromJson(response.data);
    } else {
      throw Exception(response.statusMessage);
    }
  }

}