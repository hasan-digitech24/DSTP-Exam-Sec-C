
import 'package:booknest_exam/controller/home_controller.dart';
import 'package:booknest_exam/model/home_model.dart';
import 'package:booknest_exam/view/bottom_nav.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  late final HomeController controller;

  final TextEditingController searchController =
      TextEditingController();

  final Color primaryColor = const Color(0xff6554C0);

  @override
  void initState() {
    super.initState();
    controller = Get.put(HomeController());
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F8FC),

      body: SafeArea(
        child: Column(
          children: [

            // Screen Content
            Expanded(
              child: Obx(() {
                switch (controller.selectedIndex.value) {

                  case 0:
                    return homeContent();

                  case 1:
                    return savedContent();

                  case 2:
                    return profileContent();

                  default:
                    return homeContent();
                }
              }),
            ),
          ],
        ),
      ),

      // Separate Bottom Navigation Widget
      bottomNavigationBar: Obx(
        () => BottomNavBar(
          selectedIndex: controller.selectedIndex.value,
          onTap: controller.changeTab,
        ),
      ),
    );
  }

  // HOME CONTENT
  Widget homeContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 19),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const SizedBox(height: 47),

          // Greeting
          const Text(
            'Hello, Areeba Khan',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xff1D1B2E),
            ),
          ),

          const SizedBox(height: 4),

          const Text(
            'What will you read today?',
            style: TextStyle(
              fontSize: 12,
              color: Color(0xff85849B),
            ),
          ),

          const SizedBox(height: 22),

          // Search Field
          TextField(
            controller: searchController,
            onChanged: controller.updateSearch,
            decoration: InputDecoration(
              hintText: 'Search by title or author',
              hintStyle: const TextStyle(
                fontSize: 14,
                color: Color(0xff85849B),
              ),
              prefixIcon: const Icon(
                Icons.search,
                color: Color(0xff85849B),
                size: 21,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                vertical: 16,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xffE4E2EE),
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: primaryColor,
                ),
              ),
            ),
          ),

          const SizedBox(height: 18),

          // Discover Books
          const Text(
            'Discover Books',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xff1D1B2E),
            ),
          ),

          const SizedBox(height: 16),

          // Books List
          Expanded(
            child: Obx(() {
              final books = controller.filteredBooks;

              if (books.isEmpty) {
                return const Center(
                  child: Text(
                    'No books found',
                    style: TextStyle(
                      color: Color(0xff85849B),
                    ),
                  ),
                );
              }

              return ListView.separated(
                padding: const EdgeInsets.only(bottom: 12),
                itemCount: books.length,

                separatorBuilder: (context, index) {
                  return const SizedBox(height: 10);
                },

                itemBuilder: (context, index) {
                  final book = books[index];

                  return bookCard(book);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  // BOOK CARD
  Widget bookCard(BookModel book) {
    return Container(
      height: 105,
      padding: const EdgeInsets.symmetric(
        horizontal: 11,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.035),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Row(
        children: [

          // Book Cover
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              book.cover,
              width: 56,
              height: 85,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 56,
                  height: 85,
                  color: primaryColor,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.menu_book_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                );
              },
            ),
          ),

          const SizedBox(width: 12),

          // Book Details
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  book.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff1D1B2E),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  book.author,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xff85849B),
                  ),
                ),

                const SizedBox(height: 5),

                Row(
                  children: [

                    const Icon(
                      Icons.star,
                      color: Color(0xffFFB13D),
                      size: 15,
                    ),

                    const SizedBox(width: 4),

                    Text(
                      book.rating,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xff1D1B2E),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Bookmark Button
          Obx(() {
            final isSaved = controller.isSaved(book.id);

            return InkWell(
              onTap: () {
                controller.toggleSaved(book.id);
              },
              borderRadius: BorderRadius.circular(30),
              child: Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  color: isSaved
                      ? const Color(0xffF0EDFF)
                      : const Color(0xffF8F8FC),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isSaved
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                  color: isSaved
                      ? primaryColor
                      : const Color(0xff85849B),
                  size: 21,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  // SAVED BOOKS SCREEN
  Widget savedContent() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 19),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const SizedBox(height: 47),

          const Text(
            'Saved Books',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color(0xff1D1B2E),
            ),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: Obx(() {
              final books = controller.savedBooks;

              if (books.isEmpty) {
                return const Center(
                  child: Text(
                    'No saved books yet',
                    style: TextStyle(
                      color: Color(0xff85849B),
                    ),
                  ),
                );
              }

              return ListView.separated(
                itemCount: books.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  return bookCard(books[index]);
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  // PROFILE SCREEN
  Widget profileContent() {
    return const Center(
      child: Text(
        'Profile',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Color(0xff1D1B2E),
        ),
      ),
    );
  }
}
