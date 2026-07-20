# Project: SpeedRun – Cloud-Native 3D Arena Roguelike

Dieses Projekt ist eine voll funktionsfähige Tech-Demo, die ein 3D-Frontend (Godot 4) über eine REST-API mit einem Cloud-Backend und einer externen Cloud-Datenbank verbindet. Das Deployment erfolgt vollautomatisiert via GitHub Actions.

## 📋 Das Spielkonzept (MVP - Minimum Viable Product)
Ein rundenbasiertes Echtzeit-Arena-Roguelike im Low-Poly-Stil.

### Kernmechaniken (Frontend - Godot 4)
* **Gameplay:** Der Spieler (Blaues Asset) muss in einer Arena gegen anstürmende Gegner (Rote Assets) überleben.
* **RPG-System:** Ein einfaches Level-System verwaltet die Kernattribute: Lebenspunkte (LP), Angriff (ATK) und Verteidigung (DEF).
* **Progression:** Besiegte Gegner geben Erfahrungspunkte, die automatische Level-Ups und Attributsteigerungen auslösen.
* **Game Over:** Beim Tod des Spielers öffnet sich das Highscore-Menü.

### Cloud- & API-Anbindung (Backend)
* **Datenübertragung:** Nach dem Game Over sendet das Spiel die Rundenstatistik (Name, Level, Kills, Überlebenszeit) als JSON-Paket an die API.
* **Dauerhafte Speicherung:** Das Backend validiert die Daten und sichert sie in einer Cloud-Datenbank.
* **Globale Rangliste:** Das Spiel ruft die weltweiten Top 5 Runden ab und zeigt sie im Game-Over-Bildschirm an.

## 🛠️ Geplanter Tech-Stack
* **Frontend:** Godot 4 (GDScript, 3D)
* **3D-Assets:** Blender
* **Backend:** VS Code (Node.js mit Express)
* **Datenbank:** Supabase (PostgreSQL)
* **CI/CD & Cloud:** GitHub Actions ➔ Render.com