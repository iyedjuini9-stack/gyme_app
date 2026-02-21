import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class FinancePage extends StatelessWidget {
  const FinancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "FINANCE DIAGNOSTIC",
          style: TextStyle(
              color: Colors.deepPurple,
              fontWeight: FontWeight.bold),
        ),
        iconTheme:
            const IconThemeData(color: Colors.deepPurple),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            BusinessScoreCard(),
            SizedBox(height: 20),
            RevenueChartCard(),
            SizedBox(height: 20),
            IncomePieCard(),
            SizedBox(height: 20),
            MembershipBarCard(),
            SizedBox(height: 20),
            RiskRadarCard(),
            SizedBox(height: 20),
            ForecastCard(),
          ],
        ),
      ),
    );
  }
}

//// BUSINESS SCORE

class BusinessScoreCard extends StatelessWidget {
  const BusinessScoreCard({super.key});

  @override
  Widget build(BuildContext context) {
    double score = 78;

    Color scoreColor =
        score > 75 ? Colors.green : Colors.orange;

    return _cardContainer(
      child: Column(
        children: [
          const Text("Business Health Score",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple)),
          const SizedBox(height: 20),
          SizedBox(
            height: 150,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  height: 150,
                  width: 150,
                  child: CircularProgressIndicator(
                    value: score / 100,
                    strokeWidth: 12,
                    backgroundColor:
                        Colors.grey.shade300,
                    valueColor:
                        AlwaysStoppedAnimation(scoreColor),
                  ),
                ),
                Text(
                  "$score / 100",
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: scoreColor),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

//// REVENUE CHART

class RevenueChartCard extends StatelessWidget {
  const RevenueChartCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Revenue vs Expenses",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple)),
          const SizedBox(height: 15),
          SizedBox(
            height: 220,
            child: LineChart(
              LineChartData(
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(show: true),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 10),
                      FlSpot(1, 15),
                      FlSpot(2, 18),
                      FlSpot(3, 25),
                      FlSpot(4, 22),
                    ],
                    isCurved: true,
                    color: Colors.deepPurple,
                    barWidth: 4,
                  ),
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 8),
                      FlSpot(1, 12),
                      FlSpot(2, 14),
                      FlSpot(3, 18),
                      FlSpot(4, 20),
                    ],
                    isCurved: true,
                    color: Colors.redAccent,
                    barWidth: 4,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//// PIE INCOME

class IncomePieCard extends StatelessWidget {
  const IncomePieCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Income Breakdown",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple)),
          const SizedBox(height: 15),
          SizedBox(
            height: 200,
            child: PieChart(
              PieChartData(
                sections: [
                  PieChartSectionData(
                      value: 50,
                      color: Colors.deepPurple,
                      title: "Subs"),
                  PieChartSectionData(
                      value: 30,
                      color: Colors.orange,
                      title: "Shop"),
                  PieChartSectionData(
                      value: 20,
                      color: Colors.green,
                      title: "PT"),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

//// MEMBERSHIP BAR

class MembershipBarCard extends StatelessWidget {
  const MembershipBarCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Membership Growth",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple)),
          const SizedBox(height: 15),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                borderData: FlBorderData(show: false),
                barGroups: [
                  BarChartGroupData(x: 0, barRods: [
                    BarChartRodData(
                        toY: 40,
                        color: Colors.deepPurple)
                  ]),
                  BarChartGroupData(x: 1, barRods: [
                    BarChartRodData(
                        toY: 25,
                        color: Colors.redAccent)
                  ]),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

//// RISK RADAR

class RiskRadarCard extends StatelessWidget {
  const RiskRadarCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Risk Radar",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple)),
          const SizedBox(height: 20),
          SizedBox(
            height: 180,
            child: RadarChart(
              RadarChartData(
                radarBackgroundColor:
                    Colors.deepPurple.withOpacity(0.05),
                dataSets: [
                  RadarDataSet(
                    dataEntries: const [
                      RadarEntry(value: 4),
                      RadarEntry(value: 3),
                      RadarEntry(value: 5),
                      RadarEntry(value: 2),
                      RadarEntry(value: 4),
                    ],
                    fillColor:
                        Colors.deepPurple.withOpacity(0.4),
                    borderColor: Colors.deepPurple,
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//// FORECAST

class ForecastCard extends StatelessWidget {
  const ForecastCard({super.key});

  @override
  Widget build(BuildContext context) {
    return _cardContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("3-Month Forecast",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple)),
          const SizedBox(height: 15),
          SizedBox(
            height: 200,
            child: LineChart(
              LineChartData(
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    spots: const [
                      FlSpot(0, 25),
                      FlSpot(1, 30),
                      FlSpot(2, 35),
                    ],
                    isCurved: true,
                    color: Colors.green,
                    barWidth: 4,
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

//// CARD STYLE

Widget _cardContainer({required Widget child}) {
  return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.1),
          blurRadius: 10,
          offset: const Offset(0, 5),
        )
      ],
    ),
    child: child,
  );
}