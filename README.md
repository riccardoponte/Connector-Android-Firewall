🌐 **Lingua / Language:** [🇮🇹 Italiano](#italiano) · [🇬🇧 English](#english)

---

<a id="italiano"></a>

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
3. Attiva l'interruttore generale in alto, accanto allo stato del blocco.
4. Alla prima attivazione Android mostrerà la richiesta di autorizzazione per la VPN locale: premi **Consenti / OK**.
5. Per restituire Internet a tutte le app o mettere in pausa il blocco, spegni l'interruttore in alto oppure tocca **"Disattiva"** direttamente dalla notifica di Android.
6. Dal menu **⋮** puoi aggiornare l’elenco delle app o sbloccarle tutte quando sono presenti blocchi.

---

## Stack Tecnologico

- **Linguaggio**: Kotlin 2.2 (JVM 17)
- **UI**: Jetpack Compose + Material 3 (supporto tema chiaro/scuro e colori dinamici Material You)
- **Persistenza**: Jetpack DataStore Preferences
- **Networking**: Android `VpnService` (Sinkhole locale IPv4/IPv6) + `ConnectivityManager.NetworkCallback` (`NET_CAPABILITY_NOT_VPN`)

---

<a id="english"></a>

# Connector — Per-App Firewall and Internet Blocker for Android

Native Android application (**Kotlin + Jetpack Compose**) that allows you to disable and restore Internet access only for user-selected applications, with independent control for **Wi-Fi** and **Mobile Data**, without root permissions.

---

## Key Features

- **Master ON/OFF Switch**: activate or deactivate the entire blocking service manually at any time (also via the quick action **"Deactivate"** button in the status notification).
- **Independent Wi-Fi and Mobile Data Control**: for each individual app, choose whether to block traffic only under **Wi-Fi**, only under **Mobile Data (4G/5G)**, or on **both networks** (by tapping the entire app row).
- **Real-Time Automatic Network Switching**: a network monitor instantly detects transitions from Wi-Fi to Mobile Data (and vice versa), updating the tunnel rules within milliseconds.
- **Zero Impact on Battery and Speed (Selective Sinkhole)**: utilizes official `android.net.VpnService` APIs with `addAllowedApplication(pkg)`, routing **exclusively** the apps blocked on the current network into a dummy local tunnel. All other apps browse directly without passing through the VPN.
- **Maximum Privacy**: the **Connector** application itself does not request the `android.permission.INTERNET` permission in its Manifest, so it can never send any data externally.
- **Quick Search and Filters**:
  - Shows only apps that actually have Internet access permissions.
  - Instant search bar by name or package name.
  - Quick filters to show only **Blocked Apps** or include **System Apps**.

---

## Installation

### Method 1 — Directly on Smartphone
1. Download the **`Connector.apk`** file from this repository.
2. Open it on your Android smartphone and confirm installation.

### Method 2 — Via ADB from PC
```powershell
adb install -r "Connector.apk"
```

---

## How to Use

1. Open **Connector** on your phone.
2. In the application list, tap the **Wi-Fi** or **Data** button next to the apps from which you want to remove Internet access (the button turns red displaying **OFF**).
   - *Tip*: tapping the app row directly blocks or unblocks both Wi-Fi and Data simultaneously.
3. Turn on the master switch at the top, beside the block status.
4. On first activation, Android will display the permission request for the local VPN: tap **Allow / OK**.
5. To restore Internet access to all apps or pause the block, turn off the switch at the top or tap **"Deactivate"** directly from the Android notification.
6. Use the **⋮** menu to refresh the app list or unblock all apps when blocks are present.

---

## Technology Stack

- **Language**: Kotlin 2.2 (JVM 17)
- **UI**: Jetpack Compose + Material 3 (light/dark theme support and Material You dynamic colors)
- **Persistence**: Jetpack DataStore Preferences
- **Networking**: Android `VpnService` (Local IPv4/IPv6 Sinkhole) + `ConnectivityManager.NetworkCallback` (`NET_CAPABILITY_NOT_VPN`)
