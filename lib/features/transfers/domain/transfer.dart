class Transfer {
  final int transferId;
  final double amount;
  final int recipientAccountNumber;
  Transfer({
    required this.transferId,
    required this.amount,
    required this.recipientAccountNumber,
  }) {
    print('transfer object created');

  }
}