# What the website can read from the bill app's cloud

The bill app keeps every shared record in the Supabase table `sync_rows`
(see `supabase/migrations/0002_sync_rows.sql`): one row per record with
`tbl`, `row_id` (the record's id, shared by all phones) and `data` (its
columns as JSON). Records are never deleted; hidden ones have
`is_active = 0`.

General rules:

- Booleans are integers `0` / `1`.
- Dates are integers: Unix seconds.
- A link to another record holds that record's `row_id` (a text uid).
- Keys are only ever added, never renamed or removed. Items saved before
  a key existed don't have it: treat a missing key as `null` (or `0`).

Key names are the phone's column names, unchanged: a link keeps its
column's name (`item_id`, `category_id`, `parent_id`) and holds the
other record's uid; there are no `*_uid` or `qty` keys.

When an item first goes up from a phone at v12 or later, it carries every
v10–v12 key, so `show_on_website` is then `0` unless the user switched it
on. Upgrading doesn't re-send anything: an item goes up again only when it
is added or edited (stock changes don't re-send it). A phone still on an
older build sends items without these keys, and its copy replaces the
whole `data`, so upgrade every phone together.

## `tbl = 'items'` (products)

Existing keys include `name`, `sale_price_paise`, `mrp_paise`,
`is_active`, `track_stock`, `low_stock_milli`, `category_id`.

Added in database v10 / v11:

| key | type | meaning |
|---|---|---|
| `colours` | JSON **string** or null | `"[{\"name\":\"Plum\",\"hex\":\"#6b3f6e\"},{\"name\":\"Multicolour\"}]"`; `hex` optional, lowercase `#rrggbb` |
| `fabric` | string or null | e.g. "Rayon" |
| `care` | string or null | e.g. "Dry wash only" |
| `description` | string or null | |
| `pattern` | string or null | print / pattern, free text, e.g. "Floral block print, half sleeves" (v11) |
| `show_on_website` | 0 / 1 | listed on the website |

Added in database v12:

| key | type | meaning |
|---|---|---|
| `size_range` | string or null | sizes in words, e.g. "S – XXL", "S – XXXL", "Free size" |
| `photos` | JSON **string** or null | `"[{\"url\":\"https://…/storage/v1/object/public/item-photos/<shop>/<name>.jpg\",\"path\":\"<shop>/<name>.jpg\"}]"`, cover first |

`url` is a public link (bucket `item-photos`, see
`supabase/migrations/0003_item_photos.sql`); photos are JPEGs of at most
1600 px on the long side. `image_path` and `pending_photos` stay on the
phone.

**Current plan (Nov 2026):** the shop shows the colours available
(`colours`) and the size range in words (`size_range`), not stock per
colour or size. Versions (`item_sizes`) are kept in the format below but
the app no longer offers them, so treat a product as one stock.

## `tbl = 'item_sizes'` (versions: colour and/or size)

Each row is one version of a product: a colour, a size, or both.

| key | type | meaning |
|---|---|---|
| `item_id` | uid string | the product's `row_id` |
| `colour` | string or null | null for a size-only version (v11) |
| `colour_hex` | string or null | lowercase `#rrggbb` (v11) |
| `size` | string | `''` for a colour-only version |
| `position` | int | display order, ascending |
| `sale_price_paise` | int or null | null: the product's `sale_price_paise` |
| `barcode` | string or null | |
| `is_active` | 0 / 1 | 0: removed, hide it |
| `created_at` | int | Unix seconds |

A version always has a colour, a non-empty size, or both. Its stock is
not stored here (see below). A product with no active versions is
"free size".

## Stock

`tbl = 'stock_movements'` rows are only ever added. Keys include
`item_id`, `size_id` (the version's `row_id`, or null), `quantity_milli`.

- A version's stock = SUM(`quantity_milli`) where `size_id` is its
  `row_id`, divided by 1000 for pieces.
- A product's total stock = SUM(`quantity_milli`) over its `item_id`.

The format is checked by the test "sizes, their stock and the website
details reach the other phone" in `test/features/cloud/sync_engine_test.dart`.
