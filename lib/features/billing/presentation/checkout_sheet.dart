import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shop_app/core/keyboard/keyboard_hint.dart';
import 'package:shop_app/core/money/money.dart';
import 'package:shop_app/core/money/percent.dart';
import 'package:shop_app/core/money/rounding.dart';
import 'package:shop_app/core/widgets/form_fields.dart';
import 'package:shop_app/features/billing/domain/bill.dart';
import 'package:shop_app/features/billing/domain/bill_calculator.dart';
import 'package:shop_app/features/billing/presentation/billing_cubit.dart';
import 'package:shop_app/features/billing/presentation/payment_mode_label.dart';
import 'package:shop_app/features/customers/domain/party.dart';
import 'package:shop_app/features/customers/presentation/customer_picker.dart';
import 'package:shop_app/features/shop_profile/presentation/cubit/shop_profile_cubit.dart';
import 'package:shop_app/l10n/gen/app_localizations.dart';

/// Discount, payment mode and customer, then save. Pops with the saved
/// [Bill], or `null` if closed.
Future<Bill?> showCheckoutSheet(BuildContext context) =>
    showModalBottomSheet<Bill>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      useSafeArea: true,
      builder: (_) => BlocProvider.value(
        value: context.read<BillingCubit>(),
        child: const _CheckoutSheet(),
      ),
    );

class _CheckoutSheet extends StatefulWidget {
  const _CheckoutSheet();

  @override
  State<_CheckoutSheet> createState() => _CheckoutSheetState();
}

class _CheckoutSheetState extends State<_CheckoutSheet> {
  final _formKey = GlobalKey<FormState>();
  final _discount = TextEditingController();
  final _cashReceived = TextEditingController();
  final _paidNow = TextEditingController();

  /// What was typed in the customer box: a name or a mobile number.
  final _customerSearch = TextEditingController();

  /// The other detail of a new customer (mobile if a name was typed,
  /// name if a number was typed).
  final _newCustomerOther = TextEditingController();
  List<Party> _matches = const [];
  bool _discountPercent = false;
  PaymentMode _mode = PaymentMode.cash;
  Party? _customer;
  bool _customerMissing = false;
  bool _saving = false;

  /// Set when this bill is the new half of an exchange.
  ExchangeStart? get _exchange => context.read<BillingCubit>().exchange;

  /// The exchange credit paid towards this bill at the counter. Zero when
  /// it goes on the dues instead (old bill on credit, or this one is).
  Money get _counterCredit {
    final ex = _exchange;
    return ex == null || ex.offDues || _mode == PaymentMode.credit
        ? Money.zero
        : ex.credit;
  }

  /// Credit for the goods coming back that goes on this bill's customer's
  /// account (this bill is on credit and the old one wasn't).
  Money get _duesCredit {
    final ex = _exchange;
    return ex != null && !ex.offDues && _mode == PaymentMode.credit
        ? ex.credit
        : Money.zero;
  }

  @override
  void initState() {
    super.initState();
    // An exchange: same customer as the old bill.
    final from = _exchange?.from;
    if (from?.partyId case final id?) {
      unawaited(
        context.read<PartyRepository>().byId(id).then((p) {
          if (p != null && mounted && _customer == null) _choose(p);
        }),
      );
    } else if (from?.customerPhone case final phone?) {
      _customerSearch.text = phone;
      _newCustomerOther.text = from?.customerName ?? '';
    } else if (from?.customerName case final name?) {
      _customerSearch.text = name;
    }
  }

  @override
  void dispose() {
    for (final c in [
      _discount,
      _cashReceived,
      _paidNow,
      _customerSearch,
      _newCustomerOther,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  /// Phone and current due under the chosen customer, or nothing (an empty
  /// second line would push the name up).
  Widget? _customerDetails(AppLocalizations l10n) {
    final c = _customer;
    if (c == null) return null;
    final details = [
      if (c.phone != null) '+91 ${c.phone}',
      if (c.hasDue) l10n.customerCurrentDue(c.balance.format()),
    ];
    return details.isEmpty ? null : Text(details.join(' · '));
  }

  /// The chosen customer is in another state: IGST.
  bool get _interState {
    final shop = context.read<ShopProfileCubit>().state;
    final customerState = _customer?.stateCode;
    return customerState != null &&
        shop is ShopProfileReady &&
        customerState != shop.profile.stateCode;
  }

  Future<void> _pickCustomer() async {
    final party = await showCustomerPicker(context);
    if (party != null && mounted) {
      _choose(party);
    }
  }

  /// Items total after line discounts: what a bill discount applies to.
  Money get _itemsTotal =>
      context.read<BillingCubit>().preview(Money.zero).itemsTotal;

  Money get _billDiscount {
    if (!_discountPercent) return Money.tryParse(_discount.text) ?? Money.zero;
    final bp = parsePercentBp(_discount.text) ?? 0;
    return Money.paise(divRound(_itemsTotal.paise * bp, 10000));
  }

  void _choose(Party party) => setState(() {
    _customer = party;
    _customerMissing = false;
    _customerSearch.clear();
    _newCustomerOther.clear();
    _matches = const [];
  });

  /// A number was typed in the customer box (not a name).
  bool get _typedNumber =>
      RegExp(r'^[+\d\s-]+$').hasMatch(_customerSearch.text.trim());

  /// 10 digits from [raw], or `null` when nothing was typed.
  static String? _mobile(String raw) {
    final digits = raw.replaceAll(RegExp(r'\D'), '');
    if (digits.isEmpty) return null;
    return digits.length > 10 ? digits.substring(digits.length - 10) : digits;
  }

  /// The new customer's mobile and name, from the two boxes.
  ({String? name, String? phone}) get _newCustomer {
    final typed = _customerSearch.text.trim();
    final other = _newCustomerOther.text.trim();
    return _typedNumber
        ? (name: other.isEmpty ? null : other, phone: _mobile(typed))
        : (name: typed.isEmpty ? null : typed, phone: _mobile(other));
  }

  Future<void> _search(String text) async {
    final q = text.trim();
    if (q.isEmpty) {
      setState(() => _matches = const []);
      return;
    }
    final found = await context
        .read<PartyRepository>()
        .watchAll(filter: PartyFilter(query: q))
        .first;
    if (mounted && _customerSearch.text.trim() == q) {
      setState(() => _matches = found.take(4).toList());
    }
  }

  /// The customer for the bill: the one chosen, or a new one made from
  /// what was typed (one already saved with that mobile is used instead).
  Future<Party?> _customerForBill() async {
    if (_customer != null) return _customer;
    final n = _newCustomer;
    if (n.name == null && n.phone == null) return null;
    final parties = context.read<PartyRepository>();
    try {
      return await parties.save(
        Party(name: n.name ?? n.phone!, phone: n.phone),
      );
    } on DuplicatePhoneException {
      final same = await parties
          .watchAll(filter: PartyFilter(query: n.phone!))
          .first;
      return same.where((p) => p.phone == n.phone).firstOrNull;
    }
  }

  Future<void> _save() async {
    final valid = _formKey.currentState?.validate() ?? false;
    final typed = _newCustomer;
    final needsCustomer =
        _mode == PaymentMode.credit &&
        _customer == null &&
        typed.name == null &&
        typed.phone == null;
    setState(() => _customerMissing = needsCustomer);
    if (!valid || needsCustomer) return;
    setState(() => _saving = true);
    final l10n = AppLocalizations.of(context);
    try {
      final billing = context.read<BillingCubit>();
      final customer = await _customerForBill();
      final bill = await billing.save(
        paymentMode: _mode,
        billDiscount: _billDiscount,
        customer: customer,
        paidNow: _mode == PaymentMode.credit
            ? (Money.tryParse(_paidNow.text) ?? Money.zero)
            : Money.zero,
      );
      if (mounted) Navigator.pop(context, bill);
    } on Object {
      if (!mounted) return;
      setState(() => _saving = false);
      showSnack(context, l10n.checkoutSaveFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final totals = context.read<BillingCubit>().preview(_billDiscount);
    final ex = _exchange;
    final toPay = totals.grandTotal - _counterCredit;
    final cash = Money.tryParse(_cashReceived.text);
    final change = cash == null ? null : cash - toPay;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Form(
        key: _formKey,
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            Text(l10n.checkoutTitle, style: text.titleLarge),
            const SizedBox(height: 12),
            TotalsTable(totals: totals, interState: _interState),
            if (ex != null) ...[
              const SizedBox(height: 8),
              if (ex.offDues)
                Text(
                  l10n.exchangeOffDues(
                    ex.credit.format(),
                    ex.from.customerName ?? '',
                  ),
                  key: const Key('exchangeOffDues'),
                  style: text.bodyMedium,
                )
              else ...[
                _AmountRow(
                  label: l10n.exchangeCredit(ex.from.invoiceNo),
                  amount: -ex.credit,
                ),
                if (_mode != PaymentMode.credit)
                  _AmountRow(
                    key: const Key('exchangeToPay'),
                    label: toPay.isNegative
                        ? l10n.exchangeGiveBack
                        : l10n.exchangeToPay,
                    amount: toPay.isNegative ? -toPay : toPay,
                    strong: true,
                  ),
              ],
            ],
            const Divider(height: 24),
            DiscountField(
              key: const Key('billDiscountField'),
              controller: _discount,
              percent: _discountPercent,
              onPercentChanged: (v) => setState(() {
                _discountPercent = v;
                _discount.clear();
              }),
              label: l10n.checkoutBillDiscount,
              max: _itemsTotal,
              helperText: _discountPercent && _billDiscount.isPositive
                  ? l10n.checkoutDiscountIs(_billDiscount.format())
                  : l10n.optional,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            Text(l10n.checkoutPayment, style: text.titleSmall),
            const SizedBox(height: 8),
            SegmentedButton<PaymentMode>(
              showSelectedIcon: false,
              segments: [
                for (final m in PaymentMode.values)
                  ButtonSegment(
                    value: m,
                    label: Text(m.label(l10n)),
                    icon: Icon(m.icon),
                  ),
              ],
              selected: {_mode},
              onSelectionChanged: (s) => setState(() => _mode = s.first),
            ),
            if (_mode == PaymentMode.cash) ...[
              const SizedBox(height: 16),
              MoneyField(
                controller: _cashReceived,
                label: l10n.checkoutCashReceived,
                helperText: change != null && !change.isNegative
                    ? l10n.checkoutChange(change.format())
                    : l10n.optional,
                onChanged: (_) => setState(() {}),
              ),
            ],
            if (_mode == PaymentMode.credit) ...[
              const SizedBox(height: 16),
              MoneyField(
                key: const Key('paidNowField'),
                controller: _paidNow,
                label: l10n.checkoutPaidNow,
                helperText: () {
                  final paid = Money.tryParse(_paidNow.text) ?? Money.zero;
                  final due = totals.grandTotal - paid;
                  if (_duesCredit.isPositive) {
                    return l10n.exchangeDueAfter((due - _duesCredit).format());
                  }
                  return due.isPositive
                      ? l10n.checkoutDueAfter(due.format())
                      : l10n.checkoutPaidNowHelp;
                }(),
                onChanged: (_) => setState(() {}),
                extraValidator: (m) =>
                    m > totals.grandTotal ? l10n.errAmountInvalid : null,
              ),
            ],
            const SizedBox(height: 16),
            const KeyboardHint(),
            Text(
              _mode == PaymentMode.credit
                  ? l10n.customerPickerTitle
                  : l10n.checkoutCustomer,
              style: text.titleSmall,
            ),
            const SizedBox(height: 8),
            if (_customer case final c?)
              ListTile(
                key: const Key('chosenCustomerTile'),
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.person),
                title: Text(c.name),
                subtitle: _customerDetails(l10n),
                trailing: IconButton(
                  key: const Key('clearCustomerButton'),
                  tooltip: l10n.cancel,
                  icon: const Icon(Icons.close),
                  onPressed: () => setState(() => _customer = null),
                ),
              )
            else ...[
              TextFormField(
                key: const Key('customerSearchField'),
                controller: _customerSearch,
                textCapitalization: TextCapitalization.words,
                decoration: InputDecoration(
                  labelText: l10n.checkoutCustomerSearch,
                  prefixIcon: const Icon(Icons.person_search_outlined),
                  suffixIcon: IconButton(
                    key: const Key('pickCustomerTile'),
                    tooltip: l10n.checkoutPickCustomer,
                    icon: const Icon(Icons.contacts_outlined),
                    onPressed: _pickCustomer,
                  ),
                  errorText: _customerMissing
                      ? l10n.checkoutCustomerNeeded
                      : null,
                ),
                onChanged: (v) {
                  setState(() => _customerMissing = false);
                  unawaited(_search(v));
                },
                validator: (_) {
                  final phone = _newCustomer.phone;
                  return _typedNumber &&
                          phone != null &&
                          !RegExp(r'^[6-9]\d{9}$').hasMatch(phone)
                      ? l10n.errPhoneInvalid
                      : null;
                },
              ),
              for (final m in _matches)
                ListTile(
                  key: Key('customerMatch-${m.id}'),
                  dense: true,
                  contentPadding: const EdgeInsets.only(left: 12),
                  leading: const Icon(Icons.person_outline),
                  title: Text(m.name),
                  subtitle: m.phone == null ? null : Text('+91 ${m.phone}'),
                  onTap: () => _choose(m),
                ),
              if (_customerSearch.text.trim().isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 8),
                  child: Text(
                    _matches.isEmpty
                        ? l10n.checkoutNewCustomer
                        : l10n.checkoutOrNewCustomer,
                    style: text.bodySmall,
                  ),
                ),
                TextFormField(
                  key: const Key('newCustomerOtherField'),
                  controller: _newCustomerOther,
                  keyboardType: _typedNumber
                      ? TextInputType.name
                      : TextInputType.phone,
                  textCapitalization: _typedNumber
                      ? TextCapitalization.words
                      : TextCapitalization.none,
                  decoration: InputDecoration(
                    labelText: _typedNumber
                        ? l10n.checkoutNewCustomerName
                        : l10n.fieldCustomerPhone,
                    prefixText: _typedNumber ? null : '+91 ',
                    helperText: _typedNumber
                        ? null
                        : l10n.checkoutPhoneForWhatsApp,
                  ),
                  validator: (_) {
                    if (_typedNumber) return null;
                    final phone = _newCustomer.phone;
                    return phone == null ||
                            RegExp(r'^[6-9]\d{9}$').hasMatch(phone)
                        ? null
                        : l10n.errPhoneInvalid;
                  },
                ),
              ],
            ],
            const SizedBox(height: 16),
            FilledButton(
              key: const Key('saveBillButton'),
              onPressed: _saving ? null : _save,
              child: Text(
                _saving
                    ? l10n.saving
                    : ex == null || _mode == PaymentMode.credit
                    ? '${l10n.checkoutSave} · ${totals.grandTotal.format()}'
                    : toPay.isNegative
                    ? l10n.exchangeSaveGiveBack((-toPay).format())
                    : l10n.exchangeSaveToPay(toPay.format()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.label,
    required this.amount,
    this.strong = false,
    super.key,
  });

  final String label;
  final Money amount;
  final bool strong;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final style = strong ? text.titleLarge : text.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(amount.format(), style: style),
        ],
      ),
    );
  }
}

/// Items total → discounts → GST → round-off → total. Used at checkout and
/// on the saved bill.
class TotalsTable extends StatelessWidget {
  const TotalsTable({required this.totals, this.interState = false, super.key});

  final BillTotals totals;
  final bool interState;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    Widget row(String label, Money amount, {bool strong = false, Key? key}) {
      final style = strong ? text.titleLarge : text.bodyMedium;
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(
          children: [
            Expanded(child: Text(label, style: style)),
            Text(amount.format(), key: key, style: style),
          ],
        ),
      );
    }

    return Column(
      children: [
        row(l10n.checkoutItemsTotal, totals.itemsTotal),
        if (!totals.billDiscount.isZero)
          row(l10n.checkoutBillDiscount, -totals.billDiscount),
        if (!totals.tax.isZero) ...[
          row(l10n.checkoutTaxable, totals.taxable),
          if (interState)
            row(l10n.checkoutIgst, totals.tax)
          else ...[
            row(l10n.checkoutCgst, totals.cgst),
            row(l10n.checkoutSgst, totals.sgst),
          ],
        ],
        if (!totals.roundOff.isZero)
          row(l10n.checkoutRoundOff, totals.roundOff),
        const SizedBox(height: 4),
        row(
          l10n.checkoutGrandTotal,
          totals.grandTotal,
          strong: true,
          key: const Key('grandTotal'),
        ),
      ],
    );
  }
}
