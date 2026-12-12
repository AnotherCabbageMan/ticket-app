import 'package:flutter/material.dart';
import 'package:ticket_app/base/res/media.dart';
import 'package:ticket_app/base/res/style/app_styles.dart';

class Hotel extends StatelessWidget {
  final Map<String, dynamic> hotel;
  final bool wholeScreen;
  const Hotel({super.key, required this.hotel, this.wholeScreen = false});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      padding: const EdgeInsets.all(8.0),
      width: wholeScreen ? null : size.width * 0.6,
      height: wholeScreen ? null : 350,
      margin: EdgeInsets.only(right: wholeScreen ? 0 : 16),
      decoration: BoxDecoration(
        color: AppStyles.primaryColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1.2,
            child: Container(
              decoration: BoxDecoration(
                color: AppStyles.primaryColor,
                borderRadius: BorderRadius.circular(12),
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage("assets/images/${hotel['image']}"),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              hotel['place'],
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppStyles.headLineStyle3.copyWith(color: AppStyles.kakiColor),
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    hotel['destination'],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppStyles.headLineStyle4.copyWith(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  "\$${hotel['price']}/night",
                  style: AppStyles.headLineStyle4.copyWith(color: AppStyles.kakiColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}