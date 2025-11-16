import 'package:flutter/material.dart';

import 'package:shop_app_flutter/global_variables.dart';
import 'package:shop_app_flutter/widgets/product_card.dart';
import 'package:shop_app_flutter/pages/product_details_page.dart';


class ProductList extends StatefulWidget {
  const ProductList({super.key});

  @override
  State<ProductList> createState() => _ProductListState();
}

class _ProductListState extends State<ProductList> {
  final List<String> filter = const [
    'All',
    'Addidas',
    'Nike',
    'Puma',
    'Jordan',
  ];
  late String selectedFilter;

  @override
  void initState() {
    super.initState();
    selectedFilter = filter[0];
  }

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    // final size = MediaQuery.sizeOf(context);
    // media query is used to
    //get the size of the screen helping
    //helping with grid view
    const border = OutlineInputBorder(
      borderSide: BorderSide(
        color: Color.fromRGBO(225, 225, 225, 1),
      ),
      borderRadius: BorderRadius.horizontal(left: Radius.circular(50)),
    );

    return SafeArea(
        child: Column(
      children: [
        Row(
          children: [
            Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                'Shoes\nCollections',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(
                    Icons.search,
                    // color: Colors.red,
                    //to override default color from main.dart
                  ),
                  border: border,
                  enabledBorder: border,
                ),
              ),
            ),
          ],
        ),
        SizedBox(
          height: 120,
          child: ListView.builder(
            itemCount: filter.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              final filterItem = filter[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ChoiceChip(
                  label: Text(filterItem),
                  selected: selectedFilter == filterItem,
                  onSelected: (bool selected) {
                    setState(() {
                      selectedFilter = filterItem;
                    });
                  },
                  selectedColor: Theme.of(context).colorScheme.primary,
                  backgroundColor: const Color.fromARGB(245, 247, 249, 1),
                  labelStyle: const TextStyle(
                    fontSize: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 28.0, vertical: 15.0),
                ),
              );
            },
          ),
        ),
        Expanded(child: LayoutBuilder(builder: (context, constraints) {
          if (constraints.maxWidth > 1080) {
            return GridView.builder(
              itemCount: products.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2,
              ),
              itemBuilder: (context, index) {
                final product = products[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) {
                        return ProductDetailsPage(product: product);
                      },
                    ));
                  },
                  child: ProductCard(
                    tittle: product['title'] as String,
                    price: product['price'] as double,
                    image: product['imageUrl'] as String,
                    backgroundColor: index.isEven
                        ? const Color.fromRGBO(216, 240, 253, 1)
                        : const Color.fromRGBO(245, 247, 249, 1),
                  ),
                );
              },
            );
          } else {
            return ListView.builder(
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                // POP and PUSH are the
                //best options for navigation
                return GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                      builder: (context) {
                        return ProductDetailsPage(product: product);
                      },
                    ));
                  },
                  child: ProductCard(
                    tittle: product['title'] as String,
                    price: product['price'] as double,
                    image: product['imageUrl'] as String,
                    backgroundColor: index.isEven
                        ? const Color.fromRGBO(216, 240, 253, 1)
                        : const Color.fromRGBO(245, 247, 249, 1),
                  ),
                );
              },
            );
          }
          // Removed unreachable dead code here.
        })),
      ],
    ));
  }
}
