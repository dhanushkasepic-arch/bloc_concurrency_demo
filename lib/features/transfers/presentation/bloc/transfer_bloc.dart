import 'package:flutter_bloc/flutter_bloc.dart';
import 'transfer_event.dart';
import 'transfer_state.dart';
import 'dart:async';
import 'package:bloc_concurrency/bloc_concurrency.dart';

class TransferBloc extends Bloc<TransferEvent, TransferState> {
  // Creates the BLoC and provides its initial state.
  TransferBloc() : super(TransferState()) {
    // Registers a handler for TransferSubmitted events.
    on<TransferSubmitted>((event, emit) async {
      emit(TransferState(status: TransferStatus.loading));
      print('transfer loading');
      await Future.delayed(const Duration(seconds: 3));
      emit(TransferState(status: TransferStatus.success));
      print(
        'Transfer sent to ${event.transfer.recipientAccountNumber} '
            'for amount ${event.transfer.amount}',
      );

    },
      // concurrent is the default
      //transformer: sequential(),
      transformer: droppable(),
      //transformer: restartable(),---caused crash due to timer not being stopped
    );
  }
}
