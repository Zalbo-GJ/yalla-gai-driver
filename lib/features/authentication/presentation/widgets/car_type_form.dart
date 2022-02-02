import 'package:flutter/material.dart';

import '../../../../core/utils/car_types.dart';

class CarTypeForm extends StatefulWidget {
  final TextEditingController controller;

  const CarTypeForm({super.key, required this.controller});

  @override
  _CarTypeFormState createState() => _CarTypeFormState();
}

class _CarTypeFormState extends State<CarTypeForm> {
  final _formKey = GlobalKey<FormState>();
  String _carType = 'Audi';

  @override
  void initState() {
    super.initState();
    widget.controller.text = _carType;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                borderRadius: BorderRadius.circular(12),
                value: _carType,
                isExpanded: true,
                onChanged: (newValue) {
                  setState(() {
                    _carType = newValue ?? '';
                    widget.controller.text = newValue ?? '';
                  });
                },
                items: carBrands.map((String item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(item, style: Theme.of(context).textTheme.bodySmall),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
