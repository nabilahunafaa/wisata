import 'package:flutter/material.dart';
import 'package:wisata/widget/grid.dart';
import 'package:wisata/widget/list.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('ListView dan GridView'),
          centerTitle: true,
          bottom: const TabBar(
            tabs: [
              Tab(
                icon: Icon(Icons.list),
                text: 'ListView',
              ),
              Tab(
                icon: Icon(Icons.grid_on),
                text: 'GridView',
              ),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            TampilanList(),
            TampilanGrid(),
          ],
        ),
      ),
    );
  }
}
