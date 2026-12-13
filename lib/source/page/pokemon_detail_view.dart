import 'package:flutter/material.dart';
import '../data/pokemon_model.dart';

class PokemonDetailView extends StatefulWidget {
  final PokemonModel? pokemon;

  const PokemonDetailView({
    super.key,
    this.pokemon,
  });

  @override
  State<PokemonDetailView> createState() => _PokemonDetailViewState();
}

class _PokemonDetailViewState extends State<PokemonDetailView> {
  String myTitle = '';
  String myImage = '';

  @override
  void initState() {
    super.initState();
    if (widget.pokemon != null) {
      myTitle = widget.pokemon!.name;
      myImage = widget.pokemon!.image;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(myTitle),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (myImage.isNotEmpty)
                Image.asset(
                  myImage,
                  width: 220,
                  height: 220,
                  fit: BoxFit.contain,
                ),
              const SizedBox(height: 24),
              Text(
                myTitle,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}