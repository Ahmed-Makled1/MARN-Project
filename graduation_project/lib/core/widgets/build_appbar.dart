import 'package:flutter/material.dart';

Widget buildAppBar(context) {
  return Container(
    width: 401.99,
    height: 47.97,
    padding: const EdgeInsets.only(right: 0.03),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      spacing: 11.99,
      children: [
        Container(
          width: 47.97,
          height: 47.97,
          decoration: ShapeDecoration(
            gradient: LinearGradient(
              begin: Alignment(0.50, 0.00),
              end: Alignment(0.50, 1.00),
              colors: [const Color(0xFFAD8B73), const Color(0xFFCEAB93)],
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            shadows: [
              BoxShadow(
                color: Color(0x19000000),
                blurRadius: 6,
                offset: Offset(0, 4),
                spreadRadius: -4,
              ),
              BoxShadow(
                color: Color(0x19000000),
                blurRadius: 15,
                offset: Offset(0, 10),
                spreadRadius: -3,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 22.98,
                height: 35.98,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      top: -2.11,
                      child: Text(
                        'M',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontFamily: 'Segoe UI Emoji',
                          fontWeight: FontWeight.w700,
                          height: 1.50,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          width: 99.29,
          height: 47.97,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: -3.11,
                child: Text(
                  'MARN',
                  style: TextStyle(
                    color: const Color(0xFF3D3128),
                    fontSize: 32,
                    fontFamily: 'Segoe UI Emoji',
                    fontWeight: FontWeight.w700,
                    height: 1.50,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
