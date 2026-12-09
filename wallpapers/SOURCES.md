# Wallpaper sources

Workflow: candidates go to `_inbox/<topic>/` (gitignored, with a `manifest.jsonl`
listing source, license and popularity per file). Move picks to `<Collection>/`.
Target: landscape, ≥ ~3800 px wide (5K panel is 5120×2880).

## SpaceX

| Source | How to get originals | Popularity | License |
|---|---|---|---|
| SpaceX Flickr (`130608600@N05`) | REST API with the public site key embedded in the photostream HTML (`root.YUI_config.flickr.api.site_key`): `flickr.people.getPhotos&extras=url_o,o_dims,views,count_faves` | faves/views | CC BY-NC 2.0. Stopped Apr 2023; mostly ≤ 3840 px after 2019 |
| spacex.com | Strapi JSON: `content.spacex.com/api/spacex-website/{launches-page-tiles,missions/<slug>,updates}` — original `url` + `width`/`height` | none | unstated. `updates` has up to 12K originals |
| @SpaceX on X | Post IDs from Wayback CDX (`web.archive.org/cdx/search/cdx?url=x.com/SpaceX/status/&matchType=prefix&fl=original&collapse=urlkey`), resolve via `api.fxtwitter.com/SpaceX/status/<id>`, download `pbs.twimg.com/media/<id>?format=jpg&name=orig` | likes/reposts in fxtwitter JSON | unstated. Max 4096 px. Only source for catches/reentry post-2023 |
| NASA | `images-api.nasa.gov/search?q=…&media_type=image`; `~orig` from `images-assets.nasa.gov/image/<id>/collection.json` | — | public domain. Crew/Dragon, Falcon Heavy |
| Wikimedia Commons | API `generator=search` with `deepcat:"SpaceX Starship" filew:>4400`, `prop=imageinfo&iiprop=url\|size\|extmetadata` | featured status | PD / CC. Mirrors Space Force (Vandenberg) photos |
| Supercluster | "In Photos" articles, images up to ~7000 px (Tom Cross, Pauline Acalin) | — | all rights reserved; personal use only |
| Flickr hobbyists | Jurvetson, Peter Thoeny, pictcorrect, horizon_productions: downloads enabled | faves | CC BY / BY-NC-SA / CC0 |
| Photographers' X posts | fxtwitter search `from:<user> filter:images min_faves:N` | likes | all rights reserved |

Buy-only (worth paying for): Andrew McCarthy (cosmicbackground.io, $20 desktop
wallpaper bundle; Flight 5 launch-to-catch composite), John Kraus
(johnkrausphotos.com), Trevor Mahlmann (tmahlmann.com), Ben Cooper
(launchphotography.com), Jack Beyer / Nic Ansuini (shop.nasaspaceflight.com).
NSF, Starship Gazer, RGV Aerial and We Report Space watermark their free posts.
