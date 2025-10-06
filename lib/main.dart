import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final investments = [
      {
        "title": "PropertyVest",
        "price": "₦15,000",
        "rate": "30%",
        "subtitle": "per unit",
        "returns": "Returns in 9 months",
      },
      {
        "title": "Cashew Nuts",
        "price": "₦15,000",
        "rate": "30%",
        "subtitle": "per unit",
        "returns": "Returns in 9 months",
      },
      {
        "title": "Cashew Nuts",
        "price": "₦15,000",
        "rate": "30%",
        "subtitle": "Sold out",
        "returns": "Returns in 9 months",
      },
      {
        "title": "Cashew Nuts",
        "price": "₦15,000",
        "rate": "30%",
        "subtitle": "per unit",
        "returns": "Returns in 9 months",
      },
      {
        "title": "Gold Trust",
        "price": "₦50,000",
        "rate": "30%",
        "subtitle": "per gram",
        "returns": "Returns in 9 months",
      },
      {
        "title": "Transport Fund",
        "price": "₦25,000",
        "rate": "30%",
        "subtitle": "per seat",
        "returns": "Returns in 9 months",
      },
    ];
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios, size: 20.0),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 30),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontFamily: "karla",
                    color: Color(0x80001533),
                    fontWeight: FontWeight.w300,
                    fontSize: 34,
                  ),
                  children: [
                    TextSpan(text: 'Choose an\n'),
                    TextSpan(text: "investment platform"),
                  ],
                ),
              ),
              SizedBox(height: 10),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                    fontFamily: "karla",
                    fontSize: 17,
                    color: Colors.black,
                    fontWeight: FontWeight.w300,
                  ),
                  children: [
                    TextSpan(text: "Not sure what you want to invest\n"),
                    TextSpan(text: "in?"),
                    TextSpan(
                      text: " See recommendations.",
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: const Color.fromARGB(255, 8, 217, 15),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: const Color.fromARGB(128, 209, 228, 247),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                    borderSide: BorderSide.none,
                  ),
                  hintStyle: TextStyle(
                    color: Color.fromRGBO(153, 153, 153, 1),
                    fontFamily: "karla",
                    fontSize: 15,
                  ),
                  hintText: "Search for investment",
                  prefixIcon: Icon(Icons.search),
                ),
              ),
              SizedBox(height: 30),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    scroll(title: "Real estate"),
                    scroll(title: "Agriculture"),
                    scroll(title: "Gold"),
                    scroll(title: "Transportation"),
                  ],
                ),
              ),
              SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 items per row
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1,
                ),
                itemCount: investments.length,
                itemBuilder: (context, index) {
                  final item = investments[index];
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Top row (image left, % text right for example)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Image.asset(
                              "assets/images/thrive.png",
                              height: 40,
                              width: 40,
                            ),
                            Column(
                              children: [
                                RichText(
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.black,
                                      fontFamily: "karla",
                                      fontWeight: FontWeight.w400,
                                    ),

                                    children: [
                                      TextSpan(
                                        text: "${item["rate"] ?? ""}\n",
                                        style: TextStyle(
                                          color: const Color.fromARGB(
                                            255,
                                            8,
                                            235,
                                            16,
                                          ),
                                          fontSize: 15,
                                        ),
                                      ),
                                      TextSpan(text: item["returns"]),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 40),

                        // Bottom texts
                        Text(
                          item["title"] ?? "",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          item["subtitle"] ?? "",
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              item["price"] ?? "",
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.black,
                              ),
                            ),
                            Container(
                              margin: EdgeInsets.symmetric(horizontal: 15),
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                color: Color.fromRGBO(255, 240, 242, 1),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                "Sold out",
                                style: TextStyle(
                                  color: Color.fromRGBO(255, 100, 124, 1),
                                  fontFamily: "karla",
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, // prevents shifting animation
        backgroundColor: Colors.white,
        selectedItemColor: const Color.fromRGBO(
          0,
          60,
          255,
          1,
        ), // active blue icon
        unselectedItemColor: Colors.grey.shade400, // inactive color
        showUnselectedLabels: true, // keep labels visible
        currentIndex: 0, // default selected item
        
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.savings_outlined),
            label: 'Save',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.work_outline),
            label: 'Portfolio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard),
            label: 'Rewards',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}

// ignore: camel_case_types
class scroll extends StatelessWidget {
  final String title;
  const scroll({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      margin: EdgeInsets.only(right: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Text(title),
    );
  }
}
