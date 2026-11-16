"""Thử lại khi Gemini trả lỗi 429 (B5). Kiểm tra theo phiên bản SDK google-genai đang dùng."""
import time, random
from google.genai import errors

def call_with_retry(fn, tries=3, base=1.0):
    for k in range(tries):
        try:
            return fn()
        except errors.APIError as e:
            if getattr(e, "code", None) != 429 or k == tries - 1:
                raise  # lỗi khác hoặc hết lượt: để nhánh cũ chuyển sang chế độ mô phỏng
            time.sleep(base * 2 ** k + random.random() * 0.3)
