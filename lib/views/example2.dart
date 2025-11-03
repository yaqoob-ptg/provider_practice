import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practice/providers/example2Provider.dart';

class Example2View extends StatefulWidget {
  const Example2View({super.key});

  @override
  State<Example2View> createState() => _Example2ViewState();
}

class _Example2ViewState extends State<Example2View> {
  @override
  Widget build(BuildContext context) {
    print("rebuild ex 2");
    return Scaffold(
      appBar: AppBar(
        title: Text("FavItems"),
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => MyFavView()),
              );
            },
            child: Icon(Icons.favorite),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: 20,
              itemBuilder: (context, index) {
                return Consumer<Example2provider>(
                  builder: (context, value, child) {
                    return ListTile(
                      title: Text("Item $index"),
                      trailing: InkWell(
                        onTap: () {
                          if (value.favList.contains(index)) {
                            value.removeItem(index);
                          } else {
                            value.addItem(index);
                          }
                        },
                        child: Icon(
                          color: Colors.red,
                          value.favList.contains(index)
                              ? Icons.favorite
                              : Icons.favorite_border_outlined,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class MyFavView extends StatefulWidget {
  const MyFavView({super.key});

  @override
  State<MyFavView> createState() => _MyFavViewState();
}

class _MyFavViewState extends State<MyFavView> {
  @override
  Widget build(BuildContext context) {
    final example2Provider = Provider.of<Example2provider>(
      context,
      // listen: false,
    );
    print("rebuild ex 2");
    return Scaffold(
      appBar: AppBar(title: Text("FavItems")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: example2Provider.favList.length,
              itemBuilder: (context, index) {
                final item =
                    example2Provider.favList[index]; // ✅ actual item number
                return Consumer<Example2provider>(
                  builder: (context, value, child) {
                    return ListTile(
                      title: Text("Item $index"),
                      trailing: InkWell(
                        onTap: () {
                          if (value.favList.contains(item)) {
                            value.removeItem(item);
                          } else {
                            value.addItem(item);
                          }
                        },
                        child: Icon(
                          color: Colors.red,
                          value.favList.contains(item)
                              ? Icons.favorite
                              : Icons.favorite_border_outlined,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
