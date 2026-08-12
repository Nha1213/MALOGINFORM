import 'package:flutter/material.dart';
import 'package:helloflutter/models/product_model.dart';

class ProductDetail extends StatefulWidget {
  final ProductModel productDetailModel;
  const ProductDetail({super.key, required this.productDetailModel});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  int quantity = 1;
  bool favorite = false;

  // final double price = widget.productDetailModel.price;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text(
      //     widget.productDetailModel.name,
      //   )
      // ),
      // backgroundColor: Colors.white,
      body: SizedBox(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ================= IMAGE =================
                    _buildImageSection(),

                    // ================= PRODUCT INFO =================
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 12),

                          // Product name + Favorite
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Text(
                                  widget.productDetailModel.name,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: Color(0xff333333),
                                  ),
                                ),
                              ),

                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    favorite = !favorite;
                                  });
                                },
                                child: Icon(
                                  favorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  size: 21,
                                  color: favorite ? Colors.red : Colors.grey,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 7),

                          Text(
                            widget.productDetailModel.description,
                            style: const TextStyle(
                              fontSize: 10,
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 10),

                          // Quantity + Price
                          Row(
                            children: [
                              // Minus
                              GestureDetector(
                                onTap: () {
                                  if (quantity > 1) {
                                    setState(() {
                                      quantity--;
                                    });
                                  }
                                },
                                child: const Text(
                                  "−",
                                  style: TextStyle(
                                    fontSize: 22,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 12),

                              // Quantity box
                              Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.grey.shade200,
                                  ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  "$quantity",
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),

                              const SizedBox(width: 12),

                              // Plus
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    quantity++;
                                  });
                                },
                                child: const Text(
                                  "+",
                                  style: TextStyle(
                                    fontSize: 22,
                                    color: Color(0xff53B175),
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                "\$${(widget.productDetailModel.price * quantity).toStringAsFixed(2)}",
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xff333333),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 10),

                          // const Divider(color: Color(0xffeeeeee)),

                          // ================= PRODUCT DETAIL =================
                          _buildExpandableItem(
                            title: "Description",
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 3,
                                right: 10,
                                bottom: 10,
                              ),
                              child: Container(
                                alignment: Alignment.topLeft,
                                child: Text(
                                  widget.productDetailModel.description,
                                  style: const TextStyle(
                                    fontSize: 9,
                                    height: 1.5,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          // const Divider(color: Color(0xffeeeeee)),

                          // ================= NUTRITIONS =================
                          _buildInfoRow(
                            title: "Nutritions",
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: const Text(
                                    "100g",
                                    style: TextStyle(
                                      fontSize: 8,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Icon(
                                  Icons.chevron_right,
                                  size: 18,
                                  color: Colors.black87,
                                ),
                              ],
                            ),
                          ),

                          const Divider(color: Color(0xffeeeeee)),

                          // ================= REVIEW =================
                          _buildInfoRow(
                            title: "Review",
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ...List.generate(
                                  5,
                                  (index) => const Icon(
                                    Icons.star,
                                    size: 13,
                                    color: Color(0xffff6542),
                                  ),
                                ),
                                const SizedBox(width: 5),
                                const Icon(
                                  Icons.chevron_right,
                                  size: 18,
                                  color: Colors.black87,
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 15),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ================= ADD TO BASKET =================
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 30),
              child: SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, "Add To Basket Successfully");
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff53B175),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Add To Basket",
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================
  // IMAGE SECTION
  // =========================================================
  Widget _buildImageSection() {
    return SizedBox(
      height: 390,
      child: Stack(
        children: [
          // Product image background
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xffF2F3F2),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(25),
                bottomRight: Radius.circular(25),
              ),
            ),
            child: Center(
              child: Image.asset(
                widget.productDetailModel.image,
                height: 190,
                fit: BoxFit.contain,
              ),
            ),
          ),

          // Back button
          Positioned(
            top: 12,
            left: 10,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(
                  Icons.arrow_back_ios_new,
                  size: 19,
                  color: Colors.black87,
                ),
              ),
            ),
          ),

          // Share button
          Positioned(
            top: 12,
            right: 12,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {},
                child: const Icon(
                  Icons.share_outlined,
                  size: 20,
                  color: Colors.black87,
                ),
              ),
            ),
          ),

          // Slider indicator
          Positioned(
            bottom: 9,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 18,
                  height: 3,
                  decoration: BoxDecoration(
                    color: const Color(0xff53B175),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
                const SizedBox(width: 4),
                Container(
                  width: 5,
                  height: 3,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // PRODUCT DETAIL
  // =========================================================
  Widget _buildExpandableItem({required String title, required Widget child}) {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      childrenPadding: EdgeInsets.zero,
      initiallyExpanded: true,
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Color(0xff333333),
        ),
      ),
      iconColor: Colors.black,
      collapsedIconColor: Colors.black,
      children: [child],
    );
  }

  // =========================================================
  // INFO ROW
  // =========================================================
  Widget _buildInfoRow({required String title, required Widget trailing}) {
    return SizedBox(
      height: 45,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Color(0xff333333),
            ),
          ),
          // const Spacer(),
          trailing,
        ],
      ),
    );
  }
}
