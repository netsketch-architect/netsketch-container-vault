# Registro del progetto

Contenuto del repository **pubblico** dell'organizzazione (non del repo privato del programma).
Conserva una copia dei container usati da NetSketch: se chi li pubblica li toglie, i lab continuano a partire.

## Licenze e marchi
Le immagini sono copie **non modificate** di quelle pubblicate dai rispettivi autori, elencate in `immagini.txt` con l'origine e la licenza. Il codice sorgente si trova presso l'origine indicata.
Questo progetto non è affiliato agli autori né approvato da loro. KALI LINUX (TM) is a trademark of OffSec. Gli altri marchi appartengono ai rispettivi proprietari.

## Preparazione (una volta sola)
1. Su github.com: menu **+** > **New organization** > piano Free. Aggiungi un secondo amministratore.
2. Crea nell'organizzazione un repository pubblico, per esempio `registro`, e caricaci il contenuto di questa cartella, compresa `.github`.
3. Scheda **Actions** > **Copia immagini** > **Run workflow**. Poi si ripete da sola ogni mese.
4. Al termine, nella pagina **Packages** dell'organizzazione, rendi pubblico ogni pacchetto (Package settings > Change visibility). I nuovi nascono privati: senza questo passo gli studenti non possono scaricarli.
5. Copia `immagini.json` dal repository in `assets/immagini.json` di NetSketch e ricompila.

## Regole
- Una copia pubblicata non si modifica e non si cancella: ha la data nel nome.
- Prima di aggiungere una riga a `immagini.txt` controlla la licenza.
- Tieni una seconda copia fuori da GitHub: in NetSketch, **File > Salva le immagini del lab su disco**.
