import 'package:drift/drift.dart';

// Conventions: money columns end in `Paise`, quantities in `Milli`, GST rates
// in `Bp` (basis points). All are integers; see Money, Quantity, TaxRate.

/// The shop's own details. Always exactly one row (id = 1).
@DataClassName('ShopProfileRow')
class ShopProfiles extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get phone => text().nullable()();
  TextColumn get addressLine => text().nullable()();
  TextColumn get city => text().nullable()();
  TextColumn get pincode => text().nullable()();

  /// GST state code (`27` = Maharashtra). Drives CGST/SGST vs IGST later.
  TextColumn get stateCode => text().withLength(min: 2, max: 2)();
  TextColumn get gstin => text().nullable()();

  /// Absolute path to the logo copied into the app's private storage.
  TextColumn get logoPath => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (id = 1)'];
}

/// Things the shop sells.
@DataClassName('ItemRow')
@TableIndex(name: 'items_name', columns: {#name})
@TableIndex(name: 'items_uid', columns: {#uid}, unique: true)
class Items extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  TextColumn get name => text().withLength(min: 1, max: 120)();

  /// Unique when set. Cleared when an item is deleted so it can be reused.
  TextColumn get barcode => text().nullable().unique()();
  TextColumn get unit => text().withDefault(const Constant('pcs'))();
  IntColumn get salePricePaise => integer()();
  IntColumn get mrpPaise => integer().nullable()();
  IntColumn get taxRateBp => integer().withDefault(const Constant(0))();
  BoolColumn get priceIncludesTax =>
      boolean().withDefault(const Constant(true))();
  TextColumn get hsn => text().nullable()();

  /// Deleted items are hidden, not removed: old bills still point at them.
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  // --- Phase 2: inventory (schema v3) ---

  /// Off: unlimited stock, nothing is counted.
  BoolColumn get trackStock => boolean().withDefault(const Constant(false))();

  /// Cached sum of this item's stock movements, in base units. The ledger
  /// (StockMovements) is the truth; this is kept in step in the same
  /// transaction so lists don't have to add up history.
  IntColumn get stockMilli => integer().withDefault(const Constant(0))();
  IntColumn get lowStockMilli => integer().nullable()();
  IntColumn get categoryId =>
      integer().nullable().references(Categories, #id)();
  TextColumn get imagePath => text().nullable()();

  /// Stock is held in batches with expiry dates; sales take the batch that
  /// expires first (FEFO).
  BoolColumn get tracksBatches =>
      boolean().withDefault(const Constant(false))();

  /// A second selling unit, e.g. `box` = 12 × `pcs`.
  TextColumn get altUnit => text().nullable()();
  IntColumn get altUnitFactorMilli => integer().nullable()();
  IntColumn get altUnitPricePaise => integer().nullable()();

  // --- Phase 4 (schema v5) ---

  /// Latest cost per base unit, before GST (input tax is claimed back).
  /// Updated by purchases; used for profit.
  IntColumn get costPricePaise => integer().nullable()();

  /// Colours it comes in: a JSON list of {"name": "Plum", "hex": "#6b3f6e"}
  /// (hex optional). `null`: not given.
  TextColumn get colours => text().nullable()();
  TextColumn get fabric => text().nullable()();

  /// Washing and care, e.g. "Dry wash only".
  TextColumn get care => text().nullable()();
  TextColumn get description => text().nullable()();

  /// Print or pattern, free text ("Floral block print, half sleeves").
  TextColumn get pattern => text().nullable()();

  /// Sizes it comes in, as one line ("S – XXL", "Free size").
  TextColumn get sizeRange => text().nullable()();

  /// Photos in the cloud, cover first: a JSON list of
  /// {"url": public link, "path": storage path}.
  TextColumn get photos => text().nullable()();

  /// Photos taken on this phone still waiting to go up: a JSON list of
  /// local file paths (stays on the phone).
  TextColumn get pendingPhotos => text().nullable()();

  /// Listed on the shop's website.
  BoolColumn get showOnWebsite =>
      boolean().withDefault(const Constant(false))();
}

/// Item categories. A category with a parent is a subcategory (one level).
@DataClassName('CategoryRow')
@TableIndex(name: 'categories_uid', columns: {#uid}, unique: true)
class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  TextColumn get name => text().withLength(min: 1, max: 60)();
  IntColumn get parentId => integer().nullable().references(Categories, #id)();
}

/// Stock held in one batch (lot) of an item, with its expiry date.
@DataClassName('BatchRow')
@TableIndex(name: 'item_batches_uid', columns: {#uid}, unique: true)
class ItemBatches extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  IntColumn get itemId => integer().references(Items, #id)();
  TextColumn get batchNo => text()();
  DateTimeColumn get expiry => dateTime().nullable()();
  IntColumn get quantityMilli => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {itemId, batchNo},
  ];
}

/// A version of an item: a colour, a size, or both ("Pink · M"), with its
/// own stock, and optionally its own price and barcode. An item without
/// versions is "free size": its stock is the item's alone. (The table
/// keeps its first name, sizes, so the website's sync stays stable.)
@DataClassName('ItemSizeRow')
@TableIndex(name: 'item_sizes_uid', columns: {#uid}, unique: true)
@TableIndex(name: 'item_sizes_item', columns: {#itemId, #position})
class ItemSizes extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  IntColumn get itemId => integer().references(Items, #id)();

  /// The size ('' for a colour-only version).
  TextColumn get size => text()();

  /// The colour (`null` for a size-only version), and its swatch code.
  TextColumn get colour => text().nullable()();
  TextColumn get colourHex => text().nullable()();

  /// Order shown (S before M before L).
  IntColumn get position => integer().withDefault(const Constant(0))();

  /// Price for this size; `null`: the item's price.
  IntColumn get salePricePaise => integer().nullable()();
  TextColumn get barcode => text().nullable().unique()();

  /// Running total of this size's stock movements (cache, like items).
  IntColumn get stockMilli => integer().withDefault(const Constant(0))();

  /// Removed sizes stay (old bills point to them) but are hidden.
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
}

/// Append-only stock ledger. Every change to stock is one row here; stock
/// is never edited directly.
@DataClassName('MovementRow')
@TableIndex(name: 'movements_item', columns: {#itemId, #at})
@TableIndex(name: 'movements_uid', columns: {#uid}, unique: true)
class StockMovements extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  IntColumn get itemId => integer().references(Items, #id)();
  IntColumn get batchId => integer().nullable().references(ItemBatches, #id)();

  /// The size this movement was for (sized items only).
  IntColumn get sizeId => integer().nullable().references(ItemSizes, #id)();

  /// Signed, in base units: + stock in, − stock out.
  IntColumn get quantityMilli => integer()();

  /// `opening`, `stockIn`, `sale`, `cancel`, `adjust`.
  TextColumn get type => text()();
  TextColumn get note => text().nullable()();
  IntColumn get billId => integer().nullable().references(Bills, #id)();

  /// Item stock right after this movement.
  IntColumn get balanceAfterMilli => integer()();
  DateTimeColumn get at => dateTime()();
}

/// A saved sale. Amounts are stored as calculated at billing time and never
/// recomputed, so a reprint always matches what the customer got.
@DataClassName('BillRow')
@TableIndex(name: 'bills_billed_at', columns: {#billedAt})
@TableIndex(name: 'bills_uid', columns: {#uid}, unique: true)
class Bills extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// The phone's series letter in the number (INV-A/…; '' before
  /// the shop was in the cloud). Each phone numbers its own.
  TextColumn get series => text().withDefault(const Constant(''))();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  TextColumn get invoiceNo => text().unique()();
  IntColumn get fyStart => integer()();
  IntColumn get sequence => integer()();
  DateTimeColumn get billedAt => dateTime()();
  TextColumn get customerName => text().nullable()();
  TextColumn get customerPhone => text().nullable()();
  IntColumn get itemsTotalPaise => integer()();
  IntColumn get billDiscountPaise => integer()();
  IntColumn get taxablePaise => integer()();
  IntColumn get taxPaise => integer()();
  IntColumn get roundOffPaise => integer()();
  IntColumn get grandTotalPaise => integer()();

  /// `cash`, `upi`, `card` or `credit`.
  TextColumn get paymentMode => text()();

  /// `completed` or `cancelled`. Bills are never deleted.
  TextColumn get status => text().withDefault(const Constant('completed'))();
  DateTimeColumn get cancelledAt => dateTime().nullable()();
  TextColumn get cancelReason => text().nullable()();

  // --- Phase 3: customers and dues (schema v4) ---

  /// The customer, when one was chosen (always for credit sales).
  IntColumn get partyId => integer().nullable().references(Parties, #id)();

  /// Part of the total left to pay later (credit). 0 for paid bills.
  IntColumn get duePaise => integer().withDefault(const Constant(0))();

  // --- Phase 4: GST place of supply (schema v5) ---

  /// Customer's state differs from the shop's: IGST instead of CGST+SGST.
  BoolColumn get interState => boolean().withDefault(const Constant(false))();

  /// Place of supply (GST state code) when it isn't the shop's state.
  TextColumn get placeOfSupply => text().nullable()();

  /// Buyer's GSTIN: makes this a B2B invoice.
  TextColumn get buyerGstin => text().nullable()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {series, fyStart, sequence},
  ];
}

/// Customers (and, from Phase 4, suppliers).
@DataClassName('PartyRow')
@TableIndex(name: 'parties_name', columns: {#name})
@TableIndex(name: 'parties_uid', columns: {#uid}, unique: true)
class Parties extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();

  /// `customer` or `supplier`.
  TextColumn get type => text().withDefault(const Constant('customer'))();
  TextColumn get name => text().withLength(min: 1, max: 100)();
  TextColumn get phone => text().nullable()();
  TextColumn get addressLine => text().nullable()();
  TextColumn get gstin => text().nullable()();
  TextColumn get notes => text().nullable()();

  /// GST state code, for place of supply (IGST vs CGST+SGST). Phase 4.
  TextColumn get stateCode => text().nullable()();

  /// Cached sum of this party's ledger: what they owe the shop (positive)
  /// or the shop owes them (negative, an advance). Written only by the
  /// party ledger, in the same transaction as the entry.
  IntColumn get balancePaise => integer().withDefault(const Constant(0))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}

/// Append-only "khata": every change to what a party owes.
@DataClassName('PartyEntryRow')
@TableIndex(name: 'party_entries_party', columns: {#partyId, #at})
@TableIndex(name: 'party_entries_uid', columns: {#uid}, unique: true)
class PartyEntries extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  IntColumn get partyId => integer().references(Parties, #id)();

  /// `opening`, `sale`, `payment`, `cancel`, `adjust`.
  TextColumn get type => text()();

  /// Signed: + they owe more (credit sale), − they paid.
  IntColumn get amountPaise => integer()();
  IntColumn get billId => integer().nullable().references(Bills, #id)();

  /// For payments: `cash`, `upi`, `card`.
  TextColumn get paymentMode => text().nullable()();
  TextColumn get note => text().nullable()();
  IntColumn get balanceAfterPaise => integer()();
  DateTimeColumn get at => dateTime()();
}

@DataClassName('BillLineRow')
@TableIndex(name: 'bill_lines_uid', columns: {#uid}, unique: true)
class BillLines extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  IntColumn get billId =>
      integer().references(Bills, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();

  /// Null for quick (unsaved) items.
  IntColumn get itemId => integer().nullable().references(Items, #id)();

  // Snapshot of the item at billing time.
  TextColumn get name => text()();
  TextColumn get unit => text()();
  TextColumn get hsn => text().nullable()();
  IntColumn get quantityMilli => integer()();
  IntColumn get unitPricePaise => integer()();
  IntColumn get taxRateBp => integer()();
  BoolColumn get priceIncludesTax => boolean()();

  // Calculated amounts.
  IntColumn get discountPaise => integer()();
  IntColumn get billDiscountSharePaise => integer()();
  IntColumn get taxablePaise => integer()();
  IntColumn get taxPaise => integer()();
  IntColumn get totalPaise => integer()();

  /// Base units per sold unit: 1000 normally, 12000 when a "box" of 12 pcs
  /// was sold. Stock moved = quantity × factor.
  IntColumn get unitFactorMilli =>
      integer().withDefault(const Constant(1000))();

  // --- Phase 4 (schema v5) ---

  /// Cost of what this line sold (before GST), for profit. Null when the
  /// item had no cost price.
  IntColumn get costPaise => integer().nullable()();

  /// How much of [quantityMilli] has been returned on credit notes.
  IntColumn get returnedMilli => integer().withDefault(const Constant(0))();

  /// The size sold (sized items only), and its name as it was then.
  IntColumn get sizeId => integer().nullable().references(ItemSizes, #id)();
  TextColumn get size => text().nullable()();
}

/// Last invoice sequence used in each financial year.
class InvoiceCounters extends Table {
  IntColumn get fyStart => integer()();
  IntColumn get lastSequence => integer()();

  @override
  Set<Column<Object>> get primaryKey => {fyStart};
}

/// Billing and printer settings. Always exactly one row (id = 1).
@DataClassName('SettingsRow')
class AppSettings extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get invoicePrefix => text().withDefault(const Constant('INV'))();
  BoolColumn get roundToRupee => boolean().withDefault(const Constant(true))();
  TextColumn get upiId => text().nullable()();
  TextColumn get receiptFooter => text().nullable()();
  TextColumn get printerAddress => text().nullable()();
  TextColumn get printerName => text().nullable()();
  IntColumn get paperWidthMm => integer().withDefault(const Constant(58))();

  /// The printed bill's layout (`ReceiptTemplate` as JSON). Build 0.5.1.
  TextColumn get receiptTemplate => text().nullable()();

  /// The label printer and label size (`LabelSetup` as JSON). Build 0.5.2.
  TextColumn get labelSetup => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};

  @override
  List<String> get customConstraints => ['CHECK (id = 1)'];
}

/// A purchase (stock bought from a supplier). Phase 4.
@DataClassName('PurchaseRow')
@TableIndex(name: 'purchases_date', columns: {#purchasedAt})
@TableIndex(name: 'purchases_uid', columns: {#uid}, unique: true)
class Purchases extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  IntColumn get partyId => integer().nullable().references(Parties, #id)();
  TextColumn get supplierName => text().nullable()();
  TextColumn get supplierGstin => text().nullable()();

  /// The supplier's own bill number.
  TextColumn get supplierInvoiceNo => text().nullable()();
  DateTimeColumn get purchasedAt => dateTime()();
  BoolColumn get interState => boolean().withDefault(const Constant(false))();
  IntColumn get taxablePaise => integer()();
  IntColumn get taxPaise => integer()();
  IntColumn get roundOffPaise => integer().withDefault(const Constant(0))();
  IntColumn get totalPaise => integer()();

  /// Left to pay the supplier.
  IntColumn get duePaise => integer().withDefault(const Constant(0))();
  TextColumn get paymentMode => text()();
  TextColumn get note => text().nullable()();

  /// Photo of the supplier's bill (a file on this phone). A purchase can be
  /// just this photo, its date and the supplier, without item lines.
  TextColumn get photoPath => text().nullable()();
  TextColumn get status => text().withDefault(const Constant('completed'))();
  DateTimeColumn get cancelledAt => dateTime().nullable()();
}

@DataClassName('PurchaseLineRow')
@TableIndex(name: 'purchase_lines_uid', columns: {#uid}, unique: true)
class PurchaseLines extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  IntColumn get purchaseId =>
      integer().references(Purchases, #id, onDelete: KeyAction.cascade)();
  IntColumn get position => integer()();
  IntColumn get itemId => integer().nullable().references(Items, #id)();
  TextColumn get name => text()();
  TextColumn get unit => text()();
  TextColumn get hsn => text().nullable()();

  /// In the item's base unit.
  IntColumn get quantityMilli => integer()();
  IntColumn get unitCostPaise => integer()();
  BoolColumn get costIncludesTax => boolean()();
  IntColumn get taxRateBp => integer()();
  IntColumn get taxablePaise => integer()();
  IntColumn get taxPaise => integer()();
  IntColumn get totalPaise => integer()();
  TextColumn get batchNo => text().nullable()();
  DateTimeColumn get expiry => dateTime().nullable()();

  /// The size bought (sized items only), and its name as it was then.
  IntColumn get sizeId => integer().nullable().references(ItemSizes, #id)();
  TextColumn get size => text().nullable()();
}

/// Shop running costs: rent, salary, electricity... Phase 4.
@DataClassName('ExpenseRow')
@TableIndex(name: 'expenses_date', columns: {#spentAt})
@TableIndex(name: 'expenses_uid', columns: {#uid}, unique: true)
class Expenses extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  DateTimeColumn get spentAt => dateTime()();
  TextColumn get category => text()();
  IntColumn get amountPaise => integer()();
  TextColumn get paymentMode => text()();
  TextColumn get note => text().nullable()();
  BoolColumn get isDeleted => boolean().withDefault(const Constant(false))();
}

/// Credit note: goods returned against a bill. Phase 4.
@DataClassName('CreditNoteRow')
@TableIndex(name: 'credit_notes_date', columns: {#issuedAt})
@TableIndex(name: 'credit_notes_uid', columns: {#uid}, unique: true)
class CreditNotes extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// The phone's series letter in the number (INV-A/…; '' before
  /// the shop was in the cloud). Each phone numbers its own.
  TextColumn get series => text().withDefault(const Constant(''))();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  TextColumn get noteNo => text().unique()();
  IntColumn get fyStart => integer()();
  IntColumn get sequence => integer()();
  IntColumn get billId => integer().references(Bills, #id)();
  DateTimeColumn get issuedAt => dateTime()();
  TextColumn get reason => text().nullable()();
  IntColumn get taxablePaise => integer()();
  IntColumn get taxPaise => integer()();
  IntColumn get totalPaise => integer()();

  /// How the money went back: `cash`/`upi`/`card` refund, or `credit`
  /// (taken off the customer's dues).
  TextColumn get refundMode => text()();

  /// An exchange: the new bill this return paid towards (its credit went
  /// back the way that bill was paid). Null for a plain return.
  IntColumn get exchangeBillId => integer().nullable().references(Bills, #id)();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {series, fyStart, sequence},
  ];
}

@DataClassName('CreditNoteLineRow')
@TableIndex(name: 'credit_note_lines_uid', columns: {#uid}, unique: true)
class CreditNoteLines extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Id shared by every phone of the shop (set by a database trigger when
  /// the row is added; see SyncSchema).
  TextColumn get uid => text().nullable()();
  IntColumn get creditNoteId =>
      integer().references(CreditNotes, #id, onDelete: KeyAction.cascade)();
  IntColumn get billLineId => integer().references(BillLines, #id)();
  IntColumn get quantityMilli => integer()();
  IntColumn get taxablePaise => integer()();
  IntColumn get taxPaise => integer()();
  IntColumn get totalPaise => integer()();
}

/// Last credit note number used in each financial year.
class CreditNoteCounters extends Table {
  IntColumn get fyStart => integer()();
  IntColumn get lastSequence => integer()();

  @override
  Set<Column<Object>> get primaryKey => {fyStart};
}

/// Rows changed on this phone and not yet sent to the cloud (filled by
/// database triggers; see SyncSchema).
@DataClassName('SyncOutboxRow')
class SyncOutbox extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get tbl => text()();
  IntColumn get rowId => integer()();

  @override
  List<Set<Column<Object>>> get uniqueKeys => [
    {tbl, rowId},
  ];
}

/// Sync bookkeeping. Always exactly one row (id = 1).
@DataClassName('SyncStateRow')
class SyncState extends Table {
  IntColumn get id => integer()();

  /// 1 while rows from the cloud are being written, so the triggers don't
  /// send them straight back.
  IntColumn get applying => integer().withDefault(const Constant(0))();

  /// The highest cloud row number already applied here.
  IntColumn get pulledSeq => integer().withDefault(const Constant(0))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}
