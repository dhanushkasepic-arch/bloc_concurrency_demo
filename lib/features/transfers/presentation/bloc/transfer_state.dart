enum TransferStatus { initial, loading, success }

class TransferState {
  final TransferStatus status;

  TransferState({this.status = TransferStatus.initial});
}

// " TransferStatus status=TransferStatus.initial; " this is not done

//BLoC follows an immutable-state approach so make it final
//--- The current state isn't be modified directly.
//--- When something changes, BLoC emits a new state.
//--- The UI receives that new state.
