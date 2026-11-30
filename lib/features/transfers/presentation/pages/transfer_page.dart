import 'package:bloc_concurrency_demo/features/transfers/presentation/bloc/transfer_bloc.dart';
import 'package:bloc_concurrency_demo/features/transfers/presentation/bloc/transfer_event.dart';
import 'package:bloc_concurrency_demo/features/transfers/presentation/bloc/transfer_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/transfer.dart';

class TransferPage extends StatelessWidget {
  const TransferPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              BlocBuilder<TransferBloc, TransferState>(
                builder: (context, state) {
                  switch (state.status) {
                    case TransferStatus.initial:
                      return const Text('Press to transfer');
                    case TransferStatus.loading:
                      return const CircularProgressIndicator();

                    case TransferStatus.success:
                      return const Text('Transfer Completed Successfully');
                      //   note since the transfer state does not contain
                      //   a transfer object it can't show transfer details
                  }

                }
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  context.read<TransferBloc>().add(
                    TransferSubmitted(
                      transfer: Transfer(
                        transferId: 1,
                        amount: 5000,
                        recipientAccountNumber: 1001,

                      ),


                    ),

                  );

                },
                child: const Text('Transfer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


