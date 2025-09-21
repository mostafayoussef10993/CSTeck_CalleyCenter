// lib/features/calling_list/presentation/get_list_page.dart
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterapitest/common/common_drawer.dart';
import 'package:flutterapitest/config/assets/app_topbar.dart';
import 'package:flutterapitest/data/repostories/get_list_repository.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'cubit/get_list_cubit.dart';
import 'cubit/get_list_state.dart';

class GetListPage extends StatelessWidget {
  const GetListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetListCubit(GetListRepository())..loadList(),
      child: Scaffold(
        appBar: CustomAppBar(),
        drawer: const CustomDrawer(),
        body: BlocBuilder<GetListCubit, GetListState>(
          builder: (context, state) {
            if (state is GetListLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is GetListError) {
              return Center(child: Text("Error: ${state.message}"));
            } else if (state is GetListLoaded) {
              final data = state.listData;

              // helper function علشان نضمن النسبة صح
              double safePercent(int value, int total) {
                if (total <= 0) return 0.0;
                return (value / total).clamp(0.0, 1.0);
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    // Card
                    Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 2,
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        title: Text(
                          data.name,
                          style: const TextStyle(fontSize: 18),
                        ),
                        subtitle: Text(
                          "${data.totalCalls} CALLS",
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        trailing: CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.blue,
                          child: const Text(
                            "S",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Chart
                    SizedBox(
                      height: 200,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CircularPercentIndicator(
                            radius: 80,
                            lineWidth: 20,
                            percent: 1,
                            progressColor: Colors.blue,
                            backgroundColor: Colors.transparent,
                            circularStrokeCap: CircularStrokeCap.round,
                          ),
                          CircularPercentIndicator(
                            radius: 80,
                            lineWidth: 20,
                            percent: safePercent(data.pending, data.totalCalls),
                            progressColor: Colors.orange,
                            backgroundColor: Colors.transparent,
                            circularStrokeCap: CircularStrokeCap.round,
                            startAngle: 180,
                          ),
                          CircularPercentIndicator(
                            radius: 80,
                            lineWidth: 20,
                            percent: safePercent(data.done, data.totalCalls),
                            progressColor: Colors.green,
                            backgroundColor: Colors.transparent,
                            circularStrokeCap: CircularStrokeCap.round,
                            startAngle: 270,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Stats
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildStatCard(
                          "Pending",
                          "${data.pending} Calls",
                          Colors.orange.shade300,
                        ),
                        _buildStatCard(
                          "Done",
                          "${data.done} Calls",
                          Colors.green.shade300,
                        ),
                        _buildStatCard(
                          "Schedule",
                          "${data.schedule} Calls",
                          Colors.purple.shade300,
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          "Start Calling Now",
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }

            return const Center(child: Text("No Data"));
          },
        ),
      ),
    );
  }

  Widget _buildStatCard(String title, String value, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
