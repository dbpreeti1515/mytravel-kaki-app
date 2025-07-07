
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';




class ProfileController extends GetxController {
  static ProfileController get instance => Get.find();

  RxBool isProfileUpdate = false.obs;
  RxBool isLoading = false.obs;


  RxBool isInitilized = false.obs;
  RxBool onInitRun = false.obs;


  @override
  Future<void> onInit() async {
   // CurrentUserController currentUserController = Get.put(CurrentUserController());
    if(onInitRun.value){
      return;
    }
    try {
      isInitilized.value = false;
      print("-----------------------------profile screen controller 1");
     // await currentUserController.fetchUserDataUid(context);
    }  catch (e,s) {
      print("-----------------------------profile screen controller $s");
    } finally{
      isInitilized.value = true;
      print("-----------------------------profile screen controller 2");
      super.onInit();
    }

  }

  // Future<Map<String, String>?> fetchCMSData(BuildContext context, String pageName) async {
  //   Map<String, String>? cmsData;
  //   try {
  //    // CollectionReference cmsCollection = FirebaseFirestore.instance.collection('cms');
  //
  //    // QuerySnapshot querySnapshot = await cmsCollection.where('page_name', isEqualTo: pageName).get();
  //
  //     if (querySnapshot.docs.isNotEmpty) {
  //       var doc = querySnapshot.docs.first;
  //       cmsData = {
  //         "page_name": doc["page_name"] ?? "",
  //         "description": doc["description"] ?? "",
  //         "status": doc["status"] ?? "",
  //       };
  //     } else {
  //       Fluttertoast.showToast(msg: "No data found for $pageName");
  //     }
  //   } catch (e) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(content: Text("Error fetching CMS data: $e")),
  //     );
  //   } finally {
  //     // Any cleanup or logging can be done here
  //   }
  //
  //   return cmsData;
  // }


}