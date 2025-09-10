// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';

class InputMoneyShareUi extends StatefulWidget {
  const InputMoneyShareUi({super.key});

  @override
  State<InputMoneyShareUi> createState() => _InputMoneyShareUiState();
}

class _InputMoneyShareUiState extends State<InputMoneyShareUi> {
  bool tippStatus = false;

  TextEditingController moneyCtrl = TextEditingController();
  TextEditingController personCtrl = TextEditingController();
  TextEditingController tipCtrl = TextEditingController();

  //method show popup
  Future<void> _showDialog(title, message) async {
    await showDialog<void>(
        context: context,
        barrierDismissible: false, //ปังคับปิด dialog ปุ่มนี้เท่านั้น
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(title),
            content: Text(message),
            actions: [
              TextButton(
                child: const Text('OK'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[100],
      appBar: AppBar(
        title: Text(
          'แชร์เงินกันเถอะ',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.green[300],
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 30, right: 30),
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 30),
              Image.asset(
                'assets/images/money.png',
                width: MediaQuery.of(context).size.width *
                    0.35, //35% ความกว้างของหน้าจอ
                height: MediaQuery.of(context).size.width *
                    0.35, //35% ความสูงของหน้าจอ
                fit: BoxFit.cover,
              ),
              SizedBox(height: 30),
              TextField(
                controller: moneyCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    labelText: 'จํานวนเงิน',
                    labelStyle: TextStyle(color: Colors.black),
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    hintText: '0.00',
                    prefixIcon: Icon(
                      Icons.monetization_on,
                      color: Colors.green[300],
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.green[300]!),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.green[300]!),
                    )),
              ),
              SizedBox(height: 20),
              TextField(
                controller: personCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    labelText: 'จำนวนคน',
                    labelStyle: TextStyle(color: Colors.black),
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                    hintText: '0',
                    prefixIcon: Icon(
                      Icons.person,
                      color: Colors.green[300],
                    ),
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.green[300]!),
                    ),
                    focusedBorder: UnderlineInputBorder(
                      borderSide: BorderSide(color: Colors.green[300]!),
                    )),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Checkbox(
                    onChanged: (value) {
                      setState(() {
                        tippStatus = value!;
                        if (tippStatus == false) {
                          tipCtrl.text = '';
                        }
                      });
                    },
                    value: tippStatus,
                    checkColor: Colors.black,
                    activeColor: Colors.green[300],
                    side: BorderSide(color: Colors.green[300]!),
                  ),
                  Text(
                    'ทิปให้เด็ก',
                    style: TextStyle(color: Colors.black),
                  ),
                ],
              ),
              SizedBox(height: 20),
              TextField(
                controller: tipCtrl,
                enabled: tippStatus,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'จำนวนเงินทิป',
                  labelStyle: TextStyle(color: Colors.black),
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  hintText: '0.00',
                  prefixIcon: Icon(
                    Icons.money,
                    color: Colors.green[300],
                  ),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.green[300]!),
                  ),
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.green[300]!),
                  ),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  double money = 0, person = 0, tip = 0;
                  if (moneyCtrl.text == '') {
                    _showDialog('แจ้งเตือน', 'กรุณากรอกข้อมูลให้ครบ');
                  } else if (personCtrl.text == '') {
                    _showDialog('แจ้งเตือน', 'กรุณากรอกคนให้ครบ');
                  } else if (tippStatus == true && tipCtrl.text == '') {
                    _showDialog('แจ้งเตือน', 'ให้ทิปด้วย');
                  } else {
                    money = double.parse(moneyCtrl.text);
                    person = double.parse(personCtrl.text);
                    // ถ้า tip ไม่ได้ใส่ ให้เป็น 0
                    tip = tipCtrl.text == '' ? 0 : double.parse(tipCtrl.text);
                    var result = (money + tip) / person;
                    _showDialog('ผลลัพธ์', 'จํานวนเงินต่อคน $result บาท');
                  }
                },
                child: Text('คำนวณ', style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green[300],
                  foregroundColor: Colors.white,
                  fixedSize: Size(
                    MediaQuery.of(context).size.width,
                    60,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    moneyCtrl.text = '';
                    personCtrl.text = '';
                    tipCtrl.text = '';
                    tippStatus = false;
                  });
                },
                icon: Icon(Icons.refresh, color: Colors.white),
                label: Text('ยกเลิก', style: TextStyle(fontSize: 20)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  fixedSize: Size(
                    MediaQuery.of(context).size.width,
                    60,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 50),
              Text(
                'Created by Grissana DTI-SAU',
                style: TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
