// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ecommerce_project/profile.dart';
import 'package:flutter/material.dart';
import 'add.dart';
import 'cart.dart';


class MPage extends StatelessWidget {
  const MPage({super.key});

  void _onItemTapped(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MPage()),
        );
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const AddProductPage()),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const CartPage()),
        );
        break;
      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const ProfilePage()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
   
   
   
   
    final List<Map<String, String>> cars = [
      {
        "name": "Tesla Model 2021",
        "price": "\$45,000",
        "image":
            "https://cdn.al-ain.com/images/2021/8/11/147-154410-prices-all-tesla-cars-2021-6-elegant-models_700x400.jpg",
        "details":
            "The Tesla Model 2021 is an advanced electric car that combines cutting-edge technology with impressive performance. "
            "It offers long driving range, fast acceleration, and a minimalist interior filled with smart features. "
            "Key features include: Autopilot driver-assist system, large touchscreen interface, over-the-air software updates, and zero-emission driving. "
            "Best for drivers who want an innovative, eco-friendly car with modern style and high-tech convenience.",
      },
      {
        "name": "Toyota RAV4",
        "price": "\$28,000",
        "image":
            "https://cdn.al-ain.com/lg/images/2023/2/22/143-115358-how-much-is-a-tesla-2023-2.jpeg",
        "details":
            "The Toyota RAV4 is a reliable and practical compact SUV, offering a balance of efficiency, comfort, and durability. "
            "It comes with fuel-efficient engine options, including hybrids, and is known for its strong resale value. "
            "Key features include: stylish exterior, spacious interior with flexible cargo space, advanced safety features, and user-friendly infotainment. "
            "Best for families and daily drivers who want a dependable SUV with great long-term value.",
      },
      {
        "name": "Ford F-150",
        "price": "\$36,000",
        "image":
            "https://media.gemini.media/img//original/2021/4/27/2021_4_27_16_21_31_881.jpg",
        "details":
            "The Ford F-150 is America’s best-selling pickup truck, known for its strength, durability, and versatility. "
            "It offers excellent towing and payload capacity, powerful engine options, and a wide range of trims to fit different needs. "
            "Key features include: tough exterior design, spacious cabin, advanced safety technologies, and modern infotainment. "
            "Best for drivers who need a reliable truck for work, towing, or everyday use with comfort and capability.",
      },
      {
        "name": "BMW i8",
        "price": "\$140,000",
        "image":
            "https://ymimg1.b8cdn.com/resized/car_model/3608/logo/mobile_listing_main_10849_st1280_046.jpg",
        "details":
            "The BMW i8 is a luxury plug-in hybrid sports car with a futuristic design and innovative technology. "
            "It combines sporty performance with fuel efficiency, thanks to its hybrid powertrain and lightweight carbon-fiber structure. "
            "Key features include: striking aerodynamic design, advanced hybrid system, driver-focused interior, and cutting-edge infotainment. "
            "Best for drivers who want a modern sports car that blends performance, efficiency, and unique style.",
      },
      {
        "name": "Audi Q7",
        "price": "\$55,000",
        "image":
            "https://blog.4sw.app/wp-content/uploads/2024/11/nissan-sunny-1024x576.jpeg",
        "details":
            "The Audi Q7 is a luxury SUV that offers a spacious interior, advanced technology, and smooth performance. "
            "It combines elegant design with powerful engine options and Quattro all-wheel drive for confidence on any road. "
            "Key features include: premium cabin with three-row seating, modern infotainment system, advanced driver-assist features, and refined ride comfort. "
            "Best for families and drivers who want a versatile, comfortable, and high-tech SUV.",
      },
      {
        "name": "Mercedes C-Class",
        "price": "\$50,000",
        "image":
            "https://blog.4sw.app/wp-content/uploads/2024/11/nissan-sunny-1024x576.jpeg",
        "details":
            "The Mercedes C-Class is a premium luxury sedan that combines elegant design with advanced technology. "
            "It offers a smooth driving experience, efficient yet powerful engine options, and a refined interior with high-quality materials. "
            "Key features include: stylish exterior, comfortable cabin with modern infotainment, advanced safety systems, and excellent ride comfort. "
            "Best for drivers who want a classy, reliable, and luxurious daily car.",
      },
      {
        "name": "Porsche 911",
        "price": "\$120,000",
        "image":
            "https://blog.4sw.app/wp-content/uploads/2024/11/nissan-sunny-1024x576.jpeg",
        "details":
            "The Porsche 911 is an iconic sports car known for its timeless design, powerful engines, and precise handling. "
            "It delivers a perfect balance of everyday usability and thrilling performance on the track. "
            "Key features include: classic aerodynamic design, advanced suspension system, luxurious yet sporty interior, and modern infotainment. "
            "Best for drivers who want a legendary sports car that blends performance with prestige.",
      },
      {
        "name": "Lamborghini Huracan",
        "price": "\$200,000",
        "image":
            "https://media.gemini.media/img/Original/2021/12/8/2021_12_8_17_42_50_603.jpg",
        "details":
            "The Lamborghini Huracan is an exotic Italian supercar that combines an aggressive design with breathtaking performance. "
            "Powered by a naturally aspirated V10 engine, it delivers incredible speed, precision handling, and an unforgettable driving experience. "
            "Key features include: aerodynamic sporty design, luxurious interior, advanced driving dynamics, and cutting-edge technology. "
            "Best for drivers seeking extreme performance and iconic supercar style.",
      },
      {
        "name": "Chevrolet Camaro",
        "price": "\$35,000",
        "image":
            "https://iexpert.techinfus.com/upload/medialibrary/1bd/Renault-Logan.jpg",
        "details":
            "The Chevrolet Camaro is an iconic American muscle car that delivers bold style and thrilling performance. "
            "It features aggressive exterior design, a powerful range of engine options including turbocharged and V8 models, "
            "and sharp handling that makes it fun to drive both on highways and winding roads. "
            "Key features include: sporty aerodynamic design, driver-focused interior with modern tech, high-performance braking system, "
            "advanced safety features, and an infotainment system with Apple CarPlay & Android Auto. ",
      },
      {
        "name": "Range Rover Sport",
        "price": "\$90,000",
        "image":
            "https://media.hatla2eestatic.com/uploads/news/84424/big_img_f28b77d040d389efe6546170fd9fbfe3.jpg",
        "details":
            "The 2023 Range Rover Sport is a premium luxury SUV that blends sporty performance with comfort and elegance. "
            "It comes with powerful engine options and advanced 4x4 systems, making it perfect for both city driving and off-road adventures. "
            "Key features include: powerful V6 or V8 engines, sleek sporty exterior design, spacious luxury interior, advanced safety technologies, "
            "and a large infotainment system with Apple CarPlay & Android Auto. Best suited for drivers looking for a luxurious, versatile, and safe SUV.",
      },
    ];

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 0, 0, 0),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 0, 0, 0),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Cars",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.filter_list, color: Colors.white),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: "Search",
              hintStyle: const TextStyle(color: Colors.grey),
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor: const Color(0xFF2A2A2A),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            "Best Selling",
            style: TextStyle(color: Color.fromARGB(255, 255, 255, 255), fontSize: 18),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            itemCount: cars.length,
            shrinkWrap: true,
            physics: const ClampingScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.80,
            ),
            itemBuilder: (context, index) {
              final car = cars[index];
              return CarCard(
                imageUrl: car["image"]!,
                name: car["name"]!,
                price: car["price"]!,
                details: car["details"]!,
              );
            },
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        onTap: (index) => _onItemTapped(context, index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_car),
            label: 'Cars',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box),
            label: 'Add Product',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

Widget categoryChip(String label) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 4.0),
    child: Chip(label: Text(label), backgroundColor: Colors.blue.shade100),
  );
}

class CarCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String price;
  final String details;

  const CarCard({
  super.key,
  required this.imageUrl,
  required this.name,
  required this.price,
  required this.details,
});


  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              imageUrl,
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              name,
              style: const TextStyle(color: Colors.white, fontSize: 15),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              price,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  
                  onPressed: () {
  CartPage.cartItems.add({
    "image": imageUrl,
    "name": name,
    "price": price,
  });
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text("Carr Added To Cart")),
  );
}
,            
                  label: const Text(
                    "Buy",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    textStyle: const TextStyle(fontSize: 12),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CarDetailsPage(
                          name: name,
                          price: price,
                          imageUrl: imageUrl,
                          details: details,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.info, size: 16, color: Colors.white),
                  label: const Text(
                    "Details",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 66, 66, 66),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    textStyle: const TextStyle(fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CarDetailsPage extends StatelessWidget {
  final String name;
  final String price;
  final String imageUrl;
  final String details;

  const CarDetailsPage({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text(name, style: const TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF121212),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.share, color: Colors.white),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              price,
              style: const TextStyle(
                color: Colors.blueAccent,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              details,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 15,
                height: 1.4,
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.shopping_cart,
                      size: 16,
                      color: Colors.white,
                    ),
                    label: const Text(
                      "Buy",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      textStyle: const TextStyle(fontSize: 14),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.book_online,
                      size: 16,
                      color: Colors.white,
                    ),
                    label: const Text(
                      "Book",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 66, 66, 66),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 10,
                      ),
                      textStyle: const TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
