# App UI Spec — Dating App (from screen recording)

This is a **Tinder/Bumble-style dating app**. Below is a full breakdown of every screen, component, color, animation, and interaction visible in the video, so you can rebuild it in Flutter. Screenshots referenced (01–13) are in the `screenshots/` folder next to this file.

---

## 1. Global Layout / Chrome

- **Status bar**: standard iOS style, black text on light background (Home) and white text on dark image background (profile card area).
- **Background color** (app canvas, non-card areas): warm off-white / blush beige, approx `#F1E9E3` – `#F3ECE7`.
- **Primary accent color**: a deep pink / rose red, approx `#E23368` – `#E8407A` (used for buttons, active nav icon, progress bars, badges).
- **Secondary accent**: gold/amber `#F0A93A` for "coins/balance" and streak elements.
- **Card corner radius**: large, ~24–28px, consistently rounded on all cards, sheets, and the phone-like container.
- **Font**: rounded sans-serif, similar to **SF Pro Rounded / Poppins / Nunito** — headings are bold/700, body text regular/500. Numbers (age, stats) are bold and slightly larger.
- **Bottom Navigation Bar** (persistent, 5 items): `Home | Date Now | Admirers | Chat | Events`
  - Icons: house, clock/play (date now), heart (admirers), chat-bubble (chat), calendar (events).
  - Active tab: icon + label in accent pink/red, inactive: gray.
  - Small red dot badges appear on nav icons when there's unread content.

---

## 2. Home Screen — Swipe Card Stack (Screenshot 01)

**Top App Bar (fixed):**
- Left: Hamburger menu icon (circle button, white bg, subtle shadow).
- Center-left pill: "● Daily 25" — pink dot + streak/credit counter in a rounded pill (white bg, pink border/text).
- Center-right icon row: lightning bolt icon (boost), a "sliders/filter" icon, and a bell/notification icon with a small red badge dot (unread count).
- All icons are circular white buttons with soft drop shadow, ~40px diameter.

**Card Stack (main content):**
- A stack of profile cards, each nearly full-width/full-height of the visible area, rounded corners (~28px), with a subtle **peek of the next card** behind/beside it (slightly scaled down, visible at the edges) — creates a "deck of cards" depth effect.
- Each card:
  - Full-bleed photo background.
  - Top-left: circular white "reset/rewind" icon button (↺).
  - Top-right: circular white "more options" icon (⋮ vertical dots).
  - **Gradient overlay** at bottom of image (transparent → black) so text stays legible over photo.
  - **Info chips row** (pill badges) directly on the photo, just above name: e.g. `🔵 74% Match`, `🟢 98% Trust`, `🟠 ~5m Reply` — semi-transparent dark/blurred pill backgrounds, colored dot + white text.
  - **Name + age**: large bold white text, e.g. "Shraddha 21", plus a small pink verified checkmark badge.
  - **Meta rows** below name (icon + text, white/light gray): 📍 location + distance ("Pune · 7 km away"), 💼 occupation + height ("Fashion Designer · 5'4""), ❤️ relationship goal ("Serious relationship").
  - **Floating action button**: circular pink/red rose icon button, bottom-right, overlapping the card edge (partially on image, partially below) — used to send a rose/like.
- **Swipe/gesture animation**:
  - Dragging the card left/right rotates it slightly (tilt proportional to drag distance) and translates it off-screen.
  - A stamp label appears rotated ~20° in the corner as you drag: green **"LIKE"** outlined stamp top-right when dragging right; (implied a red **"NOPE"** stamp top-left when dragging left, standard Tinder pattern).
  - As the top card flies off, the next card scales up from behind (spring/ease-out animation) to become the new top card.
  - This is the **primary interaction** — replicate with a `Draggable`/`GestureDetector` + `AnimatedContainer`/`Transform.rotate` card-stack widget (many open-source Flutter "tinder_card_stack" packages implement this).

**Bottom Navigation**: as described in section 1, Home tab active/pink.

---

## 3. Profile Detail (Scroll-up from Home card) (Screenshots 03–06)

When the user drags the card **up** (or taps it), it **collapses to a smaller sticky card at the top** and reveals a **scrollable profile detail page** underneath — same pattern as Bumble/Hinge expanded profile.

- **Collapsed card header** (sticky/shrinks as you scroll): the same swipe card, now compact height, image + chips + name still visible, "more" and "reset" buttons remain.
- Below it, a **white/beige scrollable body** with sectioned cards:
  1. **Stat pills row**: `92% Match`, `98% Trust`, `~5m Replies` (rounded pill badges, colored dot + bold %).
  2. **"ABOUT"** section — small pink uppercase label/eyebrow, then a paragraph of bio text in dark gray, regular weight, ~15sp, comfortable line-height.
  3. A small circular pink pin/location icon floats at the right edge of some sections (looks like a "save/bookmark" quick action).
  4. **"THE BASICS"** card — white rounded card containing a **vertical list of rows**, each row = icon (left, pink/maroon line-icon) + label (left, gray) + value (right, bold black) + optional sub-value (right, small gray text below). Rows separated by thin dividers. Example rows: Age (with DOB below), Height (with cm), Lives in (with city/state below), Love language, Religion, Interested in.
  5. **"CAREER & AMBITION"** card — same row-list style: Education (with detail below), Work as (with sub-detail), Work style, Ambition level (bold uppercase value e.g. "HIGHLY DRIVEN"). Then a **"HER BIG DREAM"** sub-section with pink eyebrow label + paragraph text.
  6. A **full-width rounded photo** (secondary gallery image) between sections, ~portrait aspect ratio.
  7. More simple info rows outside cards (e.g. "🌙 Sleep — Night Owl") — icon left, label left, value right, on a plain white row with thin bottom divider.
  8. **"DATING GOAL"** — a full-width **colored (pink/rose) rounded card**, NOT white — with white text: small uppercase eyebrow "DATING GOAL", bold headline ("Long-term, marriage-open"), and a supporting sentence below. This stands out as a colored highlight card among the white cards.
  9. Another full-width rounded photo below.
  10. Repeating small pink circular "pin" quick-action floats near section edges throughout (likely a "react" or "save to memory" button).
- **Scroll behavior**: normal vertical scroll, sections reveal progressively; the collapsed card at top stays pinned/sticky while content scrolls beneath it (or scrolls away — confirm both are acceptable, but sticky-header pattern is what's shown).

---

## 4. Compliment / Like Bottom Sheet (Screenshots 07–09)

Triggered by tapping the rose FAB on a card. A **modal bottom sheet** slides up over a dimmed/blurred background (background image still faintly visible, screen darkened).

- **Sheet handle**: small gray rounded bar centered at top for drag-to-dismiss.
- **Header**: small gray uppercase eyebrow ("COMPLIMENTING"), then bold black title that changes based on context ("Prompt" / "About" — reflects which profile section triggered it).
- **Stats row**: three inline stat items with icons: `💬 3 comments`, `🌹 2 roses`, `🪙 5,258 balance` (coin balance).
- **Text input field**: rounded rectangle, light gray border, placeholder "Write a sweet compliment...", with a small pill button inside/right side: `💡 Try` (opens suggestion screen).
- **Selection chips row** below input: `🌹 Rose` (selected state = pink border + checkmark) and `🎁 Select Gift` (unselected, gray border) — these are toggle/selector chips.
- **Character counter**: bottom-right, small gray text, e.g. "51/140".
- **Bottom action row**: 
  - Small square outline "Like" button (heart icon outline + "Like" label, pink border) on the left.
  - Large pill **"Send Compliment"** button filling remaining width, pink, initially looks disabled/light pink (empty state) then becomes solid pink gradient with icon + text "Send 🌹 + 💬" once text is entered/rose selected (screenshot 09).
- **Animation**: sheet slides up from bottom with ease-out, background dims; sheet height auto-adjusts to content (not full screen).

### 4a. Compliment Ideas Sub-Screen (Screenshot 08)
Tapping "Try" navigates (push, slide-in from right or bottom-sheet-to-fullscreen) to a dedicated screen:
- **Header**: back chevron top-left (circular white button), centered speech-bubble icon illustration, bold title "Compliment Ideas", subtitle "pick one to make a great first impression". Background here has a soft pink-to-lavender gradient behind the icon.
- **Category filter chips** (horizontal scroll): `Sweet | Playful | Admiring | Flirty | Fir...(more)` — pill chips, active one filled pink with white text, inactive ones outlined/light gray with dark text.
- **Suggestion list**: vertical list of white rounded rectangle cards, each containing one compliment line of text (with occasional emoji), generous padding, subtle shadow. Tapping one presumably fills the text input and returns to the bottom sheet.

---

## 5. Chat / Conversation Screen (Screenshot 10)

Full screen (not a sheet) — opened from a match/notification.

- **Header**: back chevron, circular profile avatar with green "online" dot, name + "PLATINUM" badge pill (black bg, gold text) next to name, "● Online" status text below name in green. Right side: call icon, video-call icon, more-options (⋮) icon — all circular buttons.
- **Relationship Progress section**: uppercase gray label "RELATIONSHIP PROGRESS" + "LEVEL 5" (pink, right-aligned) with a horizontal gradient progress bar below (pink fill, light track), and a small milestone note: "🏅 Milestone Reached: Premium Badge Unlocked" in pink text.
- **Tab row**: pill-style segmented tabs — `🎁 Gifts 12` (active, filled pink), `💬 Compliments`, `🌹 Date Invites` (with count badges) — horizontally scrollable.
- **Date/venue card** (inline in chat, system-style card): rounded white card with shield icon + privacy note text, a map preview block (placeholder pink pin icon on light map bg) with venue name pill "📍 Blue Tokai", and two buttons: outlined "Get Directions" and filled pink "Add to Calendar".
- **Date divider**: centered small gray pill "TODAY".
- **System message**: small centered gray text ("You reacted to Aanya's About").
- **Chat bubbles**:
  - Sent (right-aligned): solid pink rounded bubble, white text, timestamp + double-check read receipt icon below-right, small circular avatar thumbnail at the very end.
  - A special **"Gift sent" card bubble**: white rounded card with rose icon thumbnail, bold "Rose" title, "🪙 10 coins" subtitle, italic quote text, and a gray "SENT" pill top-right.
- **Bottom input bar**: circular "+" attach button, image/gallery icon button, rounded pill text field "Message Aanya...", mic icon inside field, circular pink send button (arrow icon) at far right.

---

## 6. Messages List Screen (Screenshot 11)

Accessed via bottom nav "Chat" tab.

- **Header**: large bold "Messages" title left, settings/gear icon button (circular, white) right.
- **Search bar**: full-width rounded search input with magnifier icon, placeholder "Search matches or messages".
- **"NEW MATCHES" section**: uppercase pink eyebrow label + "See all →" link right-aligned. Horizontal scrollable row of circular avatars (with colored ring/border indicating match freshness), first-name label below each, small badge overlays on some avatars (e.g. "NEW" tag, a gift icon badge, a play-icon badge for video).
- **Filter chip row**: `All (active, filled black/dark pill) | Unread | Online | Nearby | Date...` horizontally scrollable pill filters.
- **Conversation list**: each row = circular avatar (with small green online-dot indicator) + name + bold match-% pill badge (pink bg) + timestamp (top-right, gray) + last message preview (gray, or pink+italic if "Typing…") + unread count red circle badge (top-right, if unread) + a **thin gradient progress bar** under the message preview showing "relationship/gift progress" with a trailing label like "🎁 Gift unlocked!" or "18/25 for Premium Rose 🌹" or "5/25 · Deadline 14h ⏰" — this progress bar + label pattern appears on every row and is a distinctive gamification element.

---

## 7. Notifications Screen (Screenshot 12)

Accessed via bell icon top-right of Home.

- **Header**: back chevron, bold "Notifications" title + small gray subtitle "9 new updates" below it, right-aligned pink "Mark all read" text link.
- **Filter chip row**: `All 56 (active, filled dark/black pill) | Likes & roses | Matches | Gifts | Dates...` horizontal scroll pills.
- **Date section header**: uppercase gray label "TODAY".
- **Notification cards**: white rounded cards, each with: circular avatar left (small colored badge overlay for type, e.g. pink rose icon, chat icon, calendar icon), bold name + regular description text ("sent you a Rose", "complimented your About", "It's a match with Aanya, 25"), italicized quoted snippet below when relevant, timestamp top-right, small pink unread dot top-right corner. Some cards include an inline **pink pill action button** at the bottom: "View profile", "Send a message", "Open chat".

---

## 8. Date Now Screen (Screenshot 13)

Accessed via bottom nav "Date Now" tab.

- **Header**: bold two-tone title "Date Now" (black + pink word), right-aligned pill button "📅 My Plans" with count badge "2".
- **Segmented tabs**: `Today (active, filled pink) | Tomorrow | Weekend` rounded pill buttons.
- **Big feature card** (nearly full-screen, portrait): full-bleed food/venue photo background, rounded corners.
  - Top-left overlay pill: green dot + "Live · Olive Bar, Mahalaxmi".
  - Below it: small dark pill "↑ 3.4 km away".
  - Bottom overlay (gradient scrim): row of small tag pills — "📅 TODAY" (pink filled), "🕗 8:30 PM" (dark), "👥 Dinner" (dark); a small flag/report icon top-right of this row.
  - Bold white title "Pasta & Honest Chats", subtitle "Foodie looking for a dinner buddy 🍝".
  - Stat row: "💗 88% match", "👤 Just 1", "💰 I'll pay" — small dark pill badges.
  - **Host info bar**: dark semi-transparent rounded strip containing small circular avatar, "Ananya, 25 ✓" bold + "she/her · Foodie" gray subtitle, right-aligned "Profile →" link.
- **Bottom action buttons**: two side-by-side pill buttons — outlined "✕ Skip" (white bg, dark border/text) and filled "📅 Request Date" (solid pink).

---

## 9. Interaction / Animation Summary

| Interaction | Behavior |
|---|---|
| Swipe card left/right | Tilt + translate + fade; LIKE/NOPE stamp fades in during drag; card behind scales up as top card leaves |
| Drag card up / tap card | Collapses to sticky mini-header, reveals scrollable full profile below |
| Tap rose FAB | Bottom sheet slides up (compliment/like sheet), background dims |
| Tap "Try" in sheet | Navigates to full-screen "Compliment Ideas" (push transition) |
| Tap chat row | Push to full-screen conversation |
| Bottom nav tap | Instant tab switch, active icon+label turn pink, small scale/bounce on icon possibly |
| Pull down on lists | Pull-to-refresh (required per spec) — standard Material/Cupertino refresh indicator, themed pink |
| Notification bell / unread badges | Small red dot, real-time-looking counts |

---

## 10. Suggested Flutter Implementation Notes

- **Card stack / swipe**: build a custom widget using `GestureDetector` + `AnimatedBuilder`/`Transform` (rotation + translation based on drag delta), or use a package like `flutter_card_swiper` / `swipe_cards` and re-skin it — but the exact "LIKE" stamp + peeking next card needs custom layering (`Stack` of 2–3 cards with `Positioned`/`Transform.scale`).
- **Collapsing sticky header + scroll body**: `NestedScrollView` with a `SliverPersistentHeader` (or `SliverAppBar` with `pinned: true` and a custom `flexibleSpace`) for the shrinking profile card, `SliverList`/`SliverToBoxAdapter` for the sections below.
- **Bottom sheet**: `showModalBottomSheet` with `isScrollControlled: true`, custom rounded top corners, `DraggableScrollableSheet` if you want drag-to-expand.
- **Progress bars** (chat list, relationship level): `LinearProgressIndicator` with custom `borderRadius` (clip with `ClipRRect`) and gradient via `ShaderMask` or a custom painter for the pink gradient fill.
- **Pill badges / chips**: reusable `StatusChip` widget (icon/dot + text, rounded `BoxDecoration`, configurable bg/fg color) — reused everywhere (match %, trust %, reply time, filters, tags).
- **Reusable "InfoRow" widget**: icon + label (left) + value/sub-value (right) — used identically across "The Basics", "Career & Ambition", chat header stats, notifications.
- **Theme**: define `ColorScheme` with primary = rose pink (`#E23368`), background = warm beige (`#F3ECE7`), surface = white, and a rounded `TextTheme` (Poppins/Nunito via `google_fonts` package) centrally in `ThemeData` so all screens match without repeating styles.
- **State management**: per the assignment, use **Bloc** — e.g. `HomeCubit` for the card stack + `randomuser.me` API fetch/loading/error/pagination state, separate `Bloc`/`Cubit` per feature (Chat, Notifications, DateNow) since only Home needs live API data.
- **API mapping** (`https://randomuser.me/api/?results=20`) → card fields:
  - `results[].picture.large` → profile photo
  - `results[].name.first` → name
  - `results[].dob.age` → age
  - `results[].location.city` / `.state` → location text
  - `results[].login.uuid` → unique id/key for list
  - Fields randomuser.me doesn't provide (match %, trust %, occupation, relationship goal, bio, etc.) — generate with fixed/mock/randomized placeholder logic since the API doesn't return them.

---

## Screenshots Reference

| File | Shows |
|---|---|
| 01_home_swipe_card.png | Home screen, top card, chips, nav bar |
| 02_swipe_like_gesture.png | Swipe-right drag with "LIKE" stamp + tilt |
| 03_profile_detail_scroll_top.png | Collapsed sticky card + About section start |
| 04_profile_the_basics.png | "The Basics" info card |
| 05_profile_career_ambition.png | "Career & Ambition" card + gallery photo |
| 06_profile_dating_goal.png | Colored "Dating Goal" highlight card |
| 07_compliment_bottomsheet.png | Compliment bottom sheet (empty state) |
| 08_compliment_ideas_screen.png | Compliment Ideas full screen w/ category chips |
| 09_compliment_about_sendbtn.png | Bottom sheet with text entered, active Send button |
| 10_chat_conversation_screen.png | Full chat/conversation screen |
| 11_messages_list_screen.png | Messages list w/ new matches + progress bars |
| 12_notifications_screen.png | Notifications screen w/ filter chips |
| 13_date_now_screen.png | Date Now feature card screen |

---

**Note on scope/timeline**: Given the 5-hour deadline, this is a large amount of custom UI (swipe cards + collapsing profile + bottom sheets + 5+ full screens) plus Bloc architecture, API integration, loading/error/pull-to-refresh states, an APK build, and a GitHub repo. I've documented everything visible in the recording above so you (or your dev) can move straight into building without re-watching the video repeatedly. If you want, I can also help you scaffold the actual Flutter project structure (folders, theme file, reusable widgets, Bloc skeletons) next — just say the word.
