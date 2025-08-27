# ===============================================
# ۱. تنظیم متغیرها
# ===============================================

# شناسه پروژه شما (صحیح است)
export PROJECT_ID="imagen4-470309"

# موقعیت سرور در اروپا (صحیح است)
export LOCATION="europe-west9"

# شناسه مدل مورد نظر (صحیح است)
export MODEL_ID="imagen-4.0-fast-generate-001"

# ===============================================
# ۲. دریافت توکن دسترسی (روش صحیح)
# ===============================================
# این دستور توکن موقت یک ساعته را برای شما می‌گیرد
export TOKEN=$(gcloud auth print-access-token)
echo "🔑 توکن دسترسی دریافت شد."


# ===============================================
# ۳. ارسال درخواست با curl (نسخه اصلاح‌شده)
# ===============================================
# تغییرات:
# - هدر Authorization اضافه شده است.
# - عبارت ?key از انتهای URL حذف شده است.

curl -X POST \
    -H "Authorization: Bearer $TOKEN" \
    -H "Content-Type: application/json" \
    "https://${LOCATION}-aiplatform.googleapis.com/v1/projects/${PROJECT_ID}/locations/${LOCATION}/publishers/google/models/${MODEL_ID}:predict" \
    -d @request.json > response.json

echo "✅ درخواست ارسال شد. پاسخ در فایل response.json ذخیره شد."


# ===============================================
# ۴. استخراج عکس از پاسخ
# ===============================================

# این دستور حالا باید بدون خطا کار کند
jq -r ".predictions[0].bytesBase64Encoded" response.json | base64 -d > generated_image.png

echo "🖼️ عکس شما با موفقیت در فایل generated_image.png ساخته شد!"
