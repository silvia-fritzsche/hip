# Hüft-Übungen

Ein 21-Tage-Übungsplan nach Hüft-OP als Web-App. Er läuft im Browser und lässt sich wie eine App auf den Home-Bildschirm legen. Man meldet sich mit E-Mail und Passwort an, und die Häkchen sind auf allen Geräten gleich.

- **Website:** GitHub Pages (kostenlos)
- **Anmeldung und Häkchen:** Supabase (kostenlos)
- **Videos:** `videos/<übung>.mp4`, vorgelesene Anleitung in `audio/<übung>.mp3`. Fehlt ein Video, zeigt die App die gezeichnete Animation.

## Einrichten (einmalig, etwa 15 Minuten)

### 1. Supabase-Projekt anlegen
1. Auf <https://supabase.com> mit privater E-Mail registrieren und **New project** anlegen. Als Region **Frankfurt (eu-central-1)** wählen.
2. Im Projekt links **SQL Editor** öffnen, den Inhalt von `supabase/setup.sql` einfügen und auf **Run** klicken.
3. **Authentication → Sign In / Providers**: **Allow new users to sign up** ausschalten, damit sich niemand Fremdes registrieren kann.
4. **Authentication → URL Configuration**: Als **Site URL** die Adresse der App eintragen, zum Beispiel `https://silvia-fritzsche.github.io/hip/`. Dieselbe Adresse auch unter **Redirect URLs** hinzufügen. Das braucht man für „Passwort vergessen“.
5. **Authentication → Users → Add user → Create new user**: E-Mail und ein Passwort für Mama eintragen und **Auto Confirm User** anhaken.
6. **Project Settings → API**: **Project URL** und den **anon public**-Schlüssel kopieren und in `config.js` eintragen. Beide Werte dürfen öffentlich sein, die Daten schützt die Regel in `setup.sql`.

### 2. GitHub Pages einschalten
**Settings → Pages → Build and deployment**: Als Source **Deploy from a branch** wählen, dann Branch **main** und Ordner **/ (root)**. Nach etwa einer Minute ist die App unter `https://silvia-fritzsche.github.io/hip/` erreichbar.

### 3. Auf Mamas Handy
- **iPhone:** Die Adresse in Safari öffnen, auf das Teilen-Symbol tippen und dann **Zum Home-Bildschirm**.
- **Android:** In Chrome auf die drei Punkte tippen und **Zum Startbildschirm hinzufügen** wählen.

Danach einmal anmelden. Die Anmeldung bleibt auf dem Gerät gespeichert.

## Videos hinzufügen
Die Clips als MP4 unter diesen Namen in `videos/` legen:

| Datei | Übung |
|---|---|
| `fuss.mp4` | Fußwippe |
| `knie.mp4` | Knie in die Rolle drücken |
| `po.mp4` | Po anspannen |
| `ferse.mp4` | Ferse heranziehen |
| `seite.mp4` | Bein zur Seite schieben |
| `bruecke.mp4` | Kleine Brücke |
| `strecken.mp4` | Knie strecken im Sitzen |
| `marsch.mp4` | Marschieren im Sitzen |
| `aufstehen.mp4` | Aufstehen und Hinsetzen |
| `gewicht.mp4` | Gewicht verlagern |
| `zehen.mp4` | Auf die Zehenspitzen |
| `abspreizen.mp4` | Bein zur Seite heben |
| `hinten.mp4` | Bein nach hinten |
| `gehen.mp4` | Gehen in der Wohnung |
| `spann.mp4` | Füße, Knie und Po anspannen |
| `laenge.mp4` | Bein in die Länge schieben |
| `kipp.mp4` | Füße aufgestellt wippen |
| `fdruck.mp4` | Ferse in die Unterlage drücken |
| `sbeug.mp4` | Seitenlage: gebeugtes Bein anheben |
| `sheb.mp4` | Seitenlage: gestrecktes Bein anheben |
| `sstreck.mp4` | Seitenlage: Bein in der Luft strecken und beugen |
| `beuge.mp4` | Knie beugen im Stehen |
| `tipp.mp4` | Bein nach hinten tippen |
| `khoch.mp4` | Knie hochziehen im Stehen |
| `fpo.mp4` | Ferse zum Po ziehen |
| `adduk.mp4` | Handtuch zwischen den Knien |
| `band.mp4` | Knie gegen das Band drücken |
| `sfuss.mp4` | Ferse und Zehen im Sitzen |
| `sferse.mp4` | Fersen in den Boden drücken |

Die Clips sollten jeweils nur wenige MB groß sein. Gut sind H.264, 720p, ohne Ton.

## Hinweis
Dieser Plan ersetzt keine Physiotherapie.
