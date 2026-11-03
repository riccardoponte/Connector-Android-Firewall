# Connector — Firewall e Blocco Internet Per-App per Android

Applicazione nativa per Android (**Kotlin + Jetpack Compose**) che consente di togliere e ripristinare la connessione Internet solamente ad alcune applicazioni scelte dall'utente, con controllo indipendente per **Wi-Fi** e **Dati Mobili**, senza permessi di Root.

---

## Funzionalità Principali

- **Interruttore Generale ON/OFF**: attiva o disattiva l'intero servizio di blocco manualmente in qualsiasi momento (anche tramite il pulsante rapido **"Disattiva"** nella notifica di stato).
- **Controllo Separato Wi-Fi e Dati Mobili**: per ogni singola app puoi scegliere se bloccare il traffico solo sotto **Wi-Fi**, solo sotto **Dati Mobili (4G/5G)**, oppure su **entrambe le reti** (toccando l'intera riga dell'app).
- **Cambio Rete Automatico in Tempo Reale**: un monitor di rete rileva istantaneamente il passaggio da Wi-Fi a Dati Mobili (e viceversa) aggiornando le regole del tunnel in pochi millisecondi.
- **Zero Impatto su Batteria e Velocità (Sinkhole Selettivo)**: utilizza le API ufficiali `android.net.VpnService` con `addAllowedApplication(pkg)` instradando nel tunnel locale fittizio **esclusivamente** le app bloccate sulla rete attuale. Tutte le altre app navigano direttamente senza passare dalla VPN.
- **Massima Privacy**: l'applicazione **Connector** stessa non richiede il permesso `android.permission.INTERNET` nel proprio Manifest, quindi non può mai inviare alcun dato verso l'esterno.
- **Ricerca e Filtri Rapidi**:
  - Mostra solo le app che possiedono effettivamente il permesso di accesso a Internet.
  - Barra di ricerca istantanea per nome o package name.
  - Filtri rapidi per mostrare solo le **App Bloccate** o includere le **App di Sistema**.

---

## Installazione

### Metodo 1 — Direttamente su Smartphone
1. Scarica il file **`Connector.apk`** presente in questo repository.
2. Aprilo sul tuo smartphone Android e conferma l'installazione.

### Metodo 2 — Tramite ADB da PC
```powershell
adb install -r "Connector.apk"
```

---

## Come si usa

1. Apri **Connector** sul telefono.
2. Nella lista delle applicazioni, tocca il pulsante **Wi-Fi** o **Dati** accanto alle app a cui vuoi togliere Internet (il pulsante diventerà rosso con la scritta **OFF**).
   - *Suggerimento*: toccando direttamente la riga dell'app blocchi o sblocchi contemporaneamente sia Wi-Fi sia Dati.
3. Attiva l'interruttore generale in alto nella card **"Blocco Connessione"**.
4. Alla prima attivazione Android mostrerà la richiesta di autorizzazione per la VPN locale: premi **Consenti / OK**.
5. Per restituire Internet a tutte le app o mettere in pausa il blocco, spegni l'interruttore in alto oppure tocca **"Disattiva"** direttamente dalla notifica di Android.

---

## Stack Tecnologico

- **Linguaggio**: Kotlin 2.2 (JVM 17)
- **UI**: Jetpack Compose + Material 3 (supporto tema chiaro/scuro e colori dinamici Material You)
- **Persistenza**: Jetpack DataStore Preferences
- **Networking**: Android `VpnService` (Sinkhole locale IPv4/IPv6) + `ConnectivityManager.NetworkCallback` (`NET_CAPABILITY_NOT_VPN`)
