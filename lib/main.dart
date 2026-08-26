import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:test_one/Model/Currency.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;
import 'dart:developer' as developer;
import 'package:intl/intl.dart' as intl;
void main() {
  ListView(children: [Text('Hello')]);
  runApp(NewApp());
}

class NewApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('fa'), // farsi
      ],
      theme: ThemeData(
        fontFamily: "BNazanin",
        textTheme: TextTheme(
          headlineLarge: TextStyle(
            fontFamily: "BNazanin",
            fontSize: 19.5,
            color: Colors.black,
            fontWeight: FontWeight.w800,
          ),

          bodyLarge: TextStyle(
            fontFamily: "BNazanin",
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),

          headlineMedium: TextStyle(
            fontFamily: "BNazanin",
            fontSize: 14,
            color: Colors.black,
            fontWeight: FontWeight.w700,
          ),

          headlineSmall: TextStyle(
            //////// درصد تغییرات منفی
            fontFamily: "BNazanin",
            fontSize: 15,
            color: Color.fromARGB(255, 192, 57, 43),
            fontWeight: FontWeight.w700,
          ),

          bodySmall: TextStyle(
            ///////////   درصد تغییرات مثبت
            fontFamily: "BNazanin",
            fontSize: 15,
            color: Color.fromARGB(255, 39, 174, 96),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Currency> currency = [];

  Future getResponse(BuildContext cntx) async {
    var url =
        "https://sasansafari.com/flutter/api.php?access_key=flutter123456";

    var value = await http.get(Uri.parse(url));

    developer.log(value.body, name: "getResponse");

    if (currency.isEmpty) {
      if (value.statusCode == 200) {
        _showSnackBar(context, "بروزرسانی اطلاعات با موفقیت انجام شد");
        List jsonList = convert.jsonDecode(value.body);
        if (jsonList.length > 0) {
          for (int i = 0; i < jsonList.length; i++) {
            setState(() {
              currency.add(
                Currency(
                  id: jsonList[i]["id"],
                  title: jsonList[i]["title"],
                  price: jsonList[i]["price"],
                  changes: jsonList[i]["changes"],
                  status: jsonList[i]["status"],
                ),
              );
            });
          }
        }
      }
    }
    return value;
  }

  @override
  void initState() {
    super.initState();
    getResponse(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(
        255,
        245,
        240,
        230,
      ), //////// رنگ بگراند اصلی
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 210, 180, 140),

        /// رنگ نوار ایکون فلاتر
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: Image.asset("assets/images/2-koler.png"),
          ),
          SizedBox(width: 5),
          Text("آیکون فلاتر", style: Theme.of(context).textTheme.headlineLarge),
          Expanded(
            child: Align(
              alignment: Alignment.centerLeft,
              child: Image.asset("assets/images/meno.png"),
            ),
          ),
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Image.asset("assets/images/place.png"),
                  SizedBox(width: 3), //////// فاصله از ایکون
                  Text(
                    "فلاتر چیست؟",
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                ],
              ),
              SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "فلاتر یک ابزار برنامه‌نویسی برای ساخت برنامه‌های کاربردی است که توسط گوگل ساخته شده است. با فلاتر می‌توان با نوشتن یک برنامه، برای چندین دستگاه مختلف برنامه ساخت.",
                  style: Theme.of(context).textTheme.bodyLarge,
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  0,
                  30,
                  0,
                  10,
                ), //////////// فاصله نوار ارزپلاگین از متن بالا و ردیف های پایین
                child: Container(
                  width: double.infinity,
                  height:
                      45, //// کلفت و باریک کردن نوار نام ارز پلاگین قیمت تغییرات
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(1000)),
                    color: Color.fromARGB(255, 193, 154, 107),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        "نام آزاد پلاگین",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      Text(
                        "قیمت",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      Text(
                        "تغییرات",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 400,

                /// با این میتونم فیلد های دلار  و قسمت و تغییرات را پایین تر یا بالاتر ببرم
                child: ListfutureBuilder(context),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  0,
                  40,
                  0,
                  0,
                ), ///////////////// نوارپایین بروزرسانی
                child: Container(
                  width: double.infinity,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 255, 250, 240),
                    borderRadius: BorderRadius.circular(1000),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        height: 50,
                        child: TextButton.icon(
                          style: ButtonStyle(
                            backgroundColor: MaterialStateProperty.all(
                              Color.fromARGB(255, 139, 90, 43),
                            ),
                          ),
                          onPressed: () {
                            _showSnackBar(
                              context,
                              "در حال بروز رسانی....",
                            );
                            currency.clear();
                            ListfutureBuilder(context);
                          },
                          icon: Icon(
                            CupertinoIcons.refresh_bold,
                            color: Colors.white,
                          ),
                          label: Center(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(
                                10,
                                0,
                                0,
                                0,
                              ), /////////// دکمه بروزرسانی
                              child: Text(
                                "بروزرسانی",
                                style: Theme.of(
                                  context,
                                ).textTheme.headlineMedium,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        "آخرین بروزرسانی ${_getTime()}",
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      SizedBox(width: 24),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }



  FutureBuilder<dynamic> ListfutureBuilder(BuildContext context) {
    return FutureBuilder(
                builder: (context, snapshot) {
                  return snapshot.hasData
                      ? ListView.separated(
                          physics: BouncingScrollPhysics(),
                          itemCount: currency.length,
                          itemBuilder: (BuildContext context, int postion) {
                            return Padding(
                              padding: const EdgeInsets.fromLTRB(0, 12, 0, 0),
                              child: MyItem(postion, currency),
                            );
                          },
                          separatorBuilder:
                              (BuildContext context, int index) {
                                if (index % 10 == 0) {
                                  return Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      0,
                                      8,
                                      0,
                                      0,
                                    ),
                                    child: tabligh(),
                                  );
                                } else {
                                  return SizedBox.shrink();
                                }
                              },
                        )
                      : Center(child: CircularProgressIndicator());
                },
                future: getResponse(context),
              );
  }

  String _getTime() {
  DateTime now = DateTime.now();

  return intl.DateFormat('HH:mm:ss').format(now);
}
}

void _showSnackBar(BuildContext context, String msg) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(msg, style: Theme.of(context).textTheme.headlineMedium),
      backgroundColor: Colors.green,
    ),
  );
}

class MyItem extends StatelessWidget {
  int position;
  List<Currency> currency;

  MyItem(this.position, this.currency);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 40, /////////////////// ارتفاع نوار های ارزها
      decoration: BoxDecoration(
        boxShadow: <BoxShadow>[
          BoxShadow(blurRadius: 1.0, color: const Color.fromARGB(60, 0, 0, 0)),
        ],
        color: const Color.fromARGB(255, 255, 250, 240),
        borderRadius: BorderRadius.circular(1000),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            currency[position].title!,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Text(
            getFarsiNumber(currency[position].price.toString()),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Text(
            getFarsiNumber(currency[position].changes.toString()),
            style: currency[position].status == "n"
                ? Theme.of(context).textTheme.headlineSmall
                : Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class tabligh extends StatelessWidget {
  const tabligh({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 40, ///////// ارتفاع نوار تبلیغات
      decoration: BoxDecoration(
        boxShadow: <BoxShadow>[
          BoxShadow(blurRadius: 1.0, color: const Color.fromARGB(60, 0, 0, 0)),
        ],
        color: const Color.fromARGB(255, 222, 184, 135),
        borderRadius: BorderRadius.circular(1000),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text("تبلیغات", style: Theme.of(context).textTheme.headlineMedium),
        ],
      ),
    );
  }
}



String getFarsiNumber(String number) {
  const en = ['0','1','2','3','4','5','6','7','8','9'];
  const fa = ['۰','۱','۲','۳','۴','۵','۶','۷','۸','۹'];

  en.forEach((element) {
    number = number.replaceAll(element, fa[en.indexOf(element)]);
  });

  return number;
}