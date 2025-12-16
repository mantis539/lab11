import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'radius_model.dart';

class ControlSection extends StatelessWidget {
  const ControlSection({super.key});

  @override
  Widget build(BuildContext context) {

    final radiusModel = context.read<RadiusModel>();

    return Row(
        children: [
          Expanded(
            child: Column(
            children: [
              _buildRadiusSlider(
                  context,
                  'Top Left',
                      (model) => model.topLeft,
                  radiusModel.setTopLeft
              ),
              _buildRadiusSlider(
                context,
                'Bottom Left',
                    (model) => model.bottomLeft,
                radiusModel.setBottomLeft,
              ),
            ],
          ),
          ),
          SizedBox(width: 50.0,),

          Expanded(
            child: Column(
            children: [
              _buildRadiusSlider(
                  context,
                  'Top Right',
                      (model) => model.topRight,
                  radiusModel.setTopRight
              ),
              _buildRadiusSlider(
                context,
                'Bottom Right',
                    (model) => model.bottomRight,
                radiusModel.setBottomRight,
              ),
            ],
          ),
          )
        ]
    );
  }

  Widget _buildRadiusSlider(
      BuildContext context,
      String label,
      double Function(RadiusModel) selector,
      Function(double) onChanged,
      ){
    return Selector<RadiusModel, double>(
        selector: (context, model) => selector(model),
        builder: (context, radiusValue, child) {
          return Padding(
            padding: const EdgeInsets.symmetric(
                vertical: 8.0, horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$label: ${radiusValue.toStringAsFixed(1)}'),
                Slider(
                  value: radiusValue,
                  min: 0.0,
                  max: 75.0,
                  onChanged: onChanged,
                ),
              ],
            ),
          );
        }
    );
  }
}