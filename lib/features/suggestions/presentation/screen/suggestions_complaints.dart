import 'dart:io';

import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_driver/core/shared_widgets/custom_app_bar.dart';
import 'package:yalla_gai_driver/core/shared_widgets/custom_button.dart';
import 'package:yalla_gai_driver/core/shared_widgets/custom_textfield.dart';
import 'package:yalla_gai_driver/core/shared_widgets/gap.dart';

class SuggestionsPage extends StatefulWidget {
  @override
  _SuggestionsPageState createState() => _SuggestionsPageState();
}

class _SuggestionsPageState extends State<SuggestionsPage> {
  File? _suggestionFile;
  File? _complaintFile;
  TextEditingController text = TextEditingController();
  Future pickFile(String type) async {
    FilePickerResult? suggestionResult = await FilePicker.platform.pickFiles();

    if (type == 'suggestion' && suggestionResult != null) {
      setState(() {
        _suggestionFile = File(suggestionResult.files.single.path!);
      });
    } else if (type == 'complaint' && suggestionResult != null) {
      setState(() {
        _complaintFile = File(suggestionResult.files.single.path!);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Suggestions & Complaints',
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text(
                'Suggestions',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              Gap(),
              TextField(
                style: Theme.of(context).textTheme.bodyMedium!,
                minLines: 6,
                maxLines: null,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(color: Colors.grey[200]!)),
                  labelText: 'Enter your suggestion',
                  alignLabelWithHint: true,
                  labelStyle: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(fontSize: 16),
                ),
              ),
              Gap(),
              Container(
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[200]!),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                child: InkWell(
                  onTap: () => pickFile('suggestion'),
                  child: Row(
                    children: <Widget>[
                      IconButton(
                        icon: Icon(Icons.insert_drive_file_rounded),
                        onPressed: () {},
                      ),
                      Text(
                        'Attach any file or picture',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              if (_suggestionFile != null)
                Text(
                  'File selected: ${_suggestionFile!.path}',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(fontSize: 8, fontWeight: FontWeight.w400),
                ),
              Gap(
                h: 40,
              ),
              Text(
                'Complaints',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              Gap(),
              TextField(
                style: Theme.of(context).textTheme.bodyMedium!,
                minLines: 6,
                maxLines: null,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      borderSide: BorderSide(color: Colors.grey[200]!)),
                  labelText: 'Enter your complaint',
                  alignLabelWithHint: true,
                  labelStyle: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(fontSize: 16),
                ),
              ),
              Gap(),
              Container(
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey[200]!),
                    borderRadius: BorderRadius.all(Radius.circular(10))),
                child: InkWell(
                  onTap: () => pickFile('complaint'),
                  child: Row(
                    children: <Widget>[
                      IconButton(
                        icon: Icon(Icons.insert_drive_file_rounded),
                        onPressed: () {},
                      ),
                      Text(
                        'Attach any file or picture',
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
              if (_complaintFile != null)
                Text(
                  'File selected: ${_complaintFile!.path}',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium!
                      .copyWith(fontSize: 8, fontWeight: FontWeight.w400),
                ),
              Gap(
                h: 40,
              ),
              CustomButton(
                buttonText: 'send',
                borderRadius: 10,
                width: 40.w,
                onPressed: () {},
              )
            ],
          ),
        ),
      ),
    );
  }
}
