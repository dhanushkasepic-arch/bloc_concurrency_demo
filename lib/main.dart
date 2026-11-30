import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/transfers/presentation/bloc/transfer_bloc.dart';
import 'features/transfers/presentation/bloc/transfer_event.dart';
import 'features/transfers/presentation/bloc/transfer_state.dart';
import 'features/transfers/presentation/pages/transfer_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';



void main() {
  runApp(
    BlocProvider(
      create: (context) => TransferBloc(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: TransferPage(),
      ),
    ),
  );
}