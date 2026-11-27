import 'dart:convert';

import 'package:get/get.dart';
import 'package:picsum_image/models/pic_model.dart';
import 'package:http/http.dart' as http;

class PicController extends GetxController {
  final pics = <PicModel>[].obs;
  final isLoading = false.obs;
  final likedIds = <String>{}.obs;
  final isGrid = false.obs;
  final errorMessage = ''.obs;
  final searchQuery = ''.obs;
  final String baseUrl = "https://picsum.photos/v2";

  List<PicModel> get filteredPics {
    final q = searchQuery.value.trim().toLowerCase();
    if (q.isEmpty) return pics;
    return pics
        .where((p) => p.author.toLowerCase().contains(q) || p.id.contains(q))
        .toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchPics();
  }

  Future<void> fetchPics() async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      final response = await http.get(Uri.parse("$baseUrl/list"));
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        pics.assignAll(data.map((a) => PicModel.fromJson(a)).toList());
      } else {
        errorMessage.value = "Failed to fetch data ${response.statusCode}";
      }
    } catch (e) {
      errorMessage.value = "$e";
    } finally {
      isLoading.value = false;
    }
  }

  void toggleView() => isGrid.value = !isGrid.value;
  void onSearch(String value) => searchQuery.value = value;
  void toggleLike(String id) {
    if (!likedIds.remove(id)) likedIds.add(id);
  }
  void setGridView(bool value) => isGrid.value = value;
}
