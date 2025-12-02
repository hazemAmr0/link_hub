Product Requirements Document (PRD) – Link
 Manager (with Supabase)
 1. Introduction
 • App Name: Link Manager (temporary).
 • Description: A mobile application to manage and organize web links by platforms (YouTube,
 Facebook, Twitter, etc.), now using Supabase as backend.
 • Goal: Simplify link management in one place, allowing users to save, organize, copy, open,
 edit, and delete links easily, with cloud sync and authentication.
 • Version 1 (MVP): Cloud-based app using Supabase for authentication and database.
 2. Target Users
 • Anyone who wants to organize personal or professional links across devices.
 • Students, developers, and casual social media users.
 3. App Screens
 • Splash Screen: Checks if user is authenticated. If logged in → go to Home Screen, else → go
 to Login/Register.
 • Authentication Screens: Login and Register using Supabase Auth (Email/Password or OAuth
 providers like Google/GitHub).
 • Home Screen:
 •- App Bar with app logo/name and 'Create' button.
 •- Filter Bar with 11 popular platforms (YouTube, Facebook, Twitter, LinkedIn, Instagram,
 TikTok, Reddit, Pinterest, GitHub, Medium, WhatsApp), plus 'Others' and 'All'.
 •- Link Cards: Rounded cards with soft shadows showing title, platform icon, platform-colored
 background. Includes Copy, Open, and Delete icons. Clicking a card opens View Screen.
 • View Screen: Shows title, platform (icon + name), link, and optional note. Includes Edit button.
 • Create Screen: Input fields for Title, Link, Platform (dropdown with name, icon, color), and
 optional Note. Save button inserts new record into Supabase and returns to Home Screen.
 • Edit Screen: Similar to Create Screen but pre-filled with existing values. Allows editing all fields.
 Save button updates record in Supabase.
 • Profile Screen: Includes DarProduct Requirements Document (PRD) – Link
 Manager (with Supabase)
 1. Introduction
 • App Name: Link Manager (temporary).
 • Description: A mobile application to manage and organize web links by platforms (YouTube,
 Facebook, Twitter, etc.), now using Supabase as backend.
 • Goal: Simplify link management in one place, allowing users to save, organize, copy, open,
 edit, and delete links easily, with cloud sync and authentication.
 • Version 1 (MVP): Cloud-based app using Supabase for authentication and database.
 2. Target Users
 • Anyone who wants to organize personal or professional links across devices.
 • Students, developers, and casual social media users.
 3. App Screens
 • Splash Screen: Checks if user is authenticated. If logged in → go to Home Screen, else → go
 to Login/Register.
 • Authentication Screens: Login and Register using Supabase Auth (Email/Password or OAuth
 providers like Google/GitHub).
 • Home Screen:
 •- App Bar with app logo/name and 'Create' button.
 •- Filter Bar with 11 popular platforms (YouTube, Facebook, Twitter, LinkedIn, Instagram,
 TikTok, Reddit, Pinterest, GitHub, Medium, WhatsApp), plus 'Others' and 'All'.
 •- Link Cards: Rounded cards with soft shadows showing title, platform icon, platform-colored
 background. Includes Copy, Open, and Delete icons. Clicking a card opens View Screen.
 • View Screen: Shows title, platform (icon + name), link, and optional note. Includes Edit button.
 • Create Screen: Input fields for Title, Link, Platform (dropdown with name, icon, color), and
 optional Note. Save button inserts new record into Supabase and returnsff to Home Screen.
 • Edit Screen: Similar to Create Screen but pre-filled with existing f. Allows editing all fields.
 Save button updates record in Supabase.
 • Profile Screen: Includes Dark/Light Mode toggle affecting entire UI.
 4. Core Features (MVP)
 • User authentication (Login/Register via Supabase Auth).
 • Add, edit, and delete links stored in Supabase Database.
 • Categorize links by platform.
 • Copy links with one tap.
 • Open links directly in browser/platform.
 • Dark and Light Mode support.
 • Realtime sync of links between devices.
 5. Technical Requirements
 • Language: Dartk/Light Mode toggle affecting entire UI.
 4. Core Features (MVP)
 • User authentication (Login/Register via Supabase Auth).
 • Add, edit, and delete links stored in Supabase Database.
 • Categorize links by platform.
 • Copy links with one tap.
 • Open links directly in browser/platform.
 • Dark and Light Mode support.
 • Realtime sync of links between devices.
 5. Technical Requirements
 • Language: Dart
  Framework: Flutter.
 • Backend: Supabase (PostgreSQL).
 • Authentication: Supabase Auth (Email/Password + optional OAuth).
 • Database Schema (links table): id, user_id, title, url, platform, note, created_at.
 • State Management: Provider (sufficient for MVP).
 6. Design
 • Primary Colors: White (light mode), Black (dark mode), Blue and Green (accent colors).
 • Platform Colors: Each platform uses its brand color (e.g., YouTube Red, Facebook Blue).
 • Style: Rounded cards, soft shadows, modern and minimal UI