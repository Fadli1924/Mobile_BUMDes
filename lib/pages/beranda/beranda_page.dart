import 'package:flutter/material.dart';

import './search_field.dart';
import './mobil_list.dart';
import './mobil_card.dart';

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        title: const SearchField(),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),

            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                mainAxisExtent: 250,
              ),

              itemCount: mobilList.length,

              itemBuilder: (context, index) {
                final mobil = mobilList[index];

                return MobilCard(
                  judul: mobil['judul'].toString(),
                  harga: mobil['harga'].toString(),
                  foto: mobil['foto'].toString(),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}