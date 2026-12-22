# Street View Compare

Two Street Views of the same spot, each held on its own date. 
- **Online, phone or computer:** https://talbotsch.github.io/streetview-compare/
- **On this PC:** double-click `Street View Compare.cmd`. The small minimised window is the local server; close it when finished.


## Use
- Paste a Google Maps link (the long one from the address bar), coordinates or an address. A Street View link also brings its direction and zoom.
- Pick a date on each side, or step with the arrows. "Latest" always follows the newest capture.
- Walk, turn or zoom on either side and the other follows. Each side keeps its date; where that month was not shot, it shows the nearest one and says so.
- The camera car was never in exactly the same place twice. To line up a building: Views unlocked, nudge one side, lock again. "Match right to left" removes the nudge.
- The address bar holds the place, view and dates, so a bookmark brings the comparison back.

## API key (one time)
Without a key Google inverts the colours and adds a watermark, and address search is off.
1. In console.cloud.google.com, make a project and turn on billing.
2. Enable **Maps JavaScript API**, and **Geocoding API** for address search.
3. Credentials > Create credentials > API key. Restrict it to the websites `http://localhost:8765/*` and `https://talbotsch.github.io/*`, and to those two APIs.
4. Click **Add API key** in the page and paste it. It stays in that browser only, so each device needs it pasted once. Never put it in these files: the repo is public.

Google's price list (checked 2026-12-22): 5,000 free Dynamic Street View uses a month, then $14 per 1,000. Each opening makes two views. A daily quota limit in the console guards against surprises.

## Inside
- All of it is `index.html`. The dates come from the `time` list on `StreetViewService.getPanorama`, which Google does not document and could remove.
- Old captures list fewer dates than new ones, so the page merges both lists.
