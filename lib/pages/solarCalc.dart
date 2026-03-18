import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CalculSolar extends StatefulWidget {
  const CalculSolar({super.key});

  @override
  State<CalculSolar> createState() => _CalculSolarState();
}

class _CalculSolarState extends State<CalculSolar> {
  double tempscharge = 0;
  double temps_autonomie = 0;
  bool EstSurcharge = false;
  final puissance_controller = TextEditingController();
  final Amperage_controller = TextEditingController();
  final capacite_controller = TextEditingController();
  final sortie_controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Color(0xFFF4EEEE)),
      body: Container(
        color: Color(0xFFF4EEEE),
        padding: EdgeInsets.symmetric(horizontal: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 10),
            Text(
              "SolarCalc",
              textAlign: TextAlign.center,
              style: GoogleFonts.kavoon(
                color: Color(0xFF21335D),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: puissance_controller,
              decoration: InputDecoration(
                labelText: "Puissance panneaux solaire (watt)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Color(0xFF21335D), width: 2),
                ),
              ),
            ),

            SizedBox(height: 20),
            TextField(
              controller: Amperage_controller,
              decoration: InputDecoration(
                labelText: "Ampérage contrôleur",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(
                    color: EstSurcharge ? Color(0xFFEF290B) : Color(0xFF21335D),
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(
                    color: EstSurcharge ? Color(0xFFEF290B) : Color(0xFF21335D),
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(
                    color: EstSurcharge ? Color(0xFFEF290B) : Color(0xFF21335D),
                    width: 2,
                  ),
                ),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 20),
            TextField(
              controller: capacite_controller,
              decoration: InputDecoration(
                labelText: "Capacité batterie (AH)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: const Color(0xFF21335D)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Color(0xFF21335D), width: 2),
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: sortie_controller,
              decoration: InputDecoration(
                labelText: "Puissance de sortie",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Color(0xFF21335D)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide(color: Color(0xFF21335D), width: 2),
                ),
              ),
            ),
            SizedBox(height: 20),
            MaterialButton(
              onPressed: () {
                setState(() {
                  var puissance = double.tryParse(puissance_controller.text);
                  var amperage = double.tryParse(Amperage_controller.text);
                  var capacite = double.tryParse(capacite_controller.text);
                  var puissancesortie = double.tryParse(sortie_controller.text);
                  if (puissance == null ||
                      amperage == null ||
                      capacite == null ||
                      puissancesortie == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Les valeurs saisies doivent être des chiffres",
                        ),
                        backgroundColor: Color(0xFFEF290B),
                      ),
                    );
                    return;
                  }
                  setState(() {
                    EstSurcharge = (puissance / 12) > amperage;
                    if (!EstSurcharge) {
                      tempscharge = (capacite * 12) / puissance;
                      temps_autonomie = (capacite * 12) / puissancesortie;
                    } else {
                      tempscharge = 0;
                      temps_autonomie = 0;
                    }
                  });
                });
              },
              color: const Color(0xFF21335D),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              textColor: Colors.white,
              child: Text(
                "Calculer",
                style: GoogleFonts.inter(color: Colors.white, fontSize: 14),
              ),
            ),
            SizedBox(height: 20),
            DotLine(dotCount: 60, dotSize: 1.5, color: Color(0xFF21335D)),
            SizedBox(height: 8),
            RichText(
              textAlign: TextAlign.start,
              text: TextSpan(
                text: "Temps de charge min. ",
                style: GoogleFonts.inter(
                  color: Color(0xFF21335D),
                  fontSize: 14,
                ),
                children: [
                  TextSpan(
                    text: " | ",
                    style: GoogleFonts.inter(
                      color: Color(0xFF21335D),
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  TextSpan(
                    text: EstSurcharge ? "Surcharge" : "$tempscharge h",
                    style: GoogleFonts.inter(
                      color:
                          EstSurcharge ? Color(0xFFEF290B) : Color(0xFF21335D),
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            DotLine(dotCount: 60, dotSize: 1.5, color: Color(0xFF21335D)),
            SizedBox(height: 8),
            RichText(
              textAlign: TextAlign.start,
              text: TextSpan(
                text: "Periode d'Autonomie   ",
                style: GoogleFonts.inter(
                  color: Color(0xFF21335D),
                  fontSize: 14,
                ),
                children: [
                  TextSpan(
                    text: " | ",
                    style: GoogleFonts.inter(
                      color: Color(0xFF21335D),
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  TextSpan(
                    text: EstSurcharge ? "Surcharge" : "$tempscharge h",
                    style: GoogleFonts.inter(
                      color:
                          EstSurcharge ? Color(0xFFEF290B) : Color(0xFF21335D),
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            DotLine(dotCount: 60, dotSize: 1.5, color: Color(0xFF21335D)),
          ],
        ),
      ),
    );
  }
}

class DotLine extends StatelessWidget {
  final int dotCount;
  final double dotSize;
  final Color color;
  const DotLine({
    this.dotCount = 20,
    this.dotSize = 4,
    this.color = const Color.fromARGB(255, 3, 31, 53),
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: List.generate(dotCount, (index) {
        return Container(
          width: dotSize,
          height: dotSize,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        );
      }),
    );
  }
}
