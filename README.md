# Deez Rocks

A multiplayer mobile game built with Flutter and Firebase. Players challenge each other to best-of-three rock‑paper‑scissors matches, wager and earn an in‑game currency called Rock Dollars, and enforce light social‑verification through short video "spools" submitted by losers to prove forfeits.

> ⚠️ **Concept Notice**  
> The game mechanics, social verification system, and branding of Deez Rocks are original creations. While the code is open-source under the MIT License, commercial use of the game idea — including the “spool” mechanic and Rock Dollar system — requires explicit permission from the creator.

Brief highlights:
- Real‑time matchmaking with Firestore documents for pending/confirmed matches
- Per‑game state stored in Firestore (choices, round winners, scores)
- Profile registration (email/password), profile pictures stored in Firebase Storage
- Spool upload, community verification and moderation workflow
- Responsive UI using flutter_screenutil for different screen sizes
________________________________________
## Features
•	Authentication: Email/password and anonymous sign in using Firebase Auth
•	Profiles: Username, profile picture, three forfeits, Rock Dollars balance stored in Firestore
•	Matchmaking: Search, invite/accept/decline flows using a matchingRoom collection; safe checks to ensure both players accept before starting a match
•	Gameplay: Best of three rock paper scissors rounds; per round choices written to Firestore; winner determined server side logic in app via Firestore sync
•	Spools: Loser records a video spool (up to 60s), uploads to Firebase Storage; creator gets credited, opponent verifies and community can flag content
•	Moderation & Reporting: Flagging videos moves them to a flagged storage area and a forfeit report collection for manual review
•	Comments & Sharing: Comment stream and ability to share spools (local temp download + share)
•	Device permissions: Camera and storage access via permission_handler and image_picker
________________________________________
## Quick start (development)
Prerequisites
•	Flutter (stable) installed and configured
•	Firebase project with Auth, Firestore, Storage enabled
•	Android/iOS SDKs configured for your device/emulator
Setup steps
1.	Clone the repository and open it in your IDE.
2.	Add your Firebase config using the FlutterFire CLI or replace the generated DefaultFirebaseOptions entries with your project values (current project constants are present in the code but should be replaced with your own project credentials).
3.	Run: 
o	flutter pub get
o	flutter run
Important local configuration
•	Ensure google-services.json (Android) and GoogleService-Info.plist (iOS) are placed in their respective platform folders if you reconfigure Firebase outside the generated options.
•	Storage paths used in the code: profilePictures/<uid>/..., testfolder/ (spools), flagged/ (flagged spools).
________________________________________
## Project structure (key files)
•	lib/ 
o	auth.dart — AuthService for sign in/out and auth stream
o	database.dart — DatabaseService for player profiles
o	game_play_data.dart — GamePlayDataService (per-game document)
o	screen2.dart — Rules screen
o	screen3.dart — Registration pages (profile, picture, forfeits)
o	screen4.dart — Login screen
o	screen5.dart — Home / profile / start matchmaking
o	screen6_start_countdown.dart, screen6.dart — Match countdown and gameplay
o	screen6a.dart — Spool upload (loser upload)
o	screen6winner.dart — Winner screen
o	screen7.dart — Spools review, verify, flag, comment, share
o	landscreen.dart, wrapper.dart, main.dart — App bootstrap & routing
o	myuser.dart — Lightweight user model for Provider
Notes on important collections/paths in Firestore
•	player profiles (collection name: player profiles) — user profile documents
•	matchingRoom — per-match documents with player1/player2 and response fields
•	game play data (collection name: game play data) — per game state
•	comments — public comment stream
•	forfeit_reports — reports submitted by users about spools
•	videos — (optional) metadata collection referenced by spool verification
________________________________________
## Development notes & gotchas
•	Match confirmation safety: The app contains multiple checks to ensure both players explicitly accepted a match before navigating to gameplay. Do not bypass these checks when testing.
•	Firestore queries: Some queries use compound where clauses (e.g., whereIn) — ensure your Firestore rules and index configuration allow these. You may need to add composite indexes in the Firebase console.
•	Real time listeners: Many screens create Firestore listeners for match and player updates; remember to cancel subscriptions on dispose to avoid leaks.
•	Storage rules & content moderation: Uploaded videos are public by default in this code. In production, lock down Storage rules and add server side moderation workflows for flagged content.
•	Platform permissions: camera and storage permission flows are present. On iOS you must add the required keys to Info.plist; on Android update AndroidManifest.xml with camera/storage permissions.
•	Firebase options: The repo includes a generated DefaultFirebaseOptions file; if you reconfigure Firebase use the FlutterFire CLI to generate correct values for your project.
________________________________________
## Testing
•	Unit/widget tests: There are simple widget tests for registration components in the repo (see example test files in the uploaded code). Run tests with: 
o	flutter test
•	Manual testing: Recommended to test multi device flows on physical devices or multiple emulators (matchmaking, spool upload/verify, flagging).
________________________________________
## Contributing
•	Open issues for bugs or feature requests
•	For major changes: create a feature branch, open a merge request, and include a short description of the change and any required Firebase configuration or index updates
•	Keep Firestore collection names and field names consistent; many parts of the app depend on specific field names (player1Response, isSearching, spoolsToVerify, etc.)
________________________________________
## License
MIT License

Copyright (c) 2025 Ross Cochrane

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
