// lib/features/calling_list/presentation/profile_settings_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterapitest/config/assets/app_icons.dart';
import 'package:flutterapitest/config/assets/app_images.dart';
import 'package:flutterapitest/data/repostories/calling_list_repository.dart';
import 'package:flutterapitest/presentation/get_list/get_list_page.dart';
import 'package:flutterapitest/presentation/profile_settings/cubit/calling_list_cubit.dart';
import 'package:flutterapitest/presentation/profile_settings/cubit/calling_list_state.dart';
import '../../../core/api_client.dart';

class ProfileSettingsPage extends StatefulWidget {
  final String userName;
  final String email;

  const ProfileSettingsPage({
    super.key,
    required this.userName,
    required this.email,
  });

  @override
  State<ProfileSettingsPage> createState() => _ProfileSettingsPageState();
}

class _ProfileSettingsPageState extends State<ProfileSettingsPage> {
  @override
  void initState() {
    super.initState();
    // show bottom sheet automatically when page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showCallingListSheet(context);
    });
  }

  void _showCallingListSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return BlocProvider(
          create: (_) {
            final repo = CallingListRepository(ApiClient());
            final cubit = CallingListCubit(repo);
            // call API automatically on open
            cubit.fetchLists();
            return cubit;
          },
          child: const _CallingListBottomSheet(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        title: Row(
          children: const [
            Text(
              "Setting",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            color: Colors.blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    child: Image.asset(AppImages.defaultUser),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hello ${widget.userName}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        widget.email,
                        style: const TextStyle(color: Colors.black54),
                      ),
                      Text(
                        "Mobile: Not Set", // 🆕 رقم موبايل افتراضي
                        style: const TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 15),
          Container(
            height: 50,
            alignment: Alignment.center,
            color: Color(0xff1E3365),
            child: Text(
              'Profile Settings',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.black),
            ),
            child: Column(
              children: [
                Card(
                  color: Colors.grey.shade200,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 2,
                  child: ListTile(
                    leading: const Icon(
                      Icons.language_rounded,
                      color: Colors.black,
                    ),
                    title: const Text("App Language"),
                    trailing: CustomIconButton(assetPath: AppImages.arrow),
                  ),
                ),
                Card(
                  color: Colors.grey.shade200,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 2,
                  child: ListTile(
                    leading: const Icon(Icons.lock, color: Colors.black),
                    title: const Text("Change Password"),
                    trailing: CustomIconButton(assetPath: AppImages.arrow),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CallingListBottomSheet extends StatelessWidget {
  const _CallingListBottomSheet();

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<CallingListCubit>();

    return Container(
      height: MediaQuery.of(context).size.height * 0.45,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        children: [
          // ===== Header Blue Bar =====
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xff1E3365),
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: const Center(
              child: Text(
                "CALLING LISTS",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // ===== Select List + Refresh =====
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  SizedBox(height: 35),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Select Calling List",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => cubit.fetchLists(),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: const [
                              Icon(Icons.refresh, color: Colors.blue, size: 18),
                              SizedBox(width: 4),
                              Text(
                                "Refresh",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Test List",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Row(children: const [SizedBox(width: 4)]),
                      IconButton(
                        icon: Image.asset(
                          AppImages.arrow,
                          color: Colors.black,
                          height: 20,
                          width: 20,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const GetListPage(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 12),

          // ===== Lists from API =====
          Expanded(
            child: BlocBuilder<CallingListCubit, CallingListState>(
              builder: (context, state) {
                if (state is CallingListLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is CallingListLoaded) {
                  return ListView.builder(
                    itemCount: state.lists.length,
                    itemBuilder: (context, index) {
                      final item = state.lists[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 1,
                        child: ListTile(
                          title: Text(item["name"] ?? "No Name"),
                          trailing: const Icon(
                            Icons.arrow_forward_ios,
                            size: 16,
                          ),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => GetListPage()),
                            );
                          },
                        ),
                      );
                    },
                  );
                } else if (state is CallingListError) {
                  return Center(child: Text("Error: ${state.message}"));
                }
                return const Center(child: Text("Press refresh to load lists"));
              },
            ),
          ),
        ],
      ),
    );
  }
}
