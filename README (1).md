# Book Exchange

A website where students sell, swap or donate old textbooks.

## Features
- Home page with live statistics and the latest books
- Register and log in with email and password (Supabase Auth)
- Post a book (login required)
- Search by title or course, filter by Sell, Swap or Donate
- Contact details are visible only to logged-in users
- My books: mark a book as taken or delete it

## Built with
HTML, CSS and JavaScript, Supabase (database and authentication), GitHub Pages.

## Run it
1. Run `database.sql` in the Supabase SQL Editor.
2. Put your project URL and publishable key in `index.html`.
3. Publish with GitHub Pages.

## Security
Row Level Security ensures only the owner can edit or delete their book, and only logged-in users can read contacts.
