import 'package:shop_app/core/money/money.dart';
import 'package:shop_app/core/money/quantity.dart';
import 'package:shop_app/features/billing/domain/bill.dart';
import 'package:shop_app/features/billing/domain/tax_rate.dart';

/// How much of one bill line is coming back.
typedef ReturnLine = ({int billLineId, Quantity quantity});

class CreditNoteLine {
  const CreditNoteLine({
    required this.billLineId,
    required this.name,
    required this.unit,
    required this.quantity,
    required this.taxRate,
    required this.taxable,
    required this.tax,
    required this.total,
    this.hsn,
    this.cost,
  });

  final int billLineId;
  final String name;
  final String unit;
  final String? hsn;
  final Quantity quantity;
  final TaxRate taxRate;
  final Money taxable;
  final Money tax;
  final Money total;

  /// Cost of the returned goods (before GST), when the bill line had one.
  final Money? cost;
}

/// Goods returned against a bill. Reduces sales and output GST.
class CreditNote {
  const CreditNote({
    required this.id,
    required this.noteNo,
    required this.billId,
    required this.invoiceNo,
    required this.issuedAt,
    required this.lines,
    required this.taxable,
    required this.tax,
    required this.total,
    required this.refundMode,
    this.reason,
    this.exchangeBillId,
  });

  final int id;

  /// `CN/26-27/0001`
  final String noteNo;
  final int billId;
  final String invoiceNo;
  final DateTime issuedAt;
  final List<CreditNoteLine> lines;
  final Money taxable;
  final Money tax;
  final Money total;

  /// `credit` when taken off the customer's dues; otherwise how cash went
  /// back.
  final PaymentMode refundMode;
  final String? reason;

  /// An exchange: the new bill this return paid towards.
  final int? exchangeBillId;

  bool get isExchange => exchangeBillId != null;
}

class ReturnTooLargeException implements Exception {
  const ReturnTooLargeException(this.itemName);

  final String itemName;

  @override
  String toString() => 'More "$itemName" than is left to return';
}

abstract interface class ReturnsRepository {
  /// Issues a credit note: puts tracked stock back, and either reduces the
  /// customer's dues (credit bills) or records a refund by [refundMode].
  /// Throws [ReturnTooLargeException] if a line returns more than is left.
  Future<CreditNote> returnItems(
    int billId,
    List<ReturnLine> lines, {
    PaymentMode refundMode = PaymentMode.cash,
    String? reason,
  });

  /// An exchange in one go: makes the new bill [draft] and returns [lines]
  /// of bill [fromBillId] against it. The return's credit goes back the
  /// way the new bill is paid, so the customer pays (or gets back) only
  /// the difference; it comes off the dues instead when the old bill was
  /// on credit, or the new one is.
  Future<(Bill, CreditNote)> exchange(
    int fromBillId,
    List<ReturnLine> lines,
    BillDraft draft, {
    String? reason,
  });

  Future<List<CreditNote>> forBill(int billId);

  /// Oldest first; `from <= issuedAt < to`.
  Future<List<CreditNote>> between(DateTime from, DateTime to);
}
