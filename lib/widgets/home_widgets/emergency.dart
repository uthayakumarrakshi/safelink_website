import 'package:first_app/widgets/home_widgets/emergencies/AmbulanceEmergency.dart';
import 'package:first_app/widgets/home_widgets/emergencies/ArmyEmergency.dart';
import 'package:first_app/widgets/home_widgets/emergencies/FirebrigadeEmergency.dart';
import 'package:first_app/widgets/home_widgets/emergencies/policeemergency.dart'
    hide FirebrigadeEmergency;
import 'package:flutter/material.dart';

class Emergency extends StatelessWidget {
  const Emergency({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: PoliceEmergency(),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: AmbulanceEmergency(),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: FirebrigadeEmergency(),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: ArmyEmergency(),
          ),
        ],
      ),
    );
  }
}
