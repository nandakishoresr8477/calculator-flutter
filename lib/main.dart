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
  List<String> history = [];

  Future<void> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      history = prefs.getStringList('history') ?? [];
    });
  }

  Future<void> saveHistory() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList('history', history);
  }

  @override
  void initState() {
    super.initState();
    loadHistory();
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
            Container(
              padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "History",
                    style: TextStyle(color: Colors.white, fontSize: 25),
                  ),
                  ...history.reversed.map(
                    (item) => Padding(
                      padding: EdgeInsets.all(8),
                      child: Text(
                        item,
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () async {
                      setState(() {
                        history.clear();
                      });

                      await saveHistory();
                    },
                    child: Text(
                      "Clear History",
                      style: TextStyle(color: Colors.red),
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

  Widget calcButton(String text, Color bgcolor) {
    return InkWell(
      onTap: () async {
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
          final calc = double.tryParse(calculatedvalue);
          final input = double.tryParse(inputvalue);
          if (calc == null || input == null || operator.isEmpty) {
            return;
          }

          if (operator == "/" && input == 0) {
            setState(() {
              inputvalue = "Error";
              calculatedvalue = "";
              operator = "";
            });
            return;
          }

          String first = calculatedvalue;
          String second = inputvalue;
          String currentOperator = operator;

          setState(() {
            if (operator == "+") {
              inputvalue = (calc + input).toString();
            } else if (operator == "-") {
              inputvalue = (calc - input).toString();
            } else if (operator == "*") {
              inputvalue = (calc * input).toString();
            } else if (operator == "/") {
              inputvalue = (calc / input).toString();
            }

            history.add("$first $currentOperator $second = $inputvalue");
            calculatedvalue = "";
            operator = "";
          });

          await saveHistory();
        } else {
          setState(() {
            if (inputvalue == "Error") {
              inputvalue = text;
            } else {
              inputvalue = inputvalue + text;
            }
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
