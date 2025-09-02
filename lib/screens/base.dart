import 'package:flutter/material.dart';

class BaseScreen extends StatefulWidget {
  const BaseScreen({super.key});

  @override
  State<BaseScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends State<BaseScreen> {
  final PageController _pageController = PageController();

  void _goToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  String? selectedValue = "Limit Order";
  int _activeIndex = 0;

  final List<String> orderType = [
    "Limit Order",
    "Market Order",
    "Automatic Order",
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(
              Icons.arrow_back,
              color: Colors.black,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.file_present),
              onPressed: () {},
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              flex: 5,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      margin: EdgeInsets.fromLTRB(16, 0, 16, 0),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Colors.lightBlue,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: Colors.white
                                          .withOpacity(0.1), // Outline color
                                      width: 1, // Outline thickness
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 20,
                                        height: 20,
                                        decoration: const BoxDecoration(
                                          color: Colors.cyanAccent,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Center(
                                          child: Text(
                                            "MI",
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontSize: 10,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      const Text(
                                        "XMK3 - MUHAMAD FAIZ IDRIS",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Left: Circle
                              ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: const Image(
                                  image: AssetImage("assets/images/image.png"),
                                  width: 50,
                                  height: 50,
                                ),
                              ),
                              const SizedBox(width: 10),

                              // Right: Column with 3 rows
                              Expanded(
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            const Text(
                                              "GOTO",
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            Container(
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                      4, 0, 4, 0),
                                              decoration: BoxDecoration(
                                                color: Colors.amberAccent,
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: const Text(
                                                "K",
                                              ),
                                            ),
                                            const SizedBox(width: 4),
                                            InkWell(
                                              onTap: () {},
                                              child: const Icon(
                                                Icons.expand_more,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const Text(
                                          "58",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white,
                                            fontSize: 18,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              "GoTo Gojek Tokopedia Tbk.",
                                              style: TextStyle(
                                                // fontWeight: FontWeight.w500,
                                                color: Colors.grey.shade300,
                                                fontSize: 13,
                                              ),
                                            ),
                                          ],
                                        ),
                                        const Text(
                                          "0(0.00%)",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              "Haircut 100%",
                                              style: TextStyle(
                                                // fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.white, // fill color
                              foregroundColor: Colors.blue, // text color
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  36,
                                ), // rounded corners
                                side: const BorderSide(
                                  color: Colors.blue,
                                  width: 2,
                                ), // border
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 0,
                              ),
                            ),
                            onPressed: () {},
                            child: const Text(
                              "Orderbook",
                              style: TextStyle(
                                fontSize: 16,
                              ),
                            ),
                          ),
                          InkWell(
                              onTap: () {},
                              child: const Text(
                                "Hide Table",
                                style: TextStyle(
                                    color: Colors.blue,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500),
                              ))
                        ],
                      ),
                    ),
                    // const SizedBox(
                    //   height: 10,
                    // ),
                    Table(
                      border: TableBorder(
                        verticalInside: BorderSide(
                          color: Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      children: [
                        TableRow(
                          children: [
                            Container(
                              color: Colors.grey[200],
                              padding: EdgeInsets.all(12),
                              child: TableCell(
                                child: Text(
                                  "Lot",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              color: Colors.grey[200],
                              padding: EdgeInsets.all(12),
                              child: TableCell(
                                child: Text(
                                  "Bid",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                            Container(
                              color: Colors.grey[200],
                              padding: EdgeInsets.all(12),
                              child: TableCell(
                                child: Text(
                                  "Ask",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              color: Colors.grey[200],
                              padding: EdgeInsets.all(12),
                              child: TableCell(
                                child: Text(
                                  "Lot",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "3,253,197",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "57",
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "58",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "4,963,287",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "3,253,197",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "57",
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "58",
                                  style: TextStyle(
                                    color: Colors.green,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "4,963,287",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "3,253,197",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "57",
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "58",
                                  style: TextStyle(
                                    color: Colors.green,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "4,963,287",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "3,253,197",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "57",
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "58",
                                  style: TextStyle(
                                    color: Colors.green,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "4,963,287",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "3,253,197",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "57",
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "58",
                                  style: TextStyle(
                                    color: Colors.green,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "4,963,287",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "3,253,197",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "57",
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "58",
                                  style: TextStyle(
                                    color: Colors.green,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "4,963,287",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "3,253,197",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "57",
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "58",
                                  style: TextStyle(
                                    color: Colors.green,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "4,963,287",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "3,253,197",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "57",
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "58",
                                  style: TextStyle(
                                    color: Colors.green,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "4,963,287",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "",
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "58",
                                  style: TextStyle(
                                    color: Colors.green,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "4,963,287",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "",
                                  style: TextStyle(
                                    color: Colors.red,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "58",
                                  style: TextStyle(
                                    color: Colors.green,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
                              child: TableCell(
                                child: Text(
                                  "4,963,287",
                                  style: TextStyle(
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 1,
                        ),
                      ),
                      padding: const EdgeInsets.all(8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("41,820,943"),
                          Text("SUM"),
                          Text("34,5877,825"),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _activeIndex = 0;
                                _goToPage(0);
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: _activeIndex == 0
                                        ? Colors.blue
                                        : Colors.grey.shade300,
                                    width: 2,
                                  ),
                                ),
                              ),
                              padding: EdgeInsets.symmetric(vertical: 12),
                              child: Center(
                                child: Text(
                                  "Buy",
                                  style: TextStyle(
                                    fontWeight: _activeIndex == 0
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _activeIndex = 1;
                                _goToPage(1);
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    color: _activeIndex == 1
                                        ? Colors.blue
                                        : Colors.grey.shade300,
                                    width: 2,
                                  ),
                                ),
                              ),
                              padding: EdgeInsets.symmetric(vertical: 12),
                              child: Center(
                                child: Text(
                                  "Sell",
                                  style: TextStyle(
                                    fontWeight: _activeIndex == 1
                                        ? FontWeight.bold
                                        : FontWeight.normal,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(
                      height: 300,
                      child: PageView(
                        controller: _pageController,
                        physics: const NeverScrollableScrollPhysics(),
                        allowImplicitScrolling: true,
                        children: const [
                          BuyPage(),
                          SellPage(),
                        ],
                      ),
                    ),
                    // Expanded(
                    //   child: PageView(
                    //     controller: _pageController,
                    //     physics: const NeverScrollableScrollPhysics(),
                    //     allowImplicitScrolling: true,
                    //     children: const [
                    //       BuyPage(),
                    //       SellPage(),
                    //     ],
                    //   ),
                    // ),
                    Row(
                      children: [
                        Column(
                          children: [
                            Text("Available Cash"),
                            Text("Available Cash"),
                          ],
                        ),
                        Column(
                          children: [
                            Text("Buying Limit"),
                            Text("Available Cash"),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Row(
                          children: [
                            Text("Order Type"),
                            Icon(
                              Icons.info,
                            ),
                          ],
                        ),
                        DropdownButton<String>(
                          value: selectedValue,
                          icon: const Icon(Icons.arrow_drop_down),
                          elevation: 16,
                          style: const TextStyle(
                              color: Colors.black, fontSize: 16),
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedValue = newValue;
                            });
                          },
                          items: orderType
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Text("Buy Price"),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.remove),
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.add),
                            )
                          ],
                        )
                      ],
                    ),
                    Row(
                      children: [],
                    ),
                    Row(
                      children: [],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(
                padding: EdgeInsets.all(12),
                // color: Colors.amber,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    boxShadow: [
                      BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          spreadRadius: 5,
                          blurRadius: 7,
                          offset: Offset(0, 0))
                    ]),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text("Total"),
                        Text("Total"),
                      ],
                    ),
                    SizedBox(height: 12),
                    TextButton(
                      onPressed: () {},
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xffF7FFF7),
                        backgroundColor: Colors.green,
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        side: const BorderSide(
                          color: Colors.green,
                          style: BorderStyle.solid,
                        ),
                      ),
                      child: const Text("Buy"),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BuyPage extends StatelessWidget {
  const BuyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Buy Content - can be long"),
        SizedBox(height: 100),
        Text("End of Buy Page"),
      ],
    );
  }
}

class SellPage extends StatelessWidget {
  const SellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Sell Content - different height"),
        Text("End of Sell Page"),
      ],
    );
  }
}
