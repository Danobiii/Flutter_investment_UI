import 'package:flutter/material.dart';
import 'package:investment_homepage/SavePage.dart';

import 'package:investment_homepage/RewardsPage.dart';
import 'package:investment_homepage/PortfolioPage.dart';
import 'package:investment_homepage/AccountPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeBody(),
    const Savepage(),
    const PortfolioPage(),
    const RewardsPage(),
    const AccountPage(),
  ];
  // void _onItemTapped(int index) {
  //   setState(() {
  //     _selectedIndex = index;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        leading: IconButton(
          onPressed: () {},
          icon: Icon(Icons.arrow_back_ios, size: 20.0),
        ),
      ),
      body: IndexedStack(index: _selectedIndex, children: _pages),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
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
        // default selected item
        items: const [
          // MaterialPageRoute(builder: builder)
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

class HomeBody extends StatelessWidget {
  const HomeBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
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
                          Image.asset(item.logo, height: 40, width: 40),
                          Column(
                            children: [
                              Text(
                                textAlign: TextAlign.center,
                                item.thirty,
                                style: TextStyle(
                                  color: Colors.green,
                                  fontFamily: "karla",
                                  fontSize: 10,
                                ),
                              ),
                              Text(
                                style: TextStyle(
                                  fontFamily: "karla",
                                  fontSize: 10,
                                ),
                                item.returns,
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),

                      // Bottom texts
                      Text(
                        item.name,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Text(
                        item.unit,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            item.price,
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
                              item.status,
                              style: TextStyle(
                                color: Color.fromRGBO(255, 100, 124, 1),
                                fontFamily: "karla",
                                fontSize: 12,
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
    );
  }
}

class Investment {
  final String logo;
  final String returns;
  final String name;
  final String price;
  final String unit;
  final String status;
  final String thirty;

  Investment({
    required this.logo,
    required this.returns,
    required this.name,
    required this.price,
    required this.unit,
    required this.status,
    required this.thirty,
  });
}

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

final List<Investment> investments = [
  Investment(
    logo: "assets/images/middlechase.png",
    thirty: "30% ",
    returns: "Returns in 9 months",

    name: "PropertyVest",
    unit: "per unit",
    price: " ₦5,000",
    status: "Sold out",
  ),
  Investment(
    logo: "assets/images/middlechase.png",
    thirty: "30% ",
    returns: "Returns in 9 months",
    name: "PropertyVest",
    unit: "per unit",
    price: " ₦5,000",
    status: "Sold out",
  ),
  Investment(
    logo: "assets/images/agritech.png",
    thirty: "30%",
    returns: "Returns in 9 months",
    name: "Cashew Nuts",
    unit: "per unit",
    price: " ₦5,000",
    status: "Sold out",
  ),
  Investment(
    logo: "assets/images/agritech.png",
    thirty: "30% ",
    returns: "Returns in 9 months",
    name: "Cashew Nuts",
    unit: "per unit",
    price: " ₦5,000",
    status: "Sold out",
  ),
  Investment(
    logo: "assets/images/thrive.png",
    thirty: "30%",
    returns: "Returns in 9 months",
    name: "Cashew Nuts",
    unit: "per unit",
    price: " ₦15,000",
    status: "Sold out",
  ),
  Investment(
    logo: "assets/images/thrive.png",
    thirty: "30%",
    returns: "Returns in 9 months",
    name: "Cashew Nuts",
    unit: "per unit",
    price: " ₦15,000",
    status: "Sold out",
  ),
];
