import 'package:stream_cubit/home_cubit.dart';
import 'package:stream_cubit/repo.dart';
import 'package:stream_cubit/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocBuilder(
        bloc: HomeCubit(Repo())..listOfStreamYield(),
        builder: (context, state) {
          switch (state) {
            case InitialState _:
              return Center(child: CircularProgressIndicator());

            case ListOfStreamYield _:
              return ListView.builder(
                itemCount: state.streams.length,
                itemBuilder: (context, index) => Card(
                  child: ListTile(title: Text('Item ${state.streams[index]}')),
                ),
              );

            case StreamYield _:
              return Text(state.sum.toString());
            default:
              return SizedBox.shrink();
          }
        },
      ),
    );
  }
}
