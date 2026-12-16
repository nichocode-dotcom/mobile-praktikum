# Mobile Web Service Practicum

Learning repository for the **Mobile Web Service** practicum course, featuring a full-stack integration between a Node.js REST API and a Flutter mobile application.

## Project Structure

- `API/` — Backend REST API built with Node.js.
- `App/` — Cross-platform mobile application built with Flutter.

## Getting Started

### Backend (`API/`)
1. Navigate to the `API` directory:
   ```bash
   cd API
   ```
2. Install dependencies:
   ```bash
   npm install
   ```
3. Configure environment variables in `.env`, then start the server:
   ```bash
   npm start
   ```
4. Create the mahasiswa table by running `API/schema.sql` in MySQL before using the form.

### Mobile App (`App/`)
1. Navigate to the `App` directory:
   ```bash
   cd App
   ```
2. Install Flutter dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application:
   ```bash
   flutter run
   ```
