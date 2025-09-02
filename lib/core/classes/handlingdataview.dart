import 'package:cotton_kids_wear_house/core/classes/statusrequest.dart';
import 'package:flutter/material.dart';

class HandlingDataView extends StatelessWidget {
  final StatusRequest statusRequest;
  final Widget widget;
  const HandlingDataView({super.key, required this.statusRequest, required this.widget});

  @override
  Widget build(BuildContext context) {
    return statusRequest == StatusRequest.loading ? 
      const Center(child: CircularProgressIndicator()) : 
      statusRequest == StatusRequest.offlineFailure ? 
        const Center(child: Text("No Internet Connection")) : 
        statusRequest == StatusRequest.serverFailure ? 
          const Center(child: Text("Server Error")) : 
          statusRequest == StatusRequest.Failure ? 
            const Center(child: Text("An Error Occurred")) : 
            widget;
        
      
    
  }
}