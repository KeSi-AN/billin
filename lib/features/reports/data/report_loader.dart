import 'package:shop_app/features/billing/domain/bill.dart';
import 'package:shop_app/features/billing/domain/credit_note.dart';
import 'package:shop_app/features/customers/domain/party.dart';
import 'package:shop_app/features/expenses/domain/expense.dart';
import 'package:shop_app/features/items/domain/item.dart';
import 'package:shop_app/features/purchases/domain/purchase.dart';
import 'package:shop_app/features/reports/domain/gst_report.dart';
import 'package:shop_app/features/shop_profile/domain/shop_profile_repository.dart';

/// Gathers everything recorded in a period for [GstReport].
class ReportLoader {
  const ReportLoader({
    required this.shopProfiles,
    required this.bills,
    required this.returns,
    required this.purchases,
    required this.expenses,
    this.items,
    this.parties,
  });

  final ShopProfileRepository shopProfiles;
  final BillRepository bills;
  final ReturnsRepository returns;
  final PurchaseRepository purchases;
  final ExpenseRepository expenses;

  /// Optional: the GST export doesn't need them; business reports do.
  final ItemRepository? items;
  final PartyRepository? parties;

  Future<ReportInput> load(DateTime from, DateTime to) async {
    final shop = (await shopProfiles.load())!;
    final periodBills = await bills.billsBetween(from, to);
    final allNotes = await returns.between(from, to);
    final byId = {for (final b in periodBills) b.id: b};
    // A return this month may be against a bill from an earlier month.
    for (final n in allNotes) {
      if (!byId.containsKey(n.billId)) {
        final bill = await bills.byId(n.billId);
        if (bill != null) byId[n.billId] = bill;
      }
    }
    // A bill cancelled after a part return counts for nothing: its sale is
    // left out, so its returns must be too (or they'd come off twice).
    final notes = [
      for (final n in allNotes)
        if (byId[n.billId] case final b? when !b.isCancelled) n,
    ];
    return ReportInput(
      shop: shop,
      from: from,
      to: to,
      bills: periodBills,
      creditNotes: notes,
      creditNoteBills: {for (final n in notes) n.billId: byId[n.billId]!},
      purchases: (await purchases.watchBetween(from, to).first).reversed
          .toList(),
      expenses: await expenses.watchBetween(from, to).first,
      items: await items?.watchAll().first ?? const [],
      parties: parties == null
          ? const []
          : [
              for (final t in PartyType.values)
                ...await parties!.watchAll(filter: PartyFilter(type: t)).first,
            ],
      entries: await parties?.allEntriesBetween(from, to) ?? const [],
    );
  }
}
