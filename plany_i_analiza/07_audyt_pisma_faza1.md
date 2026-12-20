# Audyt pisma Fazy 1 do Burmistrza Wolborza

*Stan na: **19 grudnia 2026 r.** Dotyczy: [06_pismo_faza1_do_burmistrza_wolborza.typ](06_pismo_faza1_do_burmistrza_wolborza.typ) w wersji z tego dnia. W piśmie niczego nie zmieniano.*

**Wniosek:** pismo w obecnym kształcie nie powinno wyjść, bo zawiera kilka twierdzeń, które pełnomocnik inwestora obali jednym cytatem z akt. Większość liczb i sygnatur jest przepisana poprawnie, a kilka najmocniejszych dowodów z akt nie zostało w ogóle użytych.

Każde twierdzenie sprawdzano w źródłach pierwotnych (OCR akt w `raport_oos_przetworzone/`, teksty ustaw w `akty_prawne/`), nie w komentarzach z `analiza_akt/`. Dwa ustalenia pochodzą spoza repozytorium, z publicznej ewidencji działek GUGiK (ULDK), i wymagają potwierdzenia na geoportalu — są oznaczone niżej.

## Błędy do usunięcia przed wysyłką

| Miejsce | Co twierdzi pismo | Co wynika z akt |
|---|---|---|
| II.2 a) | amoniak „przekracza wartość D1” | 434,7 i 455,4 to maksima godzinowe przy częstości 0,04–0,06%, a norma dopuszcza 0,2% czasu (§ 4 ust. 1 rozporządzenia). OPERAT i RDOŚ (s. 8) piszą wprost, że wartość jest dotrzymana. |
| II.2 b) | chlewnia: 396,443 i 17,179 µg/m³ | To wyniki z obliczeń, które inwestor w 2017 r. sam uznał za błędne i poprawił. Wyników po korekcie nie ma w repozytorium. |
| II.2 b) | kumulacja „nieuchronnie przekracza” | Nikt tego nie przeliczył; to hipoteza. |
| II.2 d) | wartości „o 12–20% niższe” | Jest 8–17%, a część wierszy jest identyczna. |
| II.3 | pominięto dz. 116/3 i 116/4 | Takich działek w obrębie Modrzewek nie ma (ULDK). To niemal na pewno literówka w opinii Burmistrza zamiast 216/3 i 216/4, które są w modelu. |
| II.3 | pominięto dz. 213/5 | Raport wymienia ją jako teren chroniony, a wokół niej jest pięć punktów kontrolnych. |
| II.4 | ferma w Stanisławowie „ok. 500 m”, „w bezpośrednim sąsiedztwie” | Ok. 1,9 km (ULDK); obiekt w Modrzewku ok. 870 m. Liczba 500 m pochodzi tylko z własnego wypisu (`05_dane_z_rwdz_gunb.md`), bez źródła. |
| III.1 | postanowienie RZGW wydano „bez studni głębinowej” | Pkt I.12 postanowienia obejmuje studnię wprost (9,0 m³/h, lej depresji 52 m). |
| III.1 | podstawa: art. 106 § 5 KPA | Art. 77 ust. 7 ustawy OOŚ wyłącza stosowanie art. 106 § 3, 5 i 6 KPA do tych uzgodnień. Zostaje art. 77 ust. 3. |
| III.2 | chlewnia ma mieć własną studnię | Uzupełnienie raportu chlewni z 2017 r. zmieniło źródło na wodociąg, a decyzja z 2018 r. (pkt 33) nakazuje wodociąg gminny. Podane liczby dają zresztą 9,75 m³/h, czyli poniżej progu. |
| III.3 | „depozycja 37,7–50,5 Mg/rok amoniaku” | To emisja roczna (kurniki oraz kurniki z chlewnią), nie depozycja. |
| III.4 | trzy organy mają sprzeczne warunki o pomiocie | RZGW w pkt I.23 dopuszcza przechowywanie w kurnikach, tak jak RDOŚ. Odmienne stanowisko ma tylko PPIS, i to w uzasadnieniu, nie w sentencji. |

## Nadinterpretacje i nieścisłości

### Marszałek (część I)

- Marszałek nie pisze o „zastrzeżeniach”, tylko o 23 „kwestiach wymagających wyjaśnienia, doprecyzowania lub uspójnienia”.
- Wskaźnik 0,081 zestawia z 0,067, nie z 0,08, i nie używa słowa „przekroczenie”.
- Pisze o rozbieżnych informacjach o stanowiskach pomiarowych, nie o ich braku.
- „Sprzeczność między BAT 28 a BAT 31” to rozbieżność opisów w raporcie, nie między konkluzjami.
- Art. 186 POŚ nie pada w opinii ani razu; układ zdania sugeruje, że powołał go Marszałek.
- To druga opinia Marszałka (pierwsza z 23 lipca 2026 r.), więc zdanie „żaden organ nie mógł się odnieść” wymaga zawężenia.

### RDOŚ (II.1)

- Zakaz nocnej pracy wentylatorów jest zgodny z raportem i z PPIS. Wadliwe jest zdanie uzasadnienia, a nie sentencja.
- „Ekran zachodni 42,6 m” nie występuje w żadnym tekście; długość wynika tylko ze współrzędnych w wydrukach modelu. Rozbieżność jest już w samym raporcie (opis słowny kontra model) i tak warto ją opisać.
- „Czterech budynków” w cudzysłowie to forma odmieniona; w oryginale jest „cztery budynki inwentarskie”.

### Powietrze (II.2)

- 83,7% dotyczy granicy zakładu; poza zakładem jest 72,1%.
- 93,8% dla siarkowodoru to maksimum godzinowe przy częstości 0,00%.
- „Fikcyjne tło” to umowne 10% wartości odniesienia, dopuszczone rozporządzeniem.
- „Usunięto wiersz” dla benzo(a)pirenu jest niedowodliwe, bo tabele 43–44 dotyczą samych kurników, gdzie tej emisji nie ma.
- Pył z budynków chlewni pominięto także w raporcie chlewni z 2017 r., więc zarzut wymaga zewnętrznej podstawy.
- Odległość 20 m od OChK pochodzi z postanowienia RDOŚ, nie z raportu.

### Hałas, rejestr, woda, chlewnia

- 50,1 dB pada tylko na wysokości 4 m (na 1,5 m jest 44,3 dB), a położenia punktu 1 nie opisuje żaden dokument inwestora.
- 89 dB to moc akustyczna wentylatora, nie poziom u odbiorcy.
- Rejestr pokazuje pozwolenia na budowę, nie istniejące fermy. Obiekt w Modrzewku to mały budynek (1 489 m³) po zmianie użytkowania z chlewni.
- Rów melioracyjny: RZGW pisze o „obiektach budowlanych” w odległości „nie mniejszej niż 4 m” i odnotowuje podniesienie terenu.
- Uzupełnienia: pomieszane są daty wpływu i daty pism, a to z 25 września ma 4 strony.
- Zał. 17a: strony 15–16 to numeracja zbiorczego PDF, w projekcie są to s. 11–12.
- „Umowa przedwstępna” to określenie inwestora; dokument nosi tytuł „Umowa zbycia nawozu naturalnego”. Wpisano w nim ok. 9 000 Mg/rok, co warto podać.
- „Pozwolenia nigdy nie wydano” lepiej zastąpić przez „w rejestrze nie figuruje”.
- Wstęp wspomina nośnik CD, a pismo Urzędu z 10 grudnia mówi o przesłaniu mailem.

## Co się potwierdziło

- Znaki i daty wszystkich pism organów oraz data wpływu opinii Marszałka.
- Dane przedsięwzięcia w bloku „Dotyczy”.
- Pkt I.1, III.1 i II.28 postanowienia RDOŚ.
- Szorstkość 0,50 m wobec 0,102 m i udziały pokrycia terenu.
- Rachunek LPG: 48,654 Mg przy 70%, ok. 59 Mg przy 85%.
- Studnia 9 m³/h jako jedyne źródło wody przeciwpożarowej.
- Wody opadowe, kod i zły stan JCWP.
- Masy pomiotu i puste pola umowy.
- Decyzja dla chlewni i jej opis „w trakcie realizacji”.
- Pozostałe podstawy prawne: art. 186, 204 i 248 POŚ, art. 72, 77, 80 i 81 ustawy OOŚ, art. 68 Prawa wodnego, § 44 rozporządzenia o dozorze, próg 50 Mg, § 6 ust. 7 i 9 rozporządzenia przeciwpożarowego.

## Mocne dowody, których pismo nie używa

- **Chlewnia nie powstaje:** inwestor sam napisał 11 sierpnia 2026 r. (Ad. 8), że „nie widzi perspektyw do postawienia budynków” i dopiero wystąpił o warunki zabudowy. To lepszy dowód niż rejestr.
- **Sama chlewnia ponad normą w maksimum:** w raporcie chlewni przy szorstkości 0,102 m maksimum amoniaku wynosi 527,7 µg/m³, czyli więcej niż cała kumulacja w zał. 19h (434,7). To uzasadnia żądanie przeliczenia.
- **Szorstkości dla kumulacji nie wyznaczono na nowo**, choć najwyższy emitor ma 9,7 m (promień 485 m zamiast 345 m), a raport liczy sektory zamiast ważyć powierzchnią.
- **Brak tabeli wyników kumulacji w raporcie głównym:** rozdział 11.9 ma jedno zdanie, a wyniki istnieją tylko w wydrukach.
- **Benzo(a)piren:** sam kocioł chlewni daje 98,3% wartości odniesienia według raportu chlewni.
- **Zarzuty Marszałka:** pominięta chlewnia na dz. 130, nieudokumentowana redukcja odorów o 65% (wpisana przez RDOŚ jako warunek II.8) oraz 12 budynków chlewni w zał. 20a wobec 3 w decyzji.
- **Brak odbiorców pomiotu:** RZGW odnotowuje, że inwestor „mimo wezwań” nie przedstawił innych odbiorców, bo „nie ma chętnych”.
- **Próg LPG:** 50 Mg jest przekraczane już przy napełnieniu 71,9%, a objaśnienie 3.2 rozporządzenia każe liczyć ilości „mogące się znaleźć w dowolnym czasie”.
- **Studnia:** § 3 ust. 1 pkt 73 mówi o „zdolności poboru”, a projekt przyjmuje wydajność dopuszczalną 24 m³/h. RDOŚ rozważył ten próg na s. 5 i pismo powinno się do tego odnieść.
- **Osada Modrzewek:** inwestor przyznał 25 września, że wniosek o kurniki złożył po wydaniu warunków zabudowy dla osiedla. Punkty kontrolne postawiono na jego najdalszym końcu; to prawdziwszy zarzut niż „pominięto”. Numerów działek osiedla nie ma w żadnym dokumencie akt.
- **Precedens:** RDOŚ wydał już drugie postanowienie po ponownym wystąpieniu Burmistrza, więc ten sam tryb wobec RZGW nie jest niczym nadzwyczajnym.

## Jak uczynić pismo użytecznym dla Referatu

1. **Wskazać czynność przy każdym punkcie.** Kierownik potrzebuje gotowego kroku, nie oceny. Najbardziej naturalne są trzy: wezwanie inwestora do wyjaśnień lub uzupełnienia raportu, wniosek do RDOŚ o sprostowanie omyłki (cztery czy sześć budynków) i ponowne wystąpienie o uzgodnienie. Wnioski końcowe mają dziś tylko trzecią.
2. **Formułować punkty jako pytania do inwestora**, które można wkleić do wezwania, z dokładnym adresem dowodu (dokument, strona, punkt).
3. **Dołączyć załączniki.** Rejestr GUNB i mapa ewidencyjna nie są w aktach, więc bez wydruków nie są dowodem. Pismo nie ma dziś listy załączników.
4. **Oddzielić to, co wiąże Burmistrza** (uzgodnienia RDOŚ i RZGW), od opinii, które tylko rozważa (Marszałek, PPIS).
5. **Zmienić ton na opisowy.** „Fikcyjne”, „usunięto”, „zaniżenie” sugerują złą wolę i zmuszają urzędnika do dystansu; „raport nie zawiera”, „wartości różnią się od wydruków” może przepisać do uzasadnienia.
6. **Skrócić do kilku najmocniejszych punktów.** Każdy słaby punkt osłabia pozostałe.
7. **Napisać, w jakim charakterze występuje autor.** Działka autora leży poza buforem 100 m, więc nie jest on stroną. Pismo warto ponowić w 30-dniowym terminie uwag, bo dopiero wtedy organ musi się do niego odnieść w uzasadnieniu (art. 37 ustawy OOŚ).
8. **Usunąć zdanie o „trybie informacji publicznej”**; pismo nie jest wnioskiem o informację.
9. **Rozważyć przeniesienie wody przeciwpożarowej.** To materia Straży Pożarnej, nie RDOŚ, więc w części II punkt wygląda na źle zaadresowany.

## Czego nie dało się sprawdzić

- Daty ostateczności decyzji dla chlewni (termin z art. 72 ust. 3) — skan nie ma klauzuli.
- Poprawionych obliczeń chlewni z 2017 r. (zał. X1–X2) — trzeba ich poszukać w oryginalnych plikach.
- Pierwszej opinii Marszałka z 23 lipca 2026 r. i pierwszego postanowienia RDOŚ z 17 września 2026 r. — nie ma ich w repozytorium.
- Położenia punktów kontrolnych względem działek — dowiązano je do mapy z dokładnością kilku metrów i wynik (izofona 50 dB nad dz. 220/1 i 219/8) wymaga potwierdzenia na geoportalu.
- Nieistnienia dz. 116/3 i 116/4 oraz odległości do Stanisławowa (1,9 km) i do obiektu w Modrzewku (870 m) — pochodzą z ULDK, nie z akt; do potwierdzenia na geoportalu.

## Przy okazji audytu

Rozporządzenie przeciwpożarowe (Dz.U. 2009 nr 124 poz. 1030) przepisano z PDF do [../akty_prawne/18_rozp_ppoz_zaopatrzenie_w_wode_DU_2009_1030.md](../akty_prawne/18_rozp_ppoz_zaopatrzenie_w_wode_DU_2009_1030.md): przywrócone polskie znaki, tabele załącznika przepisane z obrazu stron, wpis w `akty_prawne/INDEKS.md` zaktualizowany. Kontrola słowo po słowie z PDF nie wykazała braków.
