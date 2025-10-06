import 'package:flutter/material.dart';
import 'package:flutter_flowers_with_server/sockets/web_socket_service.dart';
import 'package:flutter_flowers_with_server/utils/colors.dart';
import 'package:flutter_flowers_with_server/widgets/header.dart';
import 'package:provider/provider.dart';
import '../../provider/provider.dart';
import '../list_view.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<WebSocketService>(context, listen: false).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Manager'),
        actions: [
          // Connection status indicator
          Consumer<WebSocketService>(
            builder: (context, webSocketService, child) {
              return IconButton(
                icon: Icon(
                  webSocketService.isConnected
                      ? Icons.signal_cellular_4_bar
                      : Icons.signal_cellular_off,
                  color: webSocketService.isConnected ? Colors.green : Colors.red,
                ),
                tooltip: webSocketService.isConnected
                    ? 'Connected'
                    : 'Disconnected',
                onPressed: () {},
              );
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Header(
            title: "Plant List",
            description: "Manage your plants efficiently.",
          ),
          Expanded(
            child: Consumer<WebSocketService>(
              builder: (context, plantProvider, child) {
                return plantProvider.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : PlantListView(
                        plants: plantProvider.plants,
                        isLoading: false,
                        onDeletePlant: (id) => plantProvider.deleteFlower(id),
                        onEditPlant: (id) {
                          Navigator.pushNamed(
                            context,
                            '/add-plant',
                            arguments: id,
                          );
                        },
                      );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/add-plant');
        },
        backgroundColor: hotPink,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
