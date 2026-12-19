# Smart Security 3D Designer: saytni ishga tushirish

## 0. Avval kompyuterda sinab ko'rish (domen va serversiz)
1. https://www.python.org/downloads/ dan Python'ni o'rnating. Windows'da o'rnatish oynasida **Add python.exe to PATH** belgisini qo'ying.
2. ZIP faylni papkaga to'liq chiqaring (o'ng tugma, "Extract All").
3. Windows'da `KOMPYUTERDA-OCHISH.bat` ni ikki marta bosing. Mac yoki Linux'da terminalda `python3 local.py` bajaring.
4. Brauzerda `http://localhost:8000` ochiladi. Administrator emaili va paroli qora oynada yoziladi.

To'xtatish uchun qora oynani yoping. Bu rejimda saytni faqat o'zingiz ko'rasiz.

## 1. Kerak bo'ladi
- **Domen**, masalan `himoya3d.uz`. Uni .uz registratorlaridan biridan olasiz.
- **VPS server**: Ubuntu 22.04 yoki 24.04, kamida 2 GB xotira. Oddiy "sayt hosting" tarifi yetmaydi, aynan VPS kerak.

## 2. Domenni serverga ulash
Domen panelida ikkita DNS yozuv qo'shing:

| Turi | Nomi | Qiymati |
|---|---|---|
| A | @ | serveringizning IP manzili |
| A | www | serveringizning IP manzili |

Yozuvlar ishlashi uchun bir necha daqiqadan bir kungacha vaqt ketishi mumkin.

## 3. O'rnatish
Arxivni serverga yuklang va bajaring:

```
apt-get install -y unzip
unzip SmartSecurity3D-Pro.zip
cd SmartSecurity3D-Pro
sudo bash install.sh
```

Skript domen va emailni so'raydi, parollarni o'zi yaratadi, HTTPS sertifikatni avtomatik oladi. Oxirida chiqqan administrator parolini saqlab oling va birinchi kirishda almashtiring. Serverda 80 va 443 portlar ochiq bo'lsin.

## 4. Google'ga chiqarish
1. https://search.google.com/search-console sahifasida "URL prefix" turini tanlab, `https://domeningiz` ni qo'shing.
2. "HTML tag" usulini tanlang. Berilgan `content="..."` ichidagi kodni `.env` faylidagi `GOOGLE_VERIFICATION=` ga yozing va `docker compose up -d` bajaring. Keyin "Verify" ni bosing.
3. "Sitemaps" bo'limiga `sitemap.xml` deb yozib yuboring.
4. "URL Inspection" orqali bosh sahifani kiritib, "Request indexing" ni bosing.

Google sahifalarni ko'rib chiqishi bir necha kundan bir necha haftagacha davom etadi va qidiruvda chiqish kafolatlanmaydi. Tezlashtirish uchun sayt havolasini Telegram kanal, ijtimoiy tarmoq va hamkor saytlarga joylang, qo'llanmalar sonini ko'paytiring.

## 5. Kundalik ishlar
| Ish | Buyruq |
|---|---|
| Holatini ko'rish | `docker compose ps` |
| Xatolarni ko'rish | `docker compose logs web --tail 100` |
| Sozlama o'zgargach | `docker compose up -d` |
| Kod yangilangach | `docker compose up -d --build` |
| Zaxiradan tiklash | `docker compose exec -T db pg_restore -U ss3d -d ss3d --clean --if-exists < backups/ss3d-SANA.dump` |

Baza nusxasi har kuni `backups/` papkasiga olinadi, 14 kunlik nusxa saqlanadi. Uni vaqti-vaqti bilan boshqa kompyuterga ko'chirib turing.

## 6. Nimani qayerda o'zgartirish
- Uskunalar, narxlar, xona turlari va shablonlar: `app/js/data.js` (yangi xona turi yoki toifa `server/schema.py` ga ham yoziladi)
- Google uchun maqolalar: `server/pages.py`
- Bosh sahifa matni: `server/site/home.html`
- Aloqa, operator nomi va AI kaliti: `.env`

## Eslatma
- Parolni tiklash xati yuborilmaydi: administrator "Foydalanuvchilar" oynasida vaqtinchalik parol beradi.
- Uskuna narxlari namunaviy. Ochishdan oldin haqiqiy narxlarni kiriting.
- Hisob-kitoblar loyihaviy. Yong'in xavfsizligi qismini litsenziyali mutaxassis tekshirishi shart.
- `.env` faylini hech kimga bermang.
