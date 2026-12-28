import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  double size = 0;
  String inputvalue = "";
  String calculatedvalue = "";
  String operator = "";

  Future<void> saveResult() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('last_result', inputvalue);
  }

  Future<void> loadResult() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      inputvalue = prefs.getString('last_result') ?? "";
    });
  }

  @override
  void initState() {
    super.initState();
    loadResult();
  }

  @override
  Widget build(BuildContext context) {
    size = MediaQuery.of(context).size.width / 5;

    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        body: ListView(
          children: [
            Container(
              alignment: Alignment.bottomRight,
              child: Text(
                inputvalue,
                style: TextStyle(fontSize: 100, color: Colors.white),
              ),
            ),
            Column(
              children: [
                Row(
                  children: [
                    calcButton("7", Colors.blue),
                    calcButton("8", Colors.blue),
                    calcButton("9", Colors.blue),
                    calcButton("/", Colors.grey),
                  ],
                ),
                Row(
                  children: [
                    calcButton("4", Colors.blue),
                    calcButton("5", Colors.blue),
                    calcButton("6", Colors.blue),
                    calcButton("*", Colors.grey),
                  ],
                ),
                Row(
                  children: [
                    calcButton("1", Colors.blue),
                    calcButton("2", Colors.blue),
                    calcButton("3", Colors.blue),
                    calcButton("-", Colors.grey),
                  ],
                ),
                Row(
                  children: [
                    calcButton("0", Colors.blue),
                    calcButton(".", Colors.blue),
                    calcButton("=", Colors.blue),
                    calcButton("+", Colors.grey),
                  ],
                ),
              ],
            ),
            calcButton("clear", Colors.black),
          ],
        ),
      ),
    );
  }

  Widget calcButton(String text, Color bgcolor) {
    return InkWell(
      onTap: () {
        if (text == "clear") {
          setState(() {
            inputvalue = "";
            calculatedvalue = "";
            operator = "";
          });
        } else if (text == "+" || text == "-" || text == "*" || text == "/") {
          setState(() {
            calculatedvalue = inputvalue;
            inputvalue = "";
            operator = text;
          });
        } else if (text == "=") {
          setState(() {
            double calc = double.parse(calculatedvalue);
            double input = double.parse(inputvalue);

            if (operator == "+") {
              inputvalue = (calc + input).toString();
            } else if (operator == "-") {
              inputvalue = (calc - input).toString();
            } else if (operator == "*") {
              inputvalue = (calc * input).toString();
            } else if (operator == "/") {
              inputvalue = (calc / input).toString();
            }
          });

          saveResult();
        } else {
          setState(() {
            inputvalue = inputvalue + text;
          });
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: bgcolor,
          borderRadius: BorderRadius.circular(100),
        ),
        margin: EdgeInsets.all(10),
        height: size,
        width: size,
        alignment: Alignment.center,
        child: Text(text, style: TextStyle(color: Colors.white, fontSize: 30)),
      ),
    );
  }
}
