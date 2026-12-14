# Which Number Broke?

A physics investigation for one journey. Open index.html in a browser. The page works offline with no installation, account or saved data.

## Try it

1. Read the cycling question. At 5 m/s for 900 s the cyclist covers 4500 m. The question says 6000 m.
2. Compare the three possible changes. Each keeps two values fixed.
3. Select Timer. A separate timer showing 15 minutes leaves distance and speed in doubt.
4. Select Speed log. This replaces the previous clue. An independent average of 24 km/h leaves just the speed change.
5. Choose Distance, enter 5000, select m and click Compare reading. No single correction fits.
6. Replace the question with “A runner covers 100 m in 20 s at 5 m/s.” Click Check the numbers.

## Method and limits

The parser looks for one positive decimal with a unit for each quantity. Use mm, cm, m, km for distance, m/s, km/h or mph for speed and s, min or h for time. Common English spellings also work. Each input must be between 0.000001 and 1000000000. Avoid extra numbers, fractions, ranges and compound durations.

The page converts to metres and seconds and compares d with vt. Corrections are vt, d/v and d/t in the original units. Each candidate must agree with the separate reading on its measured quantity. The relative tolerance is 0.0000000001 for numerical precision. Display values are rounded to ten significant figures.

The parser cannot check the meaning of a sentence, recognise every malformed expression or verify the source. Use average speed over one trip. Real instrument uncertainty, multiple errors and several journeys are outside scope. Sample clues are generated examples. Only use a reading as evidence if it was obtained independently.

## Verification

Run `swift qa/check.swift` from this folder on macOS with Swift and WebKit. An isolated WKWebView passed 23 checks covering ambiguity, all three corrections, independent evidence, conversions, reset and invalid inputs. A separate interaction at 375 pixels verified two possible changes and no horizontal overflow. Screenshots are in qa/desktop.png, qa/evidence.png and qa/narrow.png. Other browser engines were not tested.

Codex assisted with design, implementation, tests and documentation. No AI runs in the page.
