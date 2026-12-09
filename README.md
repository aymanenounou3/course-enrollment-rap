# Course Enrollment System

Ein ABAP-Cloud-Projekt zur Kursanmeldung mit dem SAP RESTful Application Programming Model (RAP). Die Kapazitätsprüfung läuft beim Speichern: Ist die Zahl der bereits gespeicherten Anmeldungen mindestens so groß wie die Kurskapazität, weist RAP die Anmeldung mit einer Fehlermeldung ab.

## Einstieg in den Code

- [Behavior Definition](z_i_prj_enroll.bdef): Registriert die Kapazitätsprüfung als `validation … on save`.
- [Kapazitätsprüfung](validate_course_capacity.abap): Liest die Kurskapazität und zählt die vorhandenen Anmeldungen. Ist der Kurs voll, meldet die Methode die neue Anmeldung als fehlgeschlagen.
- [EML-Statustest](zcl_prj_eml_test.abap): Versucht, eine stornierte Anmeldung (`CANCELLED`) zu genehmigen. Erwartet wird, dass RAP die Aktion ablehnt und der Status unverändert bleibt. Der Test prüft den Statuswechsel, nicht die Kurskapazität.

## Umfang und Testumgebung

Dieses Repository zeigt drei Quellcode-Auszüge aus dem Eclipse-ADT-Projekt. Die zugehörigen Tabellen und weiteren RAP-Objekte sind nicht enthalten; der Auszug ist daher kein vollständiges Importpaket. Im vollständigen ABAP-Cloud-Projekt lässt sich die EML-Klasse über **Run As → ABAP Application (Console)** in Eclipse ADT starten. Für den gezeigten Test muss die Anmeldung `E0007` bereits den Status `CANCELLED` haben.
