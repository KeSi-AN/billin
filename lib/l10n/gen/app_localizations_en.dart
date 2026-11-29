// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Shop App';

  @override
  String get devBanner => 'DEV';

  @override
  String get loading => 'Loading…';

  @override
  String get save => 'Save';

  @override
  String get saving => 'Saving…';

  @override
  String get optional => 'Optional';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get setupTitle => 'Set up your shop';

  @override
  String get setupIntro =>
      'These details are printed on every bill. You can change them later.';

  @override
  String get editShopTitle => 'Shop profile';

  @override
  String get saveAndContinue => 'Save and continue';

  @override
  String get saved => 'Shop profile saved';

  @override
  String get saveFailed => 'Couldn\'t save. Please try again.';

  @override
  String get logoAdd => 'Add logo';

  @override
  String get logoChange => 'Change logo';

  @override
  String get logoRemove => 'Remove logo';

  @override
  String get logoFromGallery => 'Choose from gallery';

  @override
  String get logoFromCamera => 'Take a photo';

  @override
  String get logoFailed => 'Couldn\'t use that image. Please try another.';

  @override
  String get fieldShopName => 'Shop name';

  @override
  String get fieldPhone => 'Mobile number';

  @override
  String get fieldAddress => 'Address';

  @override
  String get fieldCity => 'City / town';

  @override
  String get fieldPincode => 'PIN code';

  @override
  String get fieldState => 'State';

  @override
  String get fieldGstin => 'GSTIN';

  @override
  String get gstinHelper => 'Leave empty if you are not GST registered';

  @override
  String get gstinStateSet => 'State set from GSTIN';

  @override
  String get errNameRequired => 'Enter your shop name';

  @override
  String get errNameTooLong => 'Keep it under 100 characters';

  @override
  String get errPhoneInvalid => 'Enter a valid 10-digit mobile number';

  @override
  String get errPincodeInvalid => 'Enter a valid 6-digit PIN code';

  @override
  String get errStateRequired => 'Select your state';

  @override
  String get errGstinInvalid => 'This GSTIN isn\'t valid. Check for typos.';

  @override
  String get errGstinStateMismatch => 'This GSTIN belongs to a different state';

  @override
  String get homeTitle => 'Home';

  @override
  String get homeEditShop => 'Edit shop profile';

  @override
  String homeGstin(String gstin) {
    return 'GSTIN: $gstin';
  }

  @override
  String get homeNotGst => 'Not GST registered';

  @override
  String get actionNewBill => 'New bill';

  @override
  String get actionItems => 'Items';

  @override
  String get actionCustomers => 'Customers';

  @override
  String get actionReports => 'Reports';

  @override
  String homeComingSoon(String feature) {
    return '$feature arrives in a later build';
  }

  @override
  String get actionSales => 'Sales';

  @override
  String get actionSettings => 'Settings';

  @override
  String get homeToday => 'Today';

  @override
  String homeTodaySummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bills',
      one: '1 bill',
      zero: 'No bills yet',
    );
    return '$_temp0';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get done => 'Done';

  @override
  String get add => 'Add';

  @override
  String get edit => 'Edit';

  @override
  String get retry => 'Retry';

  @override
  String get errAmountInvalid => 'Enter an amount like 120 or 49.50';

  @override
  String get errAmountRequired => 'Enter a price';

  @override
  String get errQuantityInvalid => 'Enter a quantity like 2 or 0.5';

  @override
  String get errRequired => 'Required';

  @override
  String get itemsTitle => 'Items';

  @override
  String get itemsSearchHint => 'Search name or barcode';

  @override
  String get itemsEmpty =>
      'No items yet. Add the things you sell to bill them faster.';

  @override
  String itemsNoMatch(String query) {
    return 'No items match \"$query\"';
  }

  @override
  String get itemAdd => 'Add item';

  @override
  String get itemNew => 'New item';

  @override
  String get itemEdit => 'Edit item';

  @override
  String get itemSaved => 'Item saved';

  @override
  String get itemDeleted => 'Item deleted';

  @override
  String itemDeleteConfirm(String name) {
    return 'Delete \"$name\"? Past bills keep their copy.';
  }

  @override
  String get fieldItemName => 'Item name';

  @override
  String get fieldBarcode => 'Barcode';

  @override
  String get fieldSalePrice => 'Selling price';

  @override
  String get fieldMrp => 'MRP';

  @override
  String get fieldUnit => 'Unit';

  @override
  String get fieldGstRate => 'GST rate';

  @override
  String get fieldPriceIncludesTax => 'Price includes GST';

  @override
  String get priceIncludesTaxHelp =>
      'On for MRP-style prices. Off to add GST on top.';

  @override
  String get fieldHsn => 'HSN / SAC code';

  @override
  String get scanBarcode => 'Scan barcode';

  @override
  String errDuplicateBarcode(String name) {
    return 'Barcode already used by \"$name\"';
  }

  @override
  String get errMrpBelowPrice => 'MRP can\'t be lower than the selling price';

  @override
  String get scanTitle => 'Scan a barcode';

  @override
  String get scanHint => 'Point the camera at a barcode';

  @override
  String get scanNoPermission =>
      'Camera permission is needed to scan. You can also type the barcode.';

  @override
  String get scanTorch => 'Torch';

  @override
  String get billingTitle => 'New bill';

  @override
  String get billingSearchHint => 'Scan, or type item name / barcode';

  @override
  String get billingEmpty => 'Scan a barcode or search to add items';

  @override
  String get billingScannerTip =>
      'Bluetooth scanner? Just scan, it types here.';

  @override
  String billingNotFound(String code) {
    return 'No item with barcode $code';
  }

  @override
  String get billingCreateItem => 'Create item';

  @override
  String get billingQuickItem => 'Quick item';

  @override
  String get billingQuickItemName => 'Name (optional)';

  @override
  String get billingQuickItemDefaultName => 'Item';

  @override
  String billingCheckout(String amount) {
    return 'Checkout · $amount';
  }

  @override
  String billingItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get billingClearConfirm => 'Clear this bill?';

  @override
  String get billingClear => 'Clear bill';

  @override
  String get billingDiscardTitle => 'Discard this bill?';

  @override
  String get billingDiscard => 'Discard';

  @override
  String get lineEditTitle => 'Edit line';

  @override
  String get fieldQuantity => 'Quantity';

  @override
  String fieldUnitPrice(String unit) {
    return 'Price per $unit';
  }

  @override
  String get fieldDiscount => 'Discount (₹)';

  @override
  String get fieldDiscountPercent => 'Discount %';

  @override
  String get lineRemove => 'Remove';

  @override
  String lineDiscountTag(String amount) {
    return '−$amount off';
  }

  @override
  String get checkoutTitle => 'Checkout';

  @override
  String get checkoutItemsTotal => 'Items total';

  @override
  String get checkoutBillDiscount => 'Bill discount';

  @override
  String get checkoutTaxable => 'Taxable value';

  @override
  String get checkoutCgst => 'CGST';

  @override
  String get checkoutSgst => 'SGST';

  @override
  String get checkoutGst => 'GST';

  @override
  String get checkoutRoundOff => 'Round off';

  @override
  String get checkoutGrandTotal => 'Total';

  @override
  String get checkoutPayment => 'Payment';

  @override
  String get paymentCash => 'Cash';

  @override
  String get paymentUpi => 'UPI';

  @override
  String get paymentCard => 'Card';

  @override
  String get paymentCredit => 'Credit';

  @override
  String get checkoutCustomer => 'Customer (optional)';

  @override
  String get fieldCustomerName => 'Customer name';

  @override
  String get fieldCustomerPhone => 'Customer mobile';

  @override
  String get checkoutSave => 'Save bill';

  @override
  String get checkoutSaveFailed => 'Couldn\'t save the bill. Please try again.';

  @override
  String get checkoutCreditNeedsCustomer =>
      'Add the customer\'s name for a credit sale';

  @override
  String get checkoutCashReceived => 'Cash received';

  @override
  String checkoutChange(String amount) {
    return 'Return $amount';
  }

  @override
  String get billSaved => 'Bill saved';

  @override
  String get billNewBill => 'New bill';

  @override
  String get billPrint => 'Print';

  @override
  String get billShare => 'Share PDF';

  @override
  String get billCancel => 'Cancel bill';

  @override
  String billCancelTitle(String invoice) {
    return 'Cancel $invoice?';
  }

  @override
  String get billCancelBody =>
      'The bill stays in your records marked as cancelled. Its number is not reused.';

  @override
  String get billCancelReason => 'Reason (optional)';

  @override
  String get billCancelled => 'Cancelled';

  @override
  String billCancelledOn(String date) {
    return 'Cancelled $date';
  }

  @override
  String get billCustomer => 'Customer';

  @override
  String billPaidBy(String mode) {
    return 'Paid by $mode';
  }

  @override
  String billQtyAtPrice(String qty, String unit, String price) {
    return '$qty $unit × $price';
  }

  @override
  String get billTaxSummary => 'GST summary';

  @override
  String billTaxRow(String rate, String taxable) {
    return 'GST $rate on $taxable';
  }

  @override
  String billYouSaved(String amount) {
    return 'Saved $amount in discounts';
  }

  @override
  String get salesTitle => 'Sales';

  @override
  String get salesToday => 'Today';

  @override
  String get salesEmpty => 'No bills on this day';

  @override
  String get salesTotal => 'Total sales';

  @override
  String salesBills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bills',
      one: '1 bill',
    );
    return '$_temp0';
  }

  @override
  String get salesPreviousDay => 'Previous day';

  @override
  String get salesNextDay => 'Next day';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsShop => 'Shop profile';

  @override
  String get settingsBilling => 'Billing';

  @override
  String get settingsBillingSubtitle => 'Invoice number, round-off, UPI';

  @override
  String get settingsPrinter => 'Printer';

  @override
  String get settingsPrinterNone => 'No printer set up';

  @override
  String get billingSettingsTitle => 'Billing settings';

  @override
  String get fieldInvoicePrefix => 'Invoice prefix';

  @override
  String invoicePrefixHelp(String example) {
    return 'Up to 4 letters/numbers. Next bill: $example';
  }

  @override
  String get errInvoicePrefix => 'Use up to 4 capital letters or numbers';

  @override
  String get fieldRoundToRupee => 'Round bill total to the nearest rupee';

  @override
  String get fieldUpiId => 'UPI ID';

  @override
  String get upiIdHelp =>
      'Shows a pay-by-UPI QR on bills, e.g. shopname@okaxis';

  @override
  String get errUpiId => 'Enter a UPI ID like name@bank';

  @override
  String get fieldReceiptFooter => 'Bill footer message';

  @override
  String get receiptFooterHint => 'Thank you! Visit again.';

  @override
  String get settingsSaved => 'Settings saved';

  @override
  String get printing => 'Printing…';

  @override
  String get printed => 'Printed';

  @override
  String get printErrNotConfigured => 'No printer set up yet';

  @override
  String get printErrPermission =>
      'Allow \"Nearby devices\" so the app can reach your printer';

  @override
  String get printErrBluetoothOff => 'Turn on Bluetooth to print';

  @override
  String get printErrUnsupported => 'This phone doesn\'t have Bluetooth';

  @override
  String get printErrFailed =>
      'Couldn\'t reach the printer. Is it on and nearby?';

  @override
  String get setUpPrinter => 'Set up';

  @override
  String get printerSettingsTitle => 'Printer';

  @override
  String get printerPaired => 'Paired Bluetooth devices';

  @override
  String get printerNoneFound =>
      'No paired devices. Pair your printer in Bluetooth settings first (PIN is usually 0000 or 1234).';

  @override
  String get printerPairNew => 'Pair a new printer';

  @override
  String get printerPaperWidth => 'Paper width';

  @override
  String get printerTestPrint => 'Test print';

  @override
  String get printerLikely => 'Looks like a printer';

  @override
  String get printerAllowAccess => 'Allow access';

  @override
  String get printerTurnOnBluetooth => 'Open Bluetooth settings';

  @override
  String get sharePreparing => 'Preparing PDF…';

  @override
  String shareText(String invoice, String shop, String amount) {
    return 'Invoice $invoice from $shop: $amount';
  }

  @override
  String sizePickerTitle(String item) {
    return '$item: which size?';
  }

  @override
  String sizeInStock(String count) {
    return '$count left';
  }

  @override
  String get sizeSoldOut => 'Sold out';

  @override
  String get photosTitle => 'Photos';

  @override
  String get photosHelp =>
      'The first is the cover. They go to the website when there\'s internet.';

  @override
  String get photosAdd => 'Add photos';

  @override
  String get photosFromGallery => 'Choose from gallery (several at once)';

  @override
  String get photoCover => 'Cover';

  @override
  String get photoWaiting => 'Waiting';

  @override
  String get photoMakeCover => 'Make it the cover';

  @override
  String get sizeRangeField => 'Sizes';

  @override
  String get sizeRangeHint => 'e.g. S – XXL';

  @override
  String get versionsTitle => 'Colours and sizes';

  @override
  String get versionsNoneHelp =>
      'None picked: one item, one stock (free size). Pick colours and/or sizes to keep stock for each.';

  @override
  String get versionsHelp =>
      'Each colour and size keeps its own stock and gets its own barcode label.';

  @override
  String get versionsGridStock =>
      'Stock for each (new ones) · tap a price to change it, or a size or colour to price them all';

  @override
  String get versionsGridPrice =>
      'Tap a price to change it, or a size or colour to price them all';

  @override
  String versionPriceFor(String what) {
    return 'Price for $what';
  }

  @override
  String get versionPriceHelp => 'Empty: the item\'s price';

  @override
  String get versionAll => 'all';

  @override
  String versionsUnplaced(String count, String unit) {
    return '$count $unit from before aren\'t in a colour or size yet: count them in on the stock screen.';
  }

  @override
  String get sizeAddHint => 'e.g. 42 or 3XL (several: 42, 44)';

  @override
  String get fieldPattern => 'Print / pattern';

  @override
  String get fieldPatternHint => 'e.g. Floral block print, half sleeves';

  @override
  String get pickColourFirst => 'Pick the colour.';

  @override
  String get sizesTitle => 'Sizes';

  @override
  String get sizesNoneHelp =>
      'No sizes: sold as free size. Add sizes to keep stock for each one.';

  @override
  String get sizesHelp =>
      'Each size keeps its own stock and gets its own barcode label.';

  @override
  String get sizeField => 'Size';

  @override
  String get sizeDuplicate => 'Twice';

  @override
  String get sizePriceField => 'Price';

  @override
  String get sizePriceHelp => 'Empty: the item\'s price';

  @override
  String get sizeStockField => 'Stock';

  @override
  String sizeStockNow(String count, String unit) {
    return '$count $unit';
  }

  @override
  String get sizeRemove => 'Remove size';

  @override
  String get sizeAdd => 'Add size';

  @override
  String get coloursTitle => 'Colours';

  @override
  String get colourOther => 'Another colour';

  @override
  String get colourAdd => 'Add colour';

  @override
  String get websiteShow => 'Show on website';

  @override
  String get websiteShowHelp =>
      'List this item on the shop\'s website, with the details below.';

  @override
  String get fieldDescription => 'Description';

  @override
  String get fieldFabric => 'Fabric';

  @override
  String get fieldFabricHint => 'e.g. Georgette';

  @override
  String get fieldCare => 'Care';

  @override
  String get fieldCareHint => 'e.g. Dry wash only';

  @override
  String get checkoutCustomerSearch => 'Customer name or mobile';

  @override
  String get checkoutNewCustomer => 'New customer: saved with this bill.';

  @override
  String get checkoutOrNewCustomer =>
      'Tap a customer above, or carry on to add a new one.';

  @override
  String get checkoutNewCustomerName => 'Name (optional)';

  @override
  String billSendWhatsApp(String name) {
    return 'Send bill to $name on WhatsApp';
  }

  @override
  String whatsappMessage(String shop, String invoice, String amount) {
    return 'Thank you for shopping at $shop! Bill $invoice · Total $amount';
  }

  @override
  String whatsappMessageNamed(
    String name,
    String shop,
    String invoice,
    String amount,
  ) {
    return 'Hi $name, thank you for shopping at $shop! Bill $invoice · Total $amount';
  }

  @override
  String get whatsappFirstTime =>
      'First bill to this number: send the message in WhatsApp, then come back here and the bill picture opens in the same chat.';

  @override
  String get shareFailed => 'Couldn\'t create the PDF. Please try again.';

  @override
  String get actionStock => 'Stock';

  @override
  String homeStockAlerts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count need attention',
      one: '1 needs attention',
      zero: 'All good',
    );
    return '$_temp0';
  }

  @override
  String get sectionStock => 'Stock';

  @override
  String get fieldTrackStock => 'Track stock';

  @override
  String get trackStockHelp =>
      'Count stock as you sell, and get low-stock alerts. Off means unlimited.';

  @override
  String get fieldOpeningStock => 'Opening stock';

  @override
  String get fieldLowStock => 'Low stock alert at';

  @override
  String get lowStockHelp => 'Alert when stock falls to this level';

  @override
  String get fieldTracksBatches => 'Batches & expiry';

  @override
  String get tracksBatchesHelp =>
      'For medicines and food: stock is kept per batch and the earliest expiry sells first.';

  @override
  String get fieldBatchNo => 'Batch no.';

  @override
  String get fieldExpiry => 'Expiry date';

  @override
  String get pickDate => 'Pick date';

  @override
  String get sectionCategory => 'Category';

  @override
  String get categoryNone => 'No category';

  @override
  String get categoryPick => 'Choose category';

  @override
  String get categoryNew => 'New category';

  @override
  String subcategoryNew(String parent) {
    return 'New subcategory in $parent';
  }

  @override
  String get categoryName => 'Category name';

  @override
  String get categoryAll => 'All categories';

  @override
  String get sectionSecondUnit => 'Second unit (optional)';

  @override
  String get secondUnitHelp =>
      'Sell in a bigger pack too, e.g. a box of 12 pcs.';

  @override
  String get fieldAltUnit => 'Unit';

  @override
  String fieldAltUnitFactor(String unit) {
    return 'Contains ($unit)';
  }

  @override
  String fieldAltUnitPrice(String unit) {
    return 'Price per $unit';
  }

  @override
  String get errAltUnitIncomplete =>
      'Fill in the unit, how many it contains, and its price';

  @override
  String get errAltUnitSame => 'Pick a different unit from the main one';

  @override
  String get itemPhoto => 'Photo';

  @override
  String get itemPhotoAdd => 'Add photo';

  @override
  String get itemPhotoRemove => 'Remove photo';

  @override
  String stockLabel(String qty, String unit) {
    return 'Stock: $qty $unit';
  }

  @override
  String get stockOut => 'Out of stock';

  @override
  String stockLowTag(String qty, String unit) {
    return 'Low: $qty $unit';
  }

  @override
  String get stockNotTracked => 'Stock not tracked';

  @override
  String get filterAll => 'All';

  @override
  String get filterLow => 'Low stock';

  @override
  String get filterOut => 'Out of stock';

  @override
  String get sortBy => 'Sort';

  @override
  String get sortName => 'Name';

  @override
  String get sortStock => 'Stock: low first';

  @override
  String get sortPrice => 'Price: high first';

  @override
  String itemStockTitle(String name) {
    return 'Stock · $name';
  }

  @override
  String get stockAdd => 'Add stock';

  @override
  String get stockAdjust => 'Adjust';

  @override
  String get stockAdjustTitle => 'Set stock to counted quantity';

  @override
  String get stockAddTitle => 'Add stock';

  @override
  String stockAddQty(String unit) {
    return 'Quantity received ($unit)';
  }

  @override
  String stockCounted(String unit) {
    return 'Counted quantity ($unit)';
  }

  @override
  String get stockNote => 'Note (optional)';

  @override
  String get stockNoteHint => 'e.g. supplier, damaged, recount';

  @override
  String get stockSaved => 'Stock updated';

  @override
  String get stockBatches => 'Batches';

  @override
  String get stockHistory => 'History';

  @override
  String get stockNoHistory => 'No stock changes yet';

  @override
  String stockLowLevel(String qty) {
    return 'Low-stock alert at $qty';
  }

  @override
  String expiresOn(String date) {
    return 'Expires $date';
  }

  @override
  String expiredOn(String date) {
    return 'Expired $date';
  }

  @override
  String get noExpiry => 'No expiry';

  @override
  String get movementOpening => 'Opening stock';

  @override
  String get movementStockIn => 'Stock in';

  @override
  String movementSale(String invoice) {
    return 'Sold · $invoice';
  }

  @override
  String movementCancel(String invoice) {
    return 'Bill cancelled · $invoice';
  }

  @override
  String get movementAdjust => 'Adjusted';

  @override
  String balanceAfter(String qty) {
    return 'Balance $qty';
  }

  @override
  String get stockOverviewTitle => 'Stock alerts';

  @override
  String get tabLowStock => 'Low stock';

  @override
  String get tabExpiring => 'Expiring soon';

  @override
  String get tabExpired => 'Expired';

  @override
  String get emptyLowStock => 'No items are low on stock';

  @override
  String get emptyExpiring => 'Nothing expires in the next 30 days';

  @override
  String get emptyExpired => 'No expired stock';

  @override
  String batchLine(String batch, String qty, String unit) {
    return 'Batch $batch · $qty $unit';
  }

  @override
  String onlyLeft(String qty, String unit) {
    return 'Only $qty $unit in stock';
  }

  @override
  String get lineUnit => 'Sell in';

  @override
  String lowStockNotifTitle(String name) {
    return 'Low stock: $name';
  }

  @override
  String lowStockNotifBody(String qty, String unit) {
    return '$qty $unit left. Time to reorder.';
  }

  @override
  String lowStockNotifMany(int count) {
    return '$count items are low on stock';
  }

  @override
  String get lowStockChannel => 'Low stock alerts';

  @override
  String get importExportTitle => 'Import / export';

  @override
  String get importTitle => 'Import items';

  @override
  String get importSubtitle =>
      'From an Excel (.xlsx) or CSV file. New items are added, matching ones updated.';

  @override
  String get exportTitle => 'Export items';

  @override
  String get exportSubtitle =>
      'All items as an Excel file: edit it and import it back.';

  @override
  String get templateTitle => 'Download template';

  @override
  String get templateSubtitle =>
      'An Excel file with the right columns and two example rows.';

  @override
  String get importReading => 'Reading file…';

  @override
  String importFailed(String reason) {
    return 'Couldn\'t read this file: $reason';
  }

  @override
  String importSummary(int creates, int updates, int errors) {
    return '$creates new · $updates updated · $errors with problems';
  }

  @override
  String importUnknownColumns(String columns) {
    return 'Ignored columns: $columns';
  }

  @override
  String get importErrorsTitle => 'Rows that won\'t be imported';

  @override
  String importRow(int row) {
    return 'Row $row';
  }

  @override
  String get importStockNote =>
      'Stock is only set for new items. Change stock of existing items with Adjust.';

  @override
  String importGo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Import $count items',
      one: 'Import 1 item',
    );
    return '$_temp0';
  }

  @override
  String get importNothing => 'Nothing to import';

  @override
  String importProgress(int done, int total) {
    return 'Importing $done of $total…';
  }

  @override
  String importDone(int created, int updated) {
    return 'Done: $created added, $updated updated';
  }

  @override
  String importDoneFailed(int count) {
    return '$count couldn\'t be saved';
  }

  @override
  String get importViewItems => 'View items';

  @override
  String get importChooseFile => 'Choose file';

  @override
  String exportShareText(String shop) {
    return 'Items from $shop';
  }

  @override
  String get exportFailed => 'Couldn\'t create the file. Please try again.';

  @override
  String get labelsTitle => 'Print labels';

  @override
  String get labelsHint => 'Choose items and how many labels of each.';

  @override
  String get logoLabels => 'Logo labels';

  @override
  String get logoLabelsShopLogo =>
      'Your shop logo, for the front of price tags';

  @override
  String get logoLabelsOwnPicture =>
      'Your own picture, for the front of price tags';

  @override
  String get logoLabelsChange => 'Change picture';

  @override
  String get logoLabelsUseShopLogo => 'Use shop logo';

  @override
  String get logoLabelsNoPicture =>
      'Add a shop logo (Settings → Bill template) or pick a picture first.';

  @override
  String get logoLabelsNotImage =>
      'That file isn\'t a picture the app can read.';

  @override
  String get logoLabelsNeedPrinter => 'Choose the label printer first.';

  @override
  String logoLabelsPrint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Print $count',
      one: 'Print 1',
      zero: 'Print',
    );
    return '$_temp0';
  }

  @override
  String labelsPrint(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Print $count labels',
      one: 'Print 1 label',
      zero: 'Print labels',
    );
    return '$_temp0';
  }

  @override
  String get labelsNoBarcode => 'No barcode';

  @override
  String get labelsCreateBarcode => 'Create barcode';

  @override
  String labelsBarcodeCreated(String code, String name) {
    return 'Barcode $code saved for $name';
  }

  @override
  String get labelsShowPrice => 'Show price';

  @override
  String get labelsShowShop => 'Show shop name';

  @override
  String get customersTitle => 'Customers';

  @override
  String get customersTotalDue => 'Total due';

  @override
  String get customersSearchHint => 'Search name or mobile';

  @override
  String get customersEmpty =>
      'No customers yet. Add the people you sell to on credit.';

  @override
  String get customersNoMatch => 'No customers match';

  @override
  String get filterWithDues => 'With dues';

  @override
  String get sortDue => 'Due: highest first';

  @override
  String get sortRecent => 'Recently active';

  @override
  String get customerAdd => 'Add customer';

  @override
  String get customerNew => 'New customer';

  @override
  String get customerEdit => 'Edit customer';

  @override
  String get customerSaved => 'Customer saved';

  @override
  String get customerDeleted => 'Customer removed';

  @override
  String customerDeleteConfirm(String name) {
    return 'Remove \"$name\"? Their past bills stay.';
  }

  @override
  String customerHasBalance(String amount) {
    return 'Settle $amount before removing this customer';
  }

  @override
  String errDuplicatePhone(String name) {
    return 'Mobile number already used by \"$name\"';
  }

  @override
  String get fieldName => 'Name';

  @override
  String get fieldNotes => 'Notes';

  @override
  String get fieldOpeningDue => 'Already owes (opening due)';

  @override
  String get openingDueHelp =>
      'Money they owed before you started using the app';

  @override
  String get pickFromContacts => 'Pick from contacts';

  @override
  String balanceDue(String amount) {
    return 'Due $amount';
  }

  @override
  String balanceAdvance(String amount) {
    return 'Advance $amount';
  }

  @override
  String get balanceSettled => 'Settled';

  @override
  String get receivePayment => 'Receive payment';

  @override
  String receivePaymentTitle(String name) {
    return 'Payment from $name';
  }

  @override
  String get paymentAmount => 'Amount received';

  @override
  String payFull(String amount) {
    return 'Full $amount';
  }

  @override
  String paymentSaved(String amount) {
    return 'Payment of $amount recorded';
  }

  @override
  String get errPaymentZero => 'Enter an amount above zero';

  @override
  String get remindWhatsApp => 'Remind';

  @override
  String get statement => 'Statement';

  @override
  String get ledgerTitle => 'Khata';

  @override
  String get ledgerEmpty => 'No entries yet';

  @override
  String get entryOpening => 'Opening due';

  @override
  String entrySale(String invoice) {
    return 'Bill $invoice';
  }

  @override
  String get entryPayment => 'Payment received';

  @override
  String entryPaidAtBilling(String invoice) {
    return 'Paid at billing · $invoice';
  }

  @override
  String entryCancel(String invoice) {
    return 'Bill cancelled · $invoice';
  }

  @override
  String get entryAdjust => 'Adjustment';

  @override
  String get checkoutPickCustomer => 'Choose customer';

  @override
  String get checkoutChangeCustomer => 'Change';

  @override
  String get checkoutCustomerNeeded => 'Choose a customer for a credit sale';

  @override
  String get checkoutPaidNow => 'Paid now';

  @override
  String get checkoutPaidNowHelp => 'The rest is added to their dues';

  @override
  String checkoutDueAfter(String amount) {
    return '$amount will be added to dues';
  }

  @override
  String customerCurrentDue(String amount) {
    return 'Currently owes $amount';
  }

  @override
  String get customerPickerTitle => 'Customer';

  @override
  String customerPickerNew(String name) {
    return 'New customer \"$name\"';
  }

  @override
  String get billPaid => 'Paid';

  @override
  String get billDue => 'Due';

  @override
  String salesDueTag(String amount) {
    return 'Due $amount';
  }

  @override
  String homeCustomersDue(String amount) {
    return '$amount due';
  }

  @override
  String get homeCustomersNone => 'No dues';

  @override
  String get whatsAppMissing => 'Couldn\'t open WhatsApp';

  @override
  String statementShareText(String name, String shop) {
    return 'Account statement for $name from $shop';
  }

  @override
  String get movementPurchase => 'Purchased';

  @override
  String movementReturn(String invoice) {
    return 'Returned · $invoice';
  }

  @override
  String get entryPurchase => 'Purchase';

  @override
  String entryReturn(String invoice) {
    return 'Goods returned · $invoice';
  }

  @override
  String get checkoutIgst => 'IGST';

  @override
  String billBuyerGstin(String gstin) {
    return 'Buyer GSTIN: $gstin';
  }

  @override
  String billPlaceOfSupply(String state) {
    return 'Place of supply: $state';
  }

  @override
  String billProfit(String amount) {
    return 'Profit $amount';
  }

  @override
  String billProfitPartial(String amount) {
    return 'Profit $amount (items with a cost price)';
  }

  @override
  String get fieldStateOptional => 'State (for GST)';

  @override
  String get stateFromGstinHelp => 'Filled from the GSTIN';

  @override
  String get actionPurchases => 'Purchases';

  @override
  String get actionExpenses => 'Expenses';

  @override
  String get suppliersTitle => 'Suppliers';

  @override
  String get supplierAdd => 'Add supplier';

  @override
  String get supplierNew => 'New supplier';

  @override
  String get supplierEdit => 'Edit supplier';

  @override
  String get suppliersEmpty =>
      'No suppliers yet. Add the wholesalers you buy from.';

  @override
  String get suppliersTotalOwed => 'You owe in total';

  @override
  String balanceYouOwe(String amount) {
    return 'You owe $amount';
  }

  @override
  String balanceTheyOwe(String amount) {
    return 'Advance $amount';
  }

  @override
  String get paySupplier => 'Pay supplier';

  @override
  String paySupplierTitle(String name) {
    return 'Payment to $name';
  }

  @override
  String get paymentMade => 'Amount paid';

  @override
  String get supplierPickerTitle => 'Supplier';

  @override
  String get pickSupplier => 'Choose supplier';

  @override
  String get supplierNeeded => 'Choose a supplier to buy on credit';

  @override
  String get purchasesTitle => 'Purchases';

  @override
  String get purchasesEmpty => 'No purchases this month';

  @override
  String get purchasesMonthTotal => 'Purchases this month';

  @override
  String get purchaseNew => 'New purchase';

  @override
  String get purchaseAdd => 'Add purchase';

  @override
  String get purchaseAddTyped => 'Type the items';

  @override
  String get purchaseAddTypedHelp => 'Stock comes in item by item';

  @override
  String get purchaseAddPhoto => 'Photo of the supplier bill';

  @override
  String get purchaseAddPhotoHelp => 'Just the photo, date and supplier';

  @override
  String get purchaseFromPhoto => 'Bill photo';

  @override
  String get purchasePhotoElsewhere =>
      'The bill photo is on the phone that saved this purchase.';

  @override
  String get photoPurchaseTitle => 'Purchase from a photo';

  @override
  String get photoPurchaseTakePhoto => 'Tap to take a photo of the bill';

  @override
  String get photoPurchaseRetake => 'Take another photo';

  @override
  String get photoPurchaseSupplier => 'Supplier';

  @override
  String get photoPurchaseSupplierRequired => 'Who is the supplier?';

  @override
  String get photoPurchaseDate => 'Date of purchase';

  @override
  String get photoPurchaseAmount => 'Bill amount';

  @override
  String get photoPurchaseAmountHelp =>
      'Optional. Counts in the month\'s purchases total.';

  @override
  String get photoPurchaseNeedPhoto =>
      'Take or pick the photo of the bill first.';

  @override
  String get photoPurchaseSaved =>
      'Purchase saved. A copy of the photo is in Downloads/ShopPurchases.';

  @override
  String get fieldSupplierInvoice => 'Supplier bill no.';

  @override
  String get purchaseDate => 'Bill date';

  @override
  String get purchaseAddItem => 'Add item';

  @override
  String get purchaseNoLines => 'Add the items on the supplier\'s bill';

  @override
  String fieldUnitCost(String unit) {
    return 'Cost per $unit';
  }

  @override
  String get fieldCostIncludesTax => 'Cost includes GST';

  @override
  String purchaseLineTitle(String name) {
    return '$name';
  }

  @override
  String purchaseSave(String amount) {
    return 'Save purchase · $amount';
  }

  @override
  String get purchaseSaved => 'Purchase saved; stock updated';

  @override
  String get purchasePaidNow => 'Paid now';

  @override
  String purchaseDueAfter(String amount) {
    return '$amount will be owed to the supplier';
  }

  @override
  String get purchaseCancel => 'Cancel purchase';

  @override
  String get purchaseCancelBody =>
      'Stock from this purchase is taken back out, and anything owed to the supplier is reversed.';

  @override
  String get purchaseCancelled => 'Cancelled';

  @override
  String purchaseItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get purchaseTaxable => 'Before GST';

  @override
  String get purchaseGst => 'GST (input credit)';

  @override
  String get purchaseTotal => 'Total';

  @override
  String get purchaseItemPickerHint => 'Search item or scan barcode';

  @override
  String get expensesTitle => 'Expenses';

  @override
  String get expensesEmpty => 'No expenses this month';

  @override
  String get expensesMonthTotal => 'Expenses this month';

  @override
  String get expenseAdd => 'Add expense';

  @override
  String get expenseCategory => 'What for';

  @override
  String get expenseAmount => 'Amount';

  @override
  String get expenseDate => 'Date';

  @override
  String get expenseSaved => 'Expense saved';

  @override
  String get expenseDeleted => 'Expense removed';

  @override
  String expenseDeleteConfirm(String amount) {
    return 'Remove this $amount expense?';
  }

  @override
  String get billReturn => 'Return items';

  @override
  String returnTitle(String invoice) {
    return 'Return items · $invoice';
  }

  @override
  String returnLeft(String qty, String unit) {
    return '$qty $unit can be returned';
  }

  @override
  String get returnNothingLeft => 'Everything on this bill has been returned';

  @override
  String get returnRefund => 'Refund by';

  @override
  String returnOffDues(String name) {
    return 'Taken off $name\'s dues';
  }

  @override
  String get returnReason => 'Reason (optional)';

  @override
  String returnSave(String amount) {
    return 'Issue credit note · $amount';
  }

  @override
  String returnSaved(String note) {
    return 'Credit note $note issued';
  }

  @override
  String get returnChooseQty => 'Choose how many of each item came back';

  @override
  String get billExchange => 'Exchange';

  @override
  String exchangeTitle(String invoice) {
    return 'Exchange · $invoice';
  }

  @override
  String get exchangeChooseQty =>
      'What is the customer bringing back? Then pick what they take instead.';

  @override
  String exchangeNext(String amount) {
    return 'Pick new items · credit $amount';
  }

  @override
  String exchangeBanner(String invoice, String items) {
    return 'Exchange for $invoice: $items';
  }

  @override
  String exchangeBannerCredit(String amount) {
    return 'Credit $amount, taken off this bill';
  }

  @override
  String exchangeOffDues(String amount, String name) {
    return '$amount comes off $name\'s dues';
  }

  @override
  String exchangeCredit(String invoice) {
    return 'Exchange credit ($invoice)';
  }

  @override
  String get exchangeToPay => 'To pay';

  @override
  String get exchangeGiveBack => 'To give back';

  @override
  String exchangeSaveToPay(String amount) {
    return 'Save exchange · to pay $amount';
  }

  @override
  String exchangeSaveGiveBack(String amount) {
    return 'Save exchange · give back $amount';
  }

  @override
  String exchangeDueAfter(String amount) {
    return 'Due after this exchange: $amount';
  }

  @override
  String billExchangeFrom(String invoice) {
    return 'Exchange for goods back from $invoice';
  }

  @override
  String get billExchangePaid => 'Customer paid';

  @override
  String get billExchangeGivenBack => 'Given back to customer';

  @override
  String get creditNoteExchanged => 'Exchanged';

  @override
  String billCancelExchange(String amount) {
    return 'This bill was an exchange: the goods brought back stay returned, and their $amount becomes a refund.';
  }

  @override
  String get billCreditNotes => 'Returns';

  @override
  String creditNoteLine(String note, String amount) {
    return '$note · $amount';
  }

  @override
  String get reportsTitle => 'Reports';

  @override
  String get reportsSales => 'Sales';

  @override
  String get reportsReturns => 'Returns';

  @override
  String get reportsNetSales => 'Net sales';

  @override
  String get reportsPurchases => 'Purchases';

  @override
  String get reportsExpenses => 'Expenses';

  @override
  String get reportsGrossProfit => 'Gross profit';

  @override
  String get reportsGrossProfitPartial => 'Gross profit (items with cost)';

  @override
  String get reportsNetProfit => 'Net profit';

  @override
  String get reportsGstTitle => 'GST for the month';

  @override
  String get reportsOutputTax => 'GST on sales (after returns)';

  @override
  String get reportsInputTax => 'Input tax credit';

  @override
  String get reportsGstPayable => 'GST payable';

  @override
  String get reportsGstCredit => 'Credit carried forward';

  @override
  String reportsBills(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bills',
      one: '1 bill',
      zero: 'No bills',
    );
    return '$_temp0';
  }

  @override
  String get reportsExport => 'Export GST report (Excel)';

  @override
  String get reportsExportHelp =>
      'GSTR-1 style sheets (B2B, B2CS, HSN, credit notes, documents) plus purchases and a summary, for your CA.';

  @override
  String reportsShareText(String month, String shop) {
    return 'GST report $month · $shop';
  }

  @override
  String get reportsPreviousMonth => 'Previous month';

  @override
  String get reportsNextMonth => 'Next month';

  @override
  String get reportsNotes => 'Check before filing';

  @override
  String get periodToday => 'Today';

  @override
  String get periodYesterday => 'Yesterday';

  @override
  String get periodThisWeek => 'This week';

  @override
  String get periodThisMonth => 'This month';

  @override
  String get periodLastMonth => 'Last month';

  @override
  String get periodThisYear => 'This financial year';

  @override
  String get periodCustom => 'Pick dates';

  @override
  String get rpSales => 'Sales';

  @override
  String get rpSalesHelp => 'Bills, payment modes and returns, day by day';

  @override
  String get rpPurchases => 'Purchases';

  @override
  String get rpPurchasesHelp => 'Supplier bills and what you still owe';

  @override
  String get rpProfitLoss => 'Profit & loss';

  @override
  String get rpProfitLossHelp => 'Sales minus cost of goods and expenses';

  @override
  String get rpStockValue => 'Stock value';

  @override
  String get rpStockValueHelp =>
      'What your stock is worth at cost and at sale price';

  @override
  String get rpItemWise => 'Item-wise sales';

  @override
  String get rpItemWiseHelp =>
      'What sold, how much, and the profit on each item';

  @override
  String get rpCustomerWise => 'Customer-wise sales';

  @override
  String get rpCustomerWiseHelp => 'Sales, payments and dues per customer';

  @override
  String get rpDayBook => 'Day book';

  @override
  String get rpDayBookHelp =>
      'Every sale, payment, purchase and expense in order, with cash in and out';

  @override
  String get rpGstReturns => 'GST returns';

  @override
  String get rpGstHelp => 'Monthly GSTR-1 style Excel for your CA';

  @override
  String get rpBills => 'Bills';

  @override
  String get rpSalesAmount => 'Sales';

  @override
  String get rpDiscounts => 'Discounts given';

  @override
  String get rpGstCollected => 'GST collected';

  @override
  String get rpReturns => 'Returns';

  @override
  String get rpNetSales => 'Net sales';

  @override
  String get rpAverageBill => 'Average bill';

  @override
  String get rpByDay => 'By day';

  @override
  String get rpByMode => 'By payment mode';

  @override
  String get rpDate => 'Date';

  @override
  String get rpTotal => 'Total';

  @override
  String get rpMode => 'Payment';

  @override
  String get rpAmount => 'Amount';

  @override
  String rpCancelledNote(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cancelled bills are not counted',
      one: '1 cancelled bill is not counted',
    );
    return '$_temp0';
  }

  @override
  String get rpPurchaseCount => 'Purchases';

  @override
  String get rpTaxable => 'Before GST';

  @override
  String get rpGst => 'GST';

  @override
  String get rpOwed => 'Still owed';

  @override
  String get rpSupplier => 'Supplier';

  @override
  String get rpInvoiceNo => 'Invoice no.';

  @override
  String get rpItems => 'Items';

  @override
  String get rpDue => 'Due';

  @override
  String get rpPurchaseList => 'Purchase bills';

  @override
  String get rpBySupplier => 'By supplier';

  @override
  String get rpNoSupplier => 'No supplier';

  @override
  String get rpSalesExGst => 'Sales (without GST)';

  @override
  String get rpCogs => 'Cost of goods sold';

  @override
  String get rpGrossProfit => 'Gross profit';

  @override
  String get rpExpenses => 'Expenses';

  @override
  String get rpNetProfit => 'Net profit';

  @override
  String get rpExpensesByCategory => 'Expenses by category';

  @override
  String get rpCategory => 'Category';

  @override
  String get rpCount => 'Entries';

  @override
  String rpNoCostNote(String amount) {
    return '$amount of sales are items without a cost price, so their profit isn\'t counted. Add cost prices (or enter purchases) to include them.';
  }

  @override
  String get rpItem => 'Item';

  @override
  String get rpStock => 'Stock';

  @override
  String get rpUnit => 'Unit';

  @override
  String get rpCostPrice => 'Cost price';

  @override
  String get rpValueAtCost => 'Value at cost';

  @override
  String get rpSalePrice => 'Sale price';

  @override
  String get rpValueAtSale => 'Value at sale price';

  @override
  String get rpItemsInStock => 'Items in stock';

  @override
  String rpMissingCost(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items in stock have no cost price',
      one: '1 item in stock has no cost price',
    );
    return '$_temp0';
  }

  @override
  String get rpStockAsOf =>
      'Stock as of now. Only items with stock tracking are included.';

  @override
  String get rpQtySold => 'Quantity sold';

  @override
  String get rpProfit => 'Profit';

  @override
  String get rpItemsSold => 'Items sold';

  @override
  String get rpCustomer => 'Customer';

  @override
  String get rpCustomers => 'Customers';

  @override
  String get rpReceived => 'Received';

  @override
  String get rpBalance => 'Due now';

  @override
  String get rpWalkIn => 'Walk-in customers';

  @override
  String get rpTime => 'Time';

  @override
  String get rpEntry => 'Entry';

  @override
  String get rpRef => 'Ref.';

  @override
  String get rpParty => 'Party / note';

  @override
  String get rpIn => 'Money in';

  @override
  String get rpOut => 'Money out';

  @override
  String get rpNet => 'Net';

  @override
  String get rpCashNet => 'Cash (net)';

  @override
  String get rpUpiNet => 'UPI (net)';

  @override
  String get rpCardNet => 'Card (net)';

  @override
  String get rpEntrySale => 'Sale';

  @override
  String get rpEntryCreditSale => 'Sale on credit';

  @override
  String get rpEntryReceipt => 'Payment received';

  @override
  String get rpEntryReturn => 'Return';

  @override
  String get rpEntryPurchase => 'Purchase';

  @override
  String get rpEntrySupplierPayment => 'Paid supplier';

  @override
  String get rpEntryExpense => 'Expense';

  @override
  String get rpSummary => 'Summary';

  @override
  String get rpValue => 'Value';

  @override
  String get rpAmountsIn => 'Amounts in rupees';

  @override
  String get rpGenerated => 'Generated';

  @override
  String get rpExportPdf => 'Share as PDF';

  @override
  String get rpExportExcel => 'Share as Excel';

  @override
  String get rpEmpty => 'Nothing in this period';

  @override
  String get rpLoadFailed => 'Couldn\'t load the report. Please try again.';

  @override
  String rpMoreRows(int shown, int total) {
    return 'Showing $shown of $total rows. Export to see all.';
  }

  @override
  String rpShareText(String report, String period, String shop) {
    return '$report · $period · $shop';
  }

  @override
  String get homeTopItems => 'Top items · last 7 days';

  @override
  String get backupTitle => 'Backup & restore';

  @override
  String get settingsBackupSubtitle =>
      'Save all your data to Google Drive or a file';

  @override
  String get backupWhy =>
      'Your bills, items and khata live on this phone. The app backs them up by itself every night at 10:30 pm (or when you next open it, if the phone was off).';

  @override
  String get backupNever => 'No backup yet';

  @override
  String backupLast(String when) {
    return 'Last backup: $when';
  }

  @override
  String get backupNow => 'Back up now';

  @override
  String get backupHowTo =>
      'Makes a backup now and opens the share sheet: choose Drive to keep it in your Google account, or send it to yourself on WhatsApp.';

  @override
  String get backupShareText => 'Shop app backup';

  @override
  String get backupDone => 'Backup ready';

  @override
  String get backupFailed => 'Couldn\'t make the backup. Please try again.';

  @override
  String get restoreFromFile => 'Restore from a backup file';

  @override
  String get restoreHelp =>
      'For a new or reset phone: pick a backup file (from Drive, Downloads or WhatsApp). Everything on this phone is replaced by what is in the backup.';

  @override
  String get restoreInvalid => 'That file isn\'t a backup from this app';

  @override
  String get restoreConfirmTitle => 'Replace all data on this phone?';

  @override
  String restoreConfirmBody(String shop, String date, int bills, int items) {
    return 'Backup of $shop from $date: $bills bills, $items items. Everything on this phone now will be replaced. This can\'t be undone.';
  }

  @override
  String get restoreConfirm => 'Restore';

  @override
  String get restoreTooNew =>
      'This backup is from a newer version of the app. Update the app, then restore.';

  @override
  String get restoreFailed => 'Couldn\'t restore. Your data wasn\'t changed.';

  @override
  String get restoreDone => 'Restored. Close and reopen the app.';

  @override
  String get backupReminderNever =>
      'Your backups are only on this phone. Tap to save one to Google Drive.';

  @override
  String backupReminderOld(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'No backup sent to Drive for $days days. Tap to send one.',
    );
    return '$_temp0';
  }

  @override
  String printErrFailedDetail(String detail) {
    return 'Couldn\'t reach the printer. Check it\'s on, nearby, and not connected to another phone or app. ($detail)';
  }

  @override
  String get tplTitle => 'Bill template';

  @override
  String get tplSubtitle => 'Logo, GSTIN, payment QR and what is printed';

  @override
  String get tplPreview => 'Preview';

  @override
  String get tplPrintSample => 'Print a sample';

  @override
  String get tplHeader => 'Top of the bill';

  @override
  String get tplLogo => 'Shop logo';

  @override
  String get tplLogoNone => 'No logo yet. Add one in the shop profile.';

  @override
  String get tplEditShop => 'Add logo in shop profile';

  @override
  String get tplLogoSize => 'Logo size';

  @override
  String get tplShopName => 'Shop name';

  @override
  String get tplPhone => 'Mobile number';

  @override
  String get tplAddress => 'Address';

  @override
  String get tplAddressLabel => 'Text before the address';

  @override
  String get tplGstin => 'GSTIN';

  @override
  String get tplGstinNone => 'No GSTIN yet. Add it in the shop profile.';

  @override
  String get tplHeaderNote => 'Extra line under the address';

  @override
  String get tplHeaderNoteHint => 'e.g. No exchange without bill';

  @override
  String get tplDetails => 'Bill details and items';

  @override
  String get tplBillNo => 'Bill number';

  @override
  String get tplCustomer => 'Customer name and mobile';

  @override
  String get tplRate => 'Rate column';

  @override
  String get tplTotalQty => 'Total quantity';

  @override
  String get tplBigTotal => 'Large TOTAL';

  @override
  String get tplGstSummary => 'GST breakup (on GST bills)';

  @override
  String get tplQr => 'Payment QR';

  @override
  String get tplQrHelp =>
      'The QR carries this bill\'s amount (or what is still due on credit), so the customer pays exactly that with any UPI app.';

  @override
  String get tplQrOff => 'Off';

  @override
  String get tplQrUpi => 'UPI & credit';

  @override
  String get tplQrAll => 'All bills';

  @override
  String get tplQrNeedsUpi => 'Add your UPI ID to print the QR';

  @override
  String get tplQrCaption => 'Text under the QR';

  @override
  String get tplFooter => 'Bottom of the bill';

  @override
  String get tplFooterHint => 'Thank-you note, return policy…';

  @override
  String get lpTitle => 'Label printer';

  @override
  String get lpPrinter => 'Printer';

  @override
  String get lpUseBillPrinter => 'Same as the bill printer';

  @override
  String get lpUseBillPrinterHelp => 'Plain text labels on the receipt roll';

  @override
  String get lpLanguage => 'Printer language';

  @override
  String get lpLanguageHelp =>
      'Posiflow for the PSF-20 and other Caysn label printers (the way the Shreyans app prints). ESC/POS or TSPL only for other printers.';

  @override
  String get lpSize => 'Label size';

  @override
  String get lpWidth => 'Width';

  @override
  String get lpHeight => 'Height';

  @override
  String get lpGap => 'Gap';

  @override
  String get lpContent => 'On the label';

  @override
  String get lpShowMrp => 'MRP (when higher than the price)';

  @override
  String get lpTest => 'Test label';

  @override
  String get keyboardHint =>
      'The barcode scanner is hiding the typing keyboard. Turn on \"Use on-screen keyboard\".';

  @override
  String get keyboardHintFix => 'Turn on';

  @override
  String get lpCheck => 'Alignment test (1 label)';

  @override
  String get lpCheckSent =>
      'Sent. Check where the ruler starts and if it runs onto the next label.';

  @override
  String get lpLeft => 'Left margin';

  @override
  String get lpLeftHelp => 'Raise it if the left edge of the label is cut off.';

  @override
  String get errPercentInvalid => 'Enter a percentage from 0 to 100';

  @override
  String get errDiscountTooBig => 'More than the amount it applies to';

  @override
  String checkoutDiscountIs(String amount) {
    return '= $amount off';
  }

  @override
  String get checkoutPhoneForWhatsApp => 'For the WhatsApp bill';

  @override
  String get billWhatsApp => 'WhatsApp';

  @override
  String get whatsappMissing => 'WhatsApp isn\'t installed. Use Share instead.';

  @override
  String get backupAutoInfo =>
      'Saved on this phone in Downloads › ShopBackups (the last 14 days). That copy is lost if the phone is lost, so use \"Back up now\" now and then to put one on Google Drive.';

  @override
  String get cloudTitle => 'Account & sync';

  @override
  String get cloudSubtitle => 'Sign in to use the shop on more than one phone';

  @override
  String get cloudWhy =>
      'Sign in with Google to use this shop on more phones. Each phone keeps working without internet and sends its bills when it is back online. You can keep using the app without signing in.';

  @override
  String get cloudSignInGoogle => 'Sign in with Google';

  @override
  String get cloudNotInBuild =>
      'Sign-in is not available in this version of the app.';

  @override
  String get cloudNoShopYet => 'Put this shop in the cloud';

  @override
  String get cloudPickShop => 'Your shops';

  @override
  String get cloudUseHere => 'Use on this phone';

  @override
  String cloudCreateShop(String name) {
    return 'Create \"$name\" in the cloud';
  }

  @override
  String cloudPhoneSeries(String series) {
    return 'This phone\'s bills are numbered INV-$series/…';
  }

  @override
  String get cloudSyncHelp =>
      'Bills, items, stock and customers are shared with the shop\'s other phones whenever there is internet. Each phone keeps working without it.';

  @override
  String get cloudSyncing => 'Syncing…';

  @override
  String cloudSyncedAt(String time) {
    return 'Synced at $time';
  }

  @override
  String get cloudSyncNever => 'Not synced yet';

  @override
  String cloudSyncPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes waiting to go up',
      one: '1 change waiting to go up',
      zero: 'Everything is in the cloud',
    );
    return '$_temp0';
  }

  @override
  String get cloudSyncError =>
      'Couldn\'t sync (no internet?). It will try again.';

  @override
  String get cloudSyncNow => 'Sync now';

  @override
  String get setupJoinTitle => 'Already using this app on another phone?';

  @override
  String get setupJoinBody =>
      'Sign in with the shop\'s Google account to get its items, customers and bills here.';

  @override
  String get setupJoinButton => 'Sign in and join';

  @override
  String get cloudSignOut => 'Sign out';

  @override
  String get cloudSignOutTitle => 'Sign out on this phone?';

  @override
  String get cloudSignOutBody =>
      'Your bills and items stay on this phone. Sign in again to reconnect it to the shop.';

  @override
  String cloudFailed(String error) {
    return 'Something went wrong: $error';
  }

  @override
  String get lpNote => 'Lines printed on every label';

  @override
  String get lpNoteHint => 'e.g. Dry wash only';
}
