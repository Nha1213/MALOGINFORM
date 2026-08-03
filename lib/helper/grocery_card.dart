import 'package:flutter/material.dart';
import 'package:helloflutter/models/groceries_model.dart';

class GroceryCard extends StatelessWidget {
  final Groceries groceries;

  const GroceryCard({super.key, required this.groceries});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      width: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color.fromARGB(255, 188, 243, 37),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Center(
                    child: Image.asset(
                      groceries.image,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Text(
                    groceries
                        .name, // Replace with the correct field in your model
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 47, 47, 47),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
    );
  }
}
