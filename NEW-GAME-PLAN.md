# New game plan: a cozy town-and-traffic game (successor to Little Lanes)

**Working title:** *Toytown Traffic* (placeholder, pick a final name below)
**Status:** planning · started 2026-12-01
**Relation to Little Lanes:** a separate game with its own name, GitHub repo and page. Little Lanes stays online as it is. Code, servers (Supabase) and systems can be reused, but the look, name and core loop are new.

---

## Name ideas (pick one, then check Play Store + domain)
| Name | Feel |
|---|---|
| Toytown Traffic | cozy, toy diorama, says what it is |
| Tiny Town Rush | energetic, rush hours |
| Little Errands | deliveries + characters |
| Hometown Roads | warm, family-friendly |
| Busy Blocks | toy blocks + busy streets |
| Pocket Town | small, phone-friendly |

Checklist for the final name: not used on Google Play, `.com` / `.app` free if wanted later, no "Mini" / "Motorway" / "Metro" words.

---

## 1. A different core idea
- **You build a town, not just roads.** Light city-building: place zones for homes, shops, parks and schools. Roads serve the town you design.
- **Deliveries instead of commuting.** Cars carry real things (mail, pizza, groceries, parcels) from shops to homes. Houses ask for specific items. The goal is "keep the town supplied".
- **Residents with needs.** Named little residents ("Grandma Rosa needs groceries"), with happy or grumpy faces on houses.
- **Day and night routines:**
  - morning school rush
  - lunch deliveries
  - evening home-time
  - night when shops close

  Each part of the day changes traffic.
- **Everyday background traffic** (friend's feedback, 2026-12-01). Not every car is a delivery: residents also leave home on their own.
  - **Errands with a reason:** visiting a friend, the doctor, the park, school pick-up, the gym. The car shows a small thought bubble icon.
  - **Just for fun:** a Sunday drive, an ice cream run, sightseeing. These cars wander a loop and come home.
  - This traffic isn't scored directly, but it uses the same roads, so a good road network still matters. It counts toward happiness when trips are quick.
  - It follows the day/night routine: more outings in the evening and on weekends, almost none at night.
- **Fewer trips overall than Little Lanes.** Each house sends out cars less often. Trips matter more one by one and the town feels calmer, closer to real life. Tune the background traffic and deliveries together so busy hours still feel busy.
- **Real-life traffic is the selling point.** Smart city lights, green waves and no car overlap (already built in Little Lanes). Optional crashes, emergency vehicles and road works. Pitch: *"the traffic game where cars actually behave."*

## 2. A different look
- **Toy diorama, fully committed:** wooden blocks, toy cars, a tabletop with soft shadows.
- **Tilted (isometric) camera** instead of straight top-down. This is the biggest visual difference.
- **Icons, not color-matching:** buildings and cars show icons (🍕 ✉️ 🛒 📦 ❤️) instead of "same-color house to same-color building".
- **Living neighborhoods:**
  - gardens, fences and trees
  - people walking and kids on bikes
  - weather, seasons and holiday decorations
- **Its own palette and font:** warm and cozy, not pastel-minimal.
- **Own logo and mascot:** a friendly little toy car character.

## 3. Different gameplay systems
- **A skill tree of upgrades** unlocked over a run (no "pick 1 of 2 each week").
- **Road types with personality:**
  - dirt road: cheap and slow
  - street
  - avenue: 2 lanes
  - boulevard: trees, nicer for happiness
- **Buses and trams** that pick up residents at stops. Bike lanes and footpaths.
- **Terrain you can shape:** dig tunnels, build ramps and raise bridges, each with a cost.
- **Town happiness score** instead of only trips completed. Noise, jams, green space and on-time deliveries all count.
- **No sudden game over by default.** Overflowing places lower happiness and the town shrinks. A separate Hardcore mode keeps the classic fail.

## 4. Modes nobody else has
- **Duels and co-op multiplayer.** Reuse the Little Lanes systems.
- **Story campaign:** help a small town grow into a city across chapters with characters.
- **Puzzle levels:** hand-made "fix this jam using only 3 pieces" challenges.
- **Events:** floods, parades, sports games, snowstorms.
- **Events mode (disasters and repair):** a separate mode where nature strikes and you rebuild.
  - **Disasters:** earthquakes crack roads and topple a few houses, a tsunami floods the coast and washes out shore roads and bridges, a storm knocks down trees onto roads, and a landslide blocks hill roads.
  - **Warnings first:** a short warning (sirens, the ground shaking, the sea pulling back) so players can react. The screen shakes, with haptic rumble.
  - **Damage:** broken road tiles block cars, damaged homes stop wanting deliveries, and residents get worried faces.
  - **Coins:** you earn coins from every completed trip.
  - **Repairs:** tap a broken tile or home to repair it, which costs coins and takes a short time. Some damage can't be repaired. Roads can be rebuilt with road tiles; homes are rebuilt with coins.
  - **Goal:** survive N events and keep happiness up. The score is deliveries plus how fast the town recovers.
  - **Kid-friendly:** gentle and toy-like, with no injuries shown. Residents wait safely in a "shelter" icon and return when repaired.
  - **More disasters and events** (each with its own warning sign, effect and fix):
    - **Flood / heavy rain:** low roads go under water for a while, and dirt roads turn to mud (slow). Fix it by building raised roads or waiting for the water to drain.
    - **Blizzard:** snow covers roads. Snowplows clear the main roads; side roads stay slow until cleared with coins.
    - **Heatwave:** shops get busier (ice cream!), and asphalt road works pop up and close tiles for a while.
    - **Tornado:** a moving path across the map that knocks roads and trees aside. You can see where it's heading and re-route early.
    - **Volcano (Plus):** ash slows cars, and a lava flow cuts one road for good. Build a bridge over it.
    - **Wildfire:** trees burn near houses. Fire trucks need a clear road; boulevard trees can catch fire.
    - **Sinkhole:** one tile suddenly collapses. Repair it or build a bridge over it.
    - **Power outage:** traffic lights go dark and junctions become 4-way stops until fixed.
    - **Meteor shower (fun, rare):** small craters on empty land that turn into ponds or parks after repair.
    - **Kaiju parade (fun, Plus):** a giant toy dinosaur walks through town and steps on a few roads.
    - **Happy events, not just disasters:** a town festival (big rush of outings), a marathon (roads closed along a route), a parade, a sports final (stadium traffic), and a holiday market.
  - **Responders:** fire trucks, ambulances, repair crews and snowplows drive on your roads, so good road design speeds recovery.
  - **Preparation tools:** sea walls, raised roads, backup generators for lights and shelters. They cost coins and must be built before the event.
  - **Insurance meter:** keep happiness high before a disaster to get a small coin bonus for rebuilding.
  - **Plus:** the free tier gets earthquake, storm, flood and the happy events; Plus adds tsunami, landslide, volcano, blizzard, tornado, wildfire and kaiju.
- **Share your town:** share codes so friends can play your map.
- Daily and weekly puzzles, monthly themes and streaks (reuse from Little Lanes).

## 5. Different sound and feel
- Cozy acoustic or lo-fi music that grows with the town.
- Toy sounds: wooden clicks, little horns, birds, a town bell.
- Haptics on every build action (already in Little Lanes 3.3).

## 6. Naming and store presence
- Avoid "motorway", "mini", "metro", and "week" as the time unit. Use **days** and **seasons**.
- The store page leads with "your cozy town" and "real traffic". Never mention other games.
- New screenshots, feature graphic, trailer and mascot art.

---

## What carries over from Little Lanes (saves a lot of work)
- The traffic engine: no-overlap driving, junction booking and smart lights. It needs to be adapted to the tilted camera.
- Accounts, friends, kid-safe chat, duels, co-op and leaderboards (Supabase). Use a **new Supabase project**, or new tables, so the two games don't mix.
- PWA setup, update checker, Play Store (TWA) guide, privacy policy template and account deletion.

## Build phases (small rounds, to keep usage low)
1. **Setup:**
   - pick the name
   - new GitHub repo + Pages
   - copy the Little Lanes engine
   - rename everything
   - new Supabase project
2. **Look:** isometric toy-diorama renderer, new palette and font, mascot and icon.
3. **Core loop:** deliveries with icons, residents' needs, the happiness score, no game over by default.
4. **Day/night routines and road types.**
5. **Buses and trams; terrain shaping.**
6. **Story campaign chapters 1–3, plus puzzle levels.**
7. **Sound pack and music.**
8. **Multiplayer port, events, share codes.**
9. **Store assets, privacy policy, Play Store launch.**

## Open decisions
- Final name.
- Phone-first: portrait or landscape?
- Free + "Plus" like Little Lanes, or one-time purchase?
- Keep one shared account between both games, or keep them separate?
