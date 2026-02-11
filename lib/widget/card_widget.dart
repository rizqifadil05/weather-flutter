import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class InfoCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  final double valueSize;
  final double labelSize;
  

  const InfoCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.valueSize,
    required this.labelSize
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: 100,
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: iconColor,
            size: 30,
          ),
          SizedBox(height: 5),
          Text(
            textAlign: TextAlign.center,
            value, style: GoogleFonts.poppins(             
              fontSize: valueSize,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 5),
          Text(
            textAlign: TextAlign.center,
            label, style: GoogleFonts.poppins(             
              fontSize: labelSize,
              fontWeight: FontWeight.w500,
              color: Colors.grey
            ),
          ),
        ],      
      ),
    );
  }
}