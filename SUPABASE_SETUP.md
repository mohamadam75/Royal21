# راه‌اندازی Supabase برای Royal21

این پروژه یک بازی آنلاین چندنفره با حساب کاربری، ژتون و موتور بازی سمت سرور است. تمام کاربران و داده‌های Royal21 باید فقط در پروژه مستقل Supabase زیر نگهداری شوند:

- Project name: `Royal21`
- Project ref: `pjhxglugadiswbxopiwj`
- Region: `eu-west-1`

**مهم:** از Project Ref یا کلیدهای 21GAME و My Flash در این پروژه استفاده نکنید. دیتابیس Royal21 مستقل است.

## وضعیت پروژه تازه

پروژه Supabase مستقل ایجاد شده و سالم است، اما دیتابیس آن در شروع خالی است. پیش از استفاده از سایت باید SQLهای این مخزن به ترتیب اجرا شوند.

## ترتیب آماده‌سازی دیتابیس

در Supabase Dashboard پروژه Royal21 > SQL Editor:

1. فایل `supabase/schema.sql` را اجرا کنید تا جدول‌ها، پروفایل‌ها، کیف ژتون و میزها ساخته شوند.
2. فایل `supabase/game_engine.sql` را اجرا کنید تا RPCهای موتور بازی ایجاد شوند.
3. فایل `supabase/admin_settings.sql` را اجرا کنید.
4. فایل `supabase/rial_and_announcements.sql` را اجرا کنید تا اطلاعیه‌های مدیر و انواع کامل تراکنش‌های ژتون فعال شوند. این نسخه هیچ تبدیل ریال/تومان انجام نمی‌دهد.
5. فایل `supabase/voice_security.sql` را برای محدودسازی کانال صوتی اجرا کنید.

فایل `supabase/payment_proofs.sql` برای قابلیت رسید پرداخت است و برای نسخه ژتون غیرنقدی لازم نیست؛ آن را اجرا نکنید مگر اینکه این قابلیت جداگانه بررسی و تأیید شود.

## تنظیم ورود و نشانی سایت

در Authentication > URL Configuration پروژه Royal21:

- Site URL را روی نشانی واقعی انتشار Royal21 تنظیم کنید.
- Redirect URLs را نیز فقط با نشانی‌های واقعی Royal21 تکمیل کنید.
- Email provider را فعال نگه دارید و تأیید ایمیل را مطابق سیاست انتشار تنظیم کنید.

نشانی نهایی سایت هنوز در این راهنما فرض نشده است؛ بعد از مشخص شدن میزبان/دامنه، آن را در تنظیمات Supabase وارد کنید.

## کلیدهای Supabase

فایل `supabase-config.js` باید فقط شامل URL پروژه Royal21 و کلید عمومی publishable همین پروژه باشد. کلید secret یا service_role را هرگز داخل مخزن یا فایل‌های مرورگر قرار ندهید.

Project URL:
`https://pjhxglugadiswbxopiwj.supabase.co`

Project Ref:
`pjhxglugadiswbxopiwj`

## فعال‌سازی تماس صوتی با Turnix

تابع احراز هویت‌شده Supabase Edge در `supabase/functions/voice-ice-servers/index.ts` قرار دارد.

1. در [Turnix](https://turnix.io/) یک Project و API Token بسازید.
2. توکن را فقط در Supabase Project Settings > Edge Functions > Secrets یا از CLI ذخیره کنید:
   ```bash
   supabase login
   supabase link --project-ref pjhxglugadiswbxopiwj
   supabase secrets set TURNIX_API_TOKEN=YOUR_PRIVATE_TOKEN
   supabase functions deploy voice-ice-servers
   ```
3. فایل `supabase/voice_security.sql` را در SQL Editor پروژه Royal21 اجرا کنید.
4. در HTTPS وارد Royal21 شوید، با دو حساب مستقل در یک میز قرار بگیرید و تماس صوتی را آزمایش کنید.

توکن Turnix را در GitHub، فایل‌های فرانت‌اند، پیام‌ها یا مرورگر قرار ندهید.

## آزمون پیش از انتشار

- با دو حساب جداگانه Royal21 از دو دستگاه وارد شوید.
- روی یک میز مشترک بنشینید؛ چت، شروع بازی، نوبت‌ها، بانکدار و تسویه را بررسی کنید.
- تماس صوتی دوطرفه را آزمایش کنید.
- ترک میز و ورود مجدد را بررسی کنید.
- پنل مدیر را با حساب مدیر و حساب عادی آزمایش کنید.
- مطمئن شوید هیچ داده یا حسابی از 21GAME در Royal21 ظاهر نمی‌شود.

## محدودیت‌های باقی‌مانده

- دیتابیس تازه است و تا اجرای SQLهای بالا، برنامه عملیاتی نیست.
- تابع Edge صوتی هنوز در پروژه مستقل مستقر نشده است.
- نشانی انتشار سایت و تنظیمات نهایی Authentication باید پس از انتخاب میزبان تکمیل شود.
- آزمون کامل چندبازیکنه و تست مرورگر باید پیش از انتشار نهایی انجام شود.
- پرداخت یا شرط‌بندی با پول واقعی در این نسخه فعال نیست.
