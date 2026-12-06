[README.md](https://github.com/user-attachments/files/35937357/README.md)
# Blackjack (LabVIEW)

Semestrální projekt do předmětu VI1 (2026). Hra Blackjack proti dealerovi vytvořená v LabVIEW.

## Požadavky
- LabVIEW 2024 Q1 (32-bit) nebo novější
- Žádné další toolkity ani externí knihovny

## Spuštění
1. Rozbal celý archiv do běžné složky (ne do Stažených souborů).
2. Otevři `HON0125_blackjack.lvproj`.
3. V projektu otevři `Main.vi` a spusť ho (Ctrl+R).

Pokud LabVIEW hlásí, že VI pochází z nedůvěryhodného umístění, přidej složku projektu v **View → Manage Trusted Files**, nebo archiv rozbal jinam a před rozbalením ho v Windows odblokuj (Vlastnosti → Odblokovat).

## Pravidla hry
- Cílem je mít součet karet blíže 21 než dealer, ale nepřekročit 21.
- Karty 2–10 mají hodnotu podle čísla, J, Q, K mají 10, eso má 11 nebo 1.
- Dealer bere karty, dokud nemá alespoň 17.
- Výhra se platí 1:1, blackjack (eso + desítková karta) 3:2, remíza vrací sázku.
- Druhá karta dealera je skrytá, dokud hráč neskončí.
- Start s kontem 10000. Při poklesu pod 10 nabídne program novou hru nebo konec.

## Ovládání
| Prvek | Funkce |
|---|---|
| Sazka | Výše sázky (10–1000, nejvýše do výše konta) |
| Rozdat | Nová hra |
| Hit | Vzít další kartu |
| Stand | Ukončit tah, hraje dealer |
| Ulozit | Uloží historii konta z grafu do CSV |
| Napoveda | Zobrazí nápovědu |
| Konec | Ukončí program |

Tlačítka, která v dané chvíli nedávají smysl, jsou zašedlá.

## Struktura projektu
```
HON0125_blackjack.lvproj
Main.vi              hlavní VI, stavový automat
controls/
  Stav.ctl           enum stavů automatu (type def)
  karty.ctl          Picture Ring s obrázky 52 karet a rubu (type def)
subVI/
  VytvorBalicek.vi   vytvoří pole 0–51
  Zamichej.vi        míchání algoritmem Fisher-Yates
  KartaInfo.vi       číslo karty -> hodnost, barva, hodnota, název
  HodnotaRuky.vi     součet ruky, počítání es (11 nebo 1), blackjack, přebrání
  ZobrazRuku.vi      ruka -> obrázky karet, skrytí druhé karty
  Vyhodnot.vi        výsledek hry a nové konto
```

## Jak program funguje
`Main.vi` je **stavový automat**: While smyčka, Case struktura a enum `Stav`. Data hry (balíček, index karty, ruce, konto, skrytí karty) se přenášejí shift registry.

| Stav | Činnost |
|---|---|
| Init | Výchozí nastavení tlačítek, vymazání grafu |
| Cekani | Event Structure čeká na stisk tlačítka |
| Rozdani | Případné zamíchání, rozdání 2 + 2 karet, omezení sázky |
| Hit | Hráč líže kartu |
| Dealer | Dealer dobírá do 17, karta se odkryje |
| Vyhodnoceni | Výsledek, nové konto, graf, kontrola bankrotu |
| Konec | Ukončení programu |

### Číslování karet
Karty mají čísla 0–51. Hodnost = zbytek po dělení 13 (0 = eso … 12 = král), barva = celočíselný podíl (0 Srdce, 1 Kary, 2 Kříže, 3 Piky). Číslo 52 je rub karty.

## Použité techniky
Stavový automat, Event Structure, shift registry, type def (enum, Picture Ring), pole, řetězce, Formula Node, property nody (Disabled, Number of Columns, History Data), lokální proměnné, graf (Waveform Chart), zápis do souboru (CSV), dialogy, vlastní algoritmus míchání.

## Poznámky
Obrázky karet byly vygenerovány pomocí AI. Kód a zapojení jsou vlastní práce autora.

## Autor
HON0125
