# Store assets (Google Play)

Everything here is photographed or filmed from the real game, in seven
languages (`en, tr, es, de, fr, it, pt`). Nothing is drawn by hand, so the store
never shows a screen the player will not find.

| Asset | Files | Size |
|---|---|---|
| Icon | `play_icon_512.png` | 512x512 |
| Feature graphic | `feature_graphic_<lang>.png` | 1024x500 |
| Phone | `screenshots/phone/<lang>/` | 1080x1920 |
| 7-inch tablet | `screenshots/tablet_7/<lang>/` | 1080x1920 |
| 10-inch tablet | `screenshots/tablet_10/<lang>/` | 1440x2560 (Play takes only 9:16 or 16:9) |
| Chromebook | `screenshots/chromebook/<lang>/` | 1920x1080 |
| Texts | `../docs/STORE_LISTING.md` | |

Order per set: puzzle, quote, books, home, hints, evening, streak. Each picture is
bound in the cloth of one of the game's own packs (`lib/ui/theme/book_style.dart`).

## Making them again

```sh
# Screenshots: one language and one device per run (phone, tablet_7, tablet_10,
# chromebook). Writes PNG; the committed files are JPEG, quality 88.
STORE_LANG=en STORE_DEVICE=phone flutter test test/preview/store_shots_test.dart --tags preview

# Feature graphics and the site's share image
STORE_DEVICE=banner flutter test test/preview/store_shots_test.dart --tags preview

# Screens and share images of the website
STORE_LANG=en STORE_DEVICE=site STORE_OUT=/tmp/site flutter test test/preview/store_shots_test.dart --tags preview
python3 tool/site/build_site.py --screens /tmp/site

# Promo film, 21 seconds, 1920x1080, with the game's own music and sounds
STORE_LANG=en STORE_DEVICE=video STORE_OUT=/tmp/film \
  flutter test test/preview/store_shots_test.dart --tags preview
python3 tool/make_promo_video.py /tmp/film en promo_en.mp4

# Icons
python3 tool/generate_icons.py
```

Headlines, quotes and taglines live at the top of `store_shots_test.dart`. These
tests carry the `preview` tag and are left out of CI.

Leave the Android XR and Google Play Games on PC slots empty: they are for
dedicated versions the game does not have.
