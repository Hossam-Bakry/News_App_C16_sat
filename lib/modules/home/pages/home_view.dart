import 'package:flutter/material.dart';
import 'package:news_app_c16/gen/assets.gen.dart';
import 'package:news_app_c16/main.dart';
import 'package:news_app_c16/models/category_data.dart';
import 'package:news_app_c16/modules/home/pages/articles_list_view.dart';
import 'package:news_app_c16/modules/home/pages/custom_drawer_view.dart';
import 'package:news_app_c16/modules/home/widgets/category_item.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  CategoryData? selectedCategory;
  List<CategoryData> categoryList = [
    CategoryData(
      categoryID: 'general',
      categoryName: 'General',
      categoryImage: Assets.images.generalImg.path,
    ),
    CategoryData(
      categoryID: 'business',
      categoryName: 'Business',
      categoryImage: Assets.images.businessImg.path,
    ),
    CategoryData(
      categoryID: 'sports',
      categoryName: 'Sports',
      categoryImage: Assets.images.sportsImg.path,
    ),
    CategoryData(
      categoryID: 'health',
      categoryName: 'Health',
      categoryImage: Assets.images.healthImg.path,
    ),
    CategoryData(
      categoryID: 'science',
      categoryName: 'Science',
      categoryImage: Assets.images.scienceImg.path,
    ),
    CategoryData(
      categoryID: 'technology',
      categoryName: 'Technology',
      categoryImage: Assets.images.technologyImg.path,
    ),
    CategoryData(
      categoryID: 'entertainment',
      categoryName: 'Entertainment',
      categoryImage: Assets.images.entertainmentImg.path,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          selectedCategory == null ? "Home" : selectedCategory!.categoryName,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Assets.icons.searchIcn.image(),
          ),
        ],
      ),
      drawer: CustomDrawerView(
        onTap: () {
          setState(() {
            selectedCategory = null;
            navigatorKey.currentState!.pop();
          });
        },
      ),
      body:
          selectedCategory == null
              ? Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: SingleChildScrollView(
                  physics: ClampingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),
                      Text(
                        "Good Morning\nHere is Some News For You",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF171717),
                          height: 1.1,
                        ),
                      ),
                      ...categoryList.map((categoryData) {
                        return CategoryItem(
                          categoryData: categoryData,
                          index: categoryList.indexOf(categoryData),
                          onTap: onSelectCategory,
                        );
                      }),
                    ],
                  ),
                ),
              )
              : ArticlesListView(selectedCategory: selectedCategory!),
    );
  }

  void onSelectCategory(CategoryData categoryData) {
    setState(() {
      selectedCategory = categoryData;
    });
  }
}
