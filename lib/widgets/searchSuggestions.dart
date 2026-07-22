import 'package:citi_guide/Constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class SearchSuggestions extends StatelessWidget {
  final String place;
  final String city;

  const SearchSuggestions({
    super.key,
    required this.place,
    required this.city,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: 1,
            color: Constants.borderColor, // ✅ Luxury theme border
          ),
        ),
      ),
      child: Row(
        children: [
          // ── Place Name ──
          Text(
            place,
            style: TextStyle(
              color: Constants.textPrimaryColor, // ✅ Dark Slate
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          
          // ── City Name ──
          Text(
            ", $city",
            style: TextStyle(
              color: Constants.textSecondaryColor, // ✅ Gray
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          
          const Spacer(),
          
          // ── Arrow Icon ──
          FaIcon(
            FontAwesomeIcons.arrowRight,
            color: Constants.textSecondaryColor, // ✅ Gray
            size: 16,
          ),
        ],
      ),
    );
  }
}