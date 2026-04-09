# Spreadsheet Task Guide

## 1) Bring `created_at` from `ticket` into `feedbacks`

Assume:
- `ticket` sheet columns: `ticket_id`, `created_at`, `closed_at`, `outlet_id`, `cms_id`
- `feedbacks` sheet columns: `cms_id`, `feedback_at`, `feedback_rating`, `ticket_created_at`

Use this formula in `feedbacks!D2` and fill down:

```excel
=INDEX(ticket!$B:$B, MATCH(A2, ticket!$E:$E, 0))
```

If you prefer an exact-match lookup with a modern function, `XLOOKUP` also works:

```excel
=XLOOKUP(A2, ticket!$E:$E, ticket!$B:$B, "")
```

## 2) Count tickets created and closed on the same day

Add a helper column in `ticket` named `Same Day?`:

```excel
=INT(B2)=INT(C2)
```

If you want a text result:

```excel
=IF(INT(B2)=INT(C2), "Yes", "No")
```

Then count per outlet with `COUNTIFS`:

```excel
=COUNTIFS(ticket!$D:$D, A2, ticket!$F:$F, TRUE)
```

## 3) Count tickets created and closed in the same hour

Add a helper column in `ticket` named `Same Hour?`:

```excel
=HOUR(B2)=HOUR(C2)
```

Or with `IF`:

```excel
=IF(HOUR(B2)=HOUR(C2), "Yes", "No")
```

Count per outlet:

```excel
=COUNTIFS(ticket!$D:$D, A2, ticket!$G:$G, TRUE)
```

## 4) Recommended sheet layout

- Sheet 1: `ticket`
- Sheet 2: `feedbacks`
- Optional helper columns in `ticket`:
  - `Same Day?`
  - `Same Hour?`

## 5) Notes

- Ensure `created_at` and `closed_at` are stored as real Excel datetime values, not plain text.
- Format helper columns as Boolean or custom labels for easier review.
