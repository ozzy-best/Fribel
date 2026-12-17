# Fribel: checklista för App Store och Google Play

Det här är en arbetsgång, inte en garanti. Kontrollera alltid aktuella krav hos Apple och Google innan du skickar in.

## 1. Konton och avgifter
- **Google Play:** utvecklarkonto, engångsavgift 25 USD. Nya privata konton har krävt ett slutet test med minst 12 testare i 14 dagar innan appen kan bli publik (kontrollera aktuellt krav i Play Console).
- **Apple:** Apple Developer Program, 99 USD per år. Utan det går det inte att installera eller publicera en iPhone-app.
- Appens id är `se.fribel.app` (ändras inte efter publicering).

## 2. Android
1. Kör *Actions → Bygg Android-app* i GitHub för en testversion (APK) som du kan installera direkt.
2. För Google Play behövs en signerad **AAB** och en uppladdningsnyckel (keystore). Skapa nyckeln en gång och förvara den säkert, förlorar du den kan du inte uppdatera appen. Säg till när du har Play-kontot så lägger vi till ett signerat bygge.
3. Aktivera Google Play App Signing när du laddar upp första gången.

## 3. iPhone
1. Anmäl dig till Apple Developer Program och skapa App ID `se.fribel.app`.
2. Skapa appen i App Store Connect.
3. Signering och provisioning krävs för byggen som ska installeras eller skickas in. Arbetsflödet *Bygg iOS* i GitHub bygger bara ett testbygge utan signering.
4. Skicka först till TestFlight och testa på riktiga enheter.

## 4. Riktiga enhetstester (gör innan inskick)
- Skapa konto, logga in, stäng och öppna appen igen.
- Lägg till inkomst, fota och ladda upp lönespec, exportera och dela CSV och backup.
- Lön: arbetsgivare, OB, pass, lägg till som inkomst.
- Notiser: slå på alla tre, kontrollera att behörighet efterfrågas.
- Offline: flygplansläge, lägg till inkomst, stäng av flygplansläge, kontrollera att det synkas.
- Glömt lösenord (länken öppnar webbsidan), radera konto, språkbyte svenska, engelska och arabiska.

## 5. Det butikerna kräver
- Integritetspolicy (webbadress): `https://ozzy-best.github.io/csn-koll/integritet.html` (fyll i dina uppgifter först).
- Användarvillkor: `villkor.html`. Supportadress: support@fribel.se.
- **Radera konto:** appen har det i Mitt konto. Google vill också ha en webbadress för begäran om radering: `radera-konto.html`.
- **Demokonto för granskaren:** skapa ett testkonto med lite data och lämna e-post och lösenord i granskningsanteckningarna (Apple och Google kan begära det).
- Skärmbilder finns i mappen `butik` (iPhone 1290x2796 och Android 1080x1920) och en funktionsgrafik för Play (1024x500). De visar påhittad demodata.
- Appen ska erbjuda mer än en webbsida i ett skal (Apple granskar det). Fribel använder kamera, delning av filer, lokala notiser och offline-läge, men bedömningen är Apples.

## 6. Svar på dataformulären (utkast, kontrollera mot formulären)
Uppgifter som samlas in: namn, e-post, telefonnummer, ålder, ekonomiska uppgifter du själv anger (inkomster, lön, arbetspass). Syfte: appens funktioner och kontohantering. Delas inte med tredje part, ingen reklam, ingen spårning. Data skickas krypterat (HTTPS) och lagras hos Supabase. Användaren kan radera kontot i appen. Lönespecar läses på enheten och laddas inte upp.
Åldersgräns i villkoren: 16 år. Kategori: Ekonomi (Finance).

## 7. Butikstexter (utkast)
**Svenska, kort:** Håll koll på ditt CSN-fribelopp och räkna ut din lön.
**Svenska, lång:** Fribel visar hur mycket du kan tjäna innan du når ditt fribelopp hos CSN. Registrera inkomster efter utbetalningsdatum, få varningar när du närmar dig gränsen och skanna din lönespec. Räkna ut lön med OB och semesterersättning för flera arbetsgivare. Fungerar på flera enheter, även offline. Fribel är inte kopplat till CSN och beräkningarna är vägledande.
**English, short:** Track your CSN income limit and estimate your pay.
**English, long:** Fribel shows how much you can earn before you reach your CSN income limit (fribelopp). Register income by payment date, get warnings as you approach the limit and scan your payslip. Estimate pay with OB supplements and holiday pay across several employers. Syncs across devices and works offline. Fribel is not affiliated with CSN and calculations are guidance only.
**العربية، قصير:** تابع حد دخلك لدى CSN وقدّر راتبك.
**العربية، طويل:** يوضح لك Fribel كم يمكنك أن تكسب قبل بلوغ حد دخلك (fribelopp) لدى CSN. سجّل دخلك حسب تاريخ الدفع، واحصل على تنبيهات عند الاقتراب من الحد، وامسح كشف راتبك. قدّر راتبك مع بدلات OB وتعويض الإجازة لعدة أصحاب عمل. يعمل على عدة أجهزة وحتى دون اتصال. Fribel غير تابع لـ CSN والحسابات إرشادية فقط.

## 8. Notiser: vad som finns
Appen använder **lokala** notiser (nära fribeloppet, ny period, påminnelse). De fungerar i mobilappen, inte på webben. Riktiga pushnotiser från en server (till exempel när du lägger in inkomst på en annan enhet) kräver Firebase (Android) och Apples push-tjänst (kräver Apple-konto) och är inte byggda.
