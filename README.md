
# 🌸 Flower Glossary: Mobile App (Frontend)

**Technologies Used:**  
Flutter | WebSockets |  Provider | SQLite (sqflite)

---

## Overview

This repository contains the **frontend** of the Flower Glossary mobile app.  

- Developed in **Flutter** for cross-platform support (Android, Windows, etc.).  
- Full **CRUD functionality** (GET, ADD, UPDATE, DELETE) with **offline support** using sqflite.  
- When the user is back online, all the operations done while offline are resynced to the server. Users also get **up-to-date info** from changes made by other users.
- Real-time updates using **WebSockets**:  
  - When one user updates a flower, **all other connected users receive the update instantly**.  
  - Automatic detection and handling of **online/offline mode** ensures a seamless experience.

---

## App Design

> The offline and online mode is shown my the color of the symbol at the top-right corner of the app.
>
> - RED -> OFFLINE
> - GRREN -> ONLINE

<table align="center">
  <tr>
    <td align="center">
      <img src="image-3.png" alt="Show Flowers (Online Mode)" width="300"><br>
      <sub>Show Flowers (Online Mode)</sub>
    </td>
    <td align="center"> 
      <img src="image-5.png" alt="Show Flower (Offline Mode)" width="300"><br>
      <sub>Show Flower (Offline Mode)</sub>
    </td>
  </tr>
  <tr>
    <td align="center">
      <img src="image-1.png" alt="Add Flower" width="300"><br>
      <sub>Add Flower</sub>
    </td>
    <td align="center">
      <img src="image-2.png" alt="Update Flower" width="300"><br>
      <sub>Update Flower</sub>
    </td>
  </tr>
  <tr align="ceneter">
    <td align="center" colspan="2">
      <img src="image-6.png" alt="Delete Flower" width="300"><br>
      <sub>Delete Flower</sub>
    </td>
  </tr>
</table>

---

## Features (Frontend Only)

- Add, edit, delete, and view flowers offline  
- Seamless online/offline mode detection  
- Syncs automatically when connected to the backend  

---

##  The LIB structure folder
- **main.dart** – The main entry point of the application.  
- **database/** – Manages database connections and queries.  
- **model/** – Defines app data models.  
- **provider/** – Contains state management providers.  
- **repository/** – Handles data retrieval and abstraction.  
- **sockets/** – Implements WebSocket or real-time communication logic.  
- **utils/** – Utility functions and constants.  
- **widgets/** – Custom and reusable UI components 

---

## Libraries
- **provider** – State management  
- **sqflite** – Offline CRUD support  
- **web_socket_channel & stomp_dart_client** – Real-time updates  
- **http** – Backend communication  
- **uuid** – Unique IDs for offline data  
- **google_fonts & cupertino_icons** – UI enhancements  
- **logger** – Debugging for developers, with color-coded logs


---

## Backend Repository

The backend for this app is stored in a **separate repository**:  
[Flower Glossary Backend](https://github.com/powervnc/flower-glossary-springboot-backend)  

- Clone both repositories to run the full application.  

---

## Note on Java Version (Windows / Visual Studio / VS Code)

- Flutter may show a warning if it detects **Java 21** from Android Studio.

**How to fix temporarily:**

```python
https://goodjinc.com/en/it-en/development-en/flutter-build-error-agp-java-version-en/
```
