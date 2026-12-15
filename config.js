// Zugangsdaten von Supabase (Project Settings → API).
// Beide Werte dürfen öffentlich sein: Der "anon"-Schlüssel ist dafür gedacht,
// die Daten schützt die Zeilen-Sicherheit (RLS) in supabase/setup.sql.
// Solange beide leer sind, läuft die App im Testmodus ohne Anmeldung.
window.HIP_CONFIG = {
  supabaseUrl: "",
  supabaseAnonKey: ""
};
