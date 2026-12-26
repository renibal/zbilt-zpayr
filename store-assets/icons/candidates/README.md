# zpayr Icon Candidates

Generated with `dart run tool/generate_icon_candidates.dart`. Each source file is a 1024x1024 PNG and intentionally retains clear negative space for Android adaptive masks and iOS rounded-corner masking.

| File | Direction | Brand elements |
|---|---|---|
| `01-scan-transfer.png` | Closest to the current identity; premium and direct | Scan corners + instant-transfer arrow |
| `02-sepa-route.png` | Most explicit payment-flow symbol | Sender-to-recipient route + scan corners |
| `03-z-monogram.png` | Most distinctive at small sizes | z monogram + scan-corner reference |

None is active yet. To select one, copy it to `assets/icon/icon.png`, then run `dart run flutter_launcher_icons` to regenerate platform sizes and update `store-assets/icons/icon-1024.png` from the selected master.
