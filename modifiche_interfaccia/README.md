# Modifiche all’interfaccia

Il progetto iniziale contiene l’APK e la configurazione Gradle, senza i sorgenti Kotlin dell’app. Le modifiche sono conservate come script e classi Smali.

## Riproduzione

1. Recuperare l’APK iniziale dal commit `48cc96e` ed estrarre `classes3.dex`.
2. Disassemblare il DEX con baksmali 2.5.2 nella sottocartella `smali` di una directory di lavoro.
3. Eseguire `modifica_interfaccia.ps1 -AnalysisDirectory <directory-di-lavoro>` e poi `applica_header.ps1 -AnalysisDirectory <directory-di-lavoro>`.
4. Ricomporre `smali` con smali 2.5.2, sostituire `classes3.dex` nell’APK, allineare e firmare con la chiave originale.

Le classi nella cartella `header` implementano l’intestazione compatta. L’interruttore richiama il comando originale. Il menu con tre puntini conserva i comandi per aggiornare le app e, quando sono presenti blocchi, sbloccarle tutte.

## Verifica

Il certificato coincide con quello dell’APK iniziale. Il controllo dei contenuti ha rilevato modifiche al DEX dell’interfaccia e ai dati di firma. Su emulatore Android 15 sono stati verificati l’avvio, l’intestazione, il menu e il comando Aggiorna app. Il servizio VPN non è stato provato su dispositivo reale.
