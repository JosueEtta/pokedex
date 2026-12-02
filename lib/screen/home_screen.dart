import "package:flutter/material.dart";

import "../models/pokedex_model.dart";
import "../services/pokemon_service.dart";
import "../theme.dart";




class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PokemonService _pokemonService = PokemonService();

  List<Pokemon> pokemonList = [];

  String? nextUrl = PokemonService.initialUrl;

  bool isInitialLoading = true;
  bool isLoadingMore = false;
  bool hasError = false;
  String? paginationError;

  final ScrollController _scrollController = ScrollController();

  // Load the first page
  Future<void> loadInitialPokemon() async {
    setState(() {
      isInitialLoading = true;
      isLoadingMore = false;
      hasError = false;
      paginationError = null;
      pokemonList = [];
      nextUrl = PokemonService.initialUrl;
    });

    try {
      final result =
      await _pokemonService.fetchPokemon(nextUrl!);

      if (!mounted) return;

      setState(() {
        pokemonList = result.results;
        nextUrl = result.next;
        isInitialLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        hasError = true;
        isInitialLoading = false;
      });
    }
  }

  // Load more Pokémon when the user reaches the bottom
  Future<void> loadMorePokemon() async {
    if (isLoadingMore || nextUrl == null || isInitialLoading) {
      return;
    }

    setState(() {
      isLoadingMore = true;
      paginationError = null;
    });

    try {
      final result =
      await _pokemonService.fetchPokemon(nextUrl!);

      if (!mounted) return;

      setState(() {
        pokemonList.addAll(result.results);
        nextUrl = result.next;
        isLoadingMore = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        paginationError = e.toString();
        isLoadingMore = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();

    loadInitialPokemon();

    _scrollController.addListener(() {
      if (!_scrollController.hasClients) return;

      if (_scrollController.position.extentAfter < 300) {
        loadMorePokemon();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          toolbarHeight: 50,
          titleSpacing: 16,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          scrolledUnderElevation: 0,
          title: const Text("Pokedex"),
          titleTextStyle: const TextStyle(
            fontSize: 40,
            letterSpacing: 3.6,
            fontWeight: FontWeight.bold,
            fontFamily: "Pokemon",
            color: Colors.red,
          ),
        ),
        body: Column(
          children: [
            Align(
              child: Container(
                margin: const EdgeInsets.only(top: 16),
                width: MediaQuery.of(context).size.width * 0.9,
                height: MediaQuery.of(context).size.height * 0.1,
                child: TextField(
                  cursorColor: Colors.red,
                  decoration: const InputDecoration(
                    hintText: "Search pokemon",
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10),
                      ),
                      borderSide: BorderSide(
                        color: Colors.grey,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(10),
                      ),
                      borderSide: BorderSide(
                        color: Colors.red,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Expanded(
              child: RefreshIndicator(
                color: Colors.red,
                onRefresh: loadInitialPokemon,
                child: isInitialLoading
                    ? const Center(
                  child: CircularProgressIndicator(
                    color: Colors.red,
                  ),
                )
                    : hasError
                    ? ListView(
                  physics:
                  const AlwaysScrollableScrollPhysics(),
                  children: [
                    const SizedBox(height: 150),
                    const Center(
                      child: Text(
                        "Failed to load Pokémon",
                      ),
                    ),
                    Center(
                      child: TextButton(
                        onPressed: loadInitialPokemon,
                        child: const Text("Try again"),
                      ),
                    ),
                  ],
                )
                    : Column(
                  children: [
                    Expanded(
                      child: GridView.builder(
                        controller: _scrollController,
                        physics:
                        const AlwaysScrollableScrollPhysics(),
                        gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                        ),
                        padding: const EdgeInsets.all(10),
                        itemCount: pokemonList.length,
                        itemBuilder: (context, index) {
                          final pokemon =
                          pokemonList[index];

                          final theme =
                          PokemonTheme.getTheme(
                            pokemon.type,
                          );

                          return Card(
                            color: theme.bgColor,
                            child: Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,
                              children: [
                                Image.network(
                                  pokemon.image,
                                  width: 100,
                                  height: 100,
                                  fit: BoxFit.contain,
                                ),
                                Text(
                                  pokemon.name,
                                  style: TextStyle(
                                    color: theme.textColor,
                                    fontSize: 18,
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),

                    if (isLoadingMore)
                      const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(
                          child: CircularProgressIndicator(
                            color: Colors.red,
                          ),
                        ),
                      ),

                    if (paginationError != null &&
                        !isLoadingMore)
                      TextButton(
                        onPressed: loadMorePokemon,
                        child: const Text("Try again"),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        elevation: 0,
        selectedIndex: 0,
        onDestinationSelected: (index) {},
          destinations: [
             Icon(
                 Icons.home_outlined,
                 color: Colors.grey,
             ),
            Icon(
              Icons.info_outline_rounded,
              color: Colors.grey,
            ),
          ]
      ),
      );
  }
}