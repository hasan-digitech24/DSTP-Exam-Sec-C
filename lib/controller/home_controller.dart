
import 'package:booknest_exam/model/home_model.dart';
import 'package:get/get.dart';


class HomeController extends GetxController {

  // Bottom Navigation
  var selectedIndex = 0.obs;

  // Search
  var searchQuery = ''.obs;

  // Saved Books
  var savedBookIds = <String>{}.obs;

  // Books List
  final List<BookModel> books = [
    BookModel(
      id: '1',
      title: 'The Silent Forest',
      author: 'Daniel Brooks',
      rating: '4.7',
      cover: 'assets/books/silent_forest.png',
    ),
    BookModel(
      id: '2',
      title: 'The Hidden Forest',
      author: 'Sana Riaz',
      rating: '4.3',
      cover: 'assets/books/hidden_forest.png',
    ),
    BookModel(
      id: '3',
      title: 'The Golden Forest',
      author: 'Rosa Lin',
      rating: '5.0',
      cover: 'assets/books/golden_forest.png',
    ),
    BookModel(
      id: '4',
      title: 'The Last Forest',
      author: 'Arif Nasir',
      rating: '4.2',
      cover: 'assets/books/last_forest.png',
    ),
  ];

  // Change Bottom Navigation Tab
  void changeTab(int index) {
    selectedIndex.value = index;
  }

  // Search Books
  void updateSearch(String value) {
    searchQuery.value = value;
  }

  // Filter Books
  List<BookModel> get filteredBooks {
    return books.where((book) {
      return book.title.toLowerCase().contains(
            searchQuery.value.toLowerCase(),
          ) ||
          book.author.toLowerCase().contains(
            searchQuery.value.toLowerCase(),
          );
    }).toList();
  }

  // Toggle Bookmark
  void toggleSaved(String id) {
    if (savedBookIds.contains(id)) {
      savedBookIds.remove(id);
    } else {
      savedBookIds.add(id);
    }
  }

  // Check Saved Book
  bool isSaved(String id) {
    return savedBookIds.contains(id);
  }

  // Get Saved Books
  List<BookModel> get savedBooks {
    return books
        .where((book) => savedBookIds.contains(book.id))
        .toList();
  }
}
