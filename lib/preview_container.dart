import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'radius_model.dart';

class PreviewContainer extends StatelessWidget {
  const PreviewContainer({super.key});

  @override
  Widget build(BuildContext context) {

    final radiusModel = context.watch<RadiusModel>();

    return Center(
      child: Container(
        height: 150.0,
        width: 150.0,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(radiusModel.topLeft),
            topRight: Radius.circular(radiusModel.topRight),
            bottomLeft: Radius.circular(radiusModel.bottomLeft),
            bottomRight: Radius.circular(radiusModel.bottomRight),
          )
        ),
      ),
    );
  }
}