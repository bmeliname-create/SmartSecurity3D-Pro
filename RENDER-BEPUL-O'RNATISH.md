# SmartSecurity3D-Pro — Render orqali bepul deploy

1. ZIP arxivni ochib, ichidagi `SmartSecurity3D-Pro` papkani GitHub repository'ga yuklang.
2. https://render.com saytida ro'yxatdan o'ting va GitHub hisobingizni ulang.
3. Render dashboard'da **New → Blueprint** ni tanlab, repository'ni tanlang.
4. Blueprint `render.yaml` ni topadi. `ADMIN_EMAIL` va `ADMIN_PASSWORD` qiymatlarini so'rasa, o'zingizning email va kuchli parolingizni kiriting (kamida 10 belgi).
5. Deploy boshlanadi. Tugagach, Render bergan `https://...onrender.com` manzilni oching.
6. Admin email/parol bilan kirib, parolni xavfsiz saqlang.

MUHIM:
- Render bepul web service faol bo'lmasa uyquga ketadi; birinchi ochilish sekin bo'lishi mumkin.
- Render free PostgreSQL bazasi 30 kundan so'ng tugaydi. Uzoq muddat saqlanadigan haqiqiy foydalanuvchi ma'lumotlari uchun keyinchalik doimiy baza yoki pullik hosting kerak bo'ladi.
- `SITE_URL` render.yaml ichida demo URL bilan turibdi. Render yaratgan haqiqiy service URL boshqa bo'lsa, Dashboard → Environment bo'limida SITE_URL ni o'sha URL ga almashtirib redeploy qiling.
- Admin paroli va SECRET_KEY ni ommaga yoki chatga yubormang.
