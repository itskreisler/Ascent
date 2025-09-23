import 'package:ascent/global_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'logic.dart';

class InfoPage extends StatelessWidget {
  InfoPage({Key? key}) : super(key: key);

  final logic = Get.put(InfoLogic());

  @override
  Widget build(BuildContext context) {
    return Material(
        child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Image.network(
                  "https://0.gravatar.com/avatar/3915902215ca977d6e1e82f82540cf1aab004717f087e996cb5ffaab43a8c681?size=1024",
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(
                width: 20,
              ),
              const Text(
                "403F",
                style: TextStyle(fontSize: 30),
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Text(
            tr('info_page.source_code_at'),
            style: const TextStyle(fontSize: 15),
          ),
          const Text(
            "https://github.com/4o3F/Ascent",
            style: TextStyle(fontSize: 15, color: Colors.indigoAccent),
          ),
          const SizedBox(
            height: 20,
          ),
          Text(
            tr('info_page.version', args: [GlobalState.version]),
            style: const TextStyle(fontSize: 15, color: Colors.orangeAccent),
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                tr('info_page.language'),
                style: const TextStyle(fontSize: 15),
              ),
              const SizedBox(width: 10),
              DropdownButton<Locale>(
                value: context.locale,
                onChanged: (Locale? newLocale) {
                  if (newLocale != null) {
                    logic.changeLocale(context, newLocale);
                  }
                },
                items: GlobalState.supportedLocale
                    .map<DropdownMenuItem<Locale>>((Locale value) {
                  return DropdownMenuItem<Locale>(
                    value: value,
                    child: Text(value.toLanguageTag()),
                  );
                }).toList(),
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Text(
            tr('info_page.contact_me'),
            style: const TextStyle(fontSize: 15),
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(tr('info_page.email')),
              const Text("4o3f@proton.me",
                  style: TextStyle(color: Colors.blueAccent)),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(tr('info_page.discord')),
              const Text("403F", style: TextStyle(color: Colors.blueAccent)),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(tr('info_page.qq')),
              const Text("855857816", style: TextStyle(color: Colors.blueAccent)),
            ],
          ),
        ],
      ),
    ));
  }
}
