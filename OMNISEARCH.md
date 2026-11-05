# OmniSearch

OmniSearch è pubblicato su `search.${MY_DOMAIN}` usando Traefik. La configurazione e le traduzioni sono in `configs/omnisearch/`; è attivo DuckDuckGo Lite. SearXNG rimane disattivato nel profilo `legacy-search`.

L’immagine locale `localhost/omnisearch:e5a836e` si ricostruisce clonando `https://git.bwaaa.space/omnisearch`, selezionando il commit `e5a836e1359bbc06a1c197cd02b1732368928e62` ed eseguendo `podman build -t localhost/omnisearch:e5a836e .` nella cartella clonata. Il Dockerfile del progetto scarica la dipendenza beaker dal repository upstream.

La configurazione è montata in `/app/config.ini`, il percorso letto dall’applicazione. I file delle lingue sono montati in `/app/locales`. Dopo modifiche riavviare l’unità dello stack e verificare l’endpoint e una ricerca.
