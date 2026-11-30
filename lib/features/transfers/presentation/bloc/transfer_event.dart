import '../../domain/transfer.dart';

class TransferEvent {}
class TransferSubmitted extends TransferEvent {
  final Transfer transfer;
  TransferSubmitted({required this.transfer});
}