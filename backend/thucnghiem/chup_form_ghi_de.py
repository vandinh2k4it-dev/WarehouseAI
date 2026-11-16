"""Chụp màn hình form ghi đè (Chrome headless qua DevTools Protocol).

    python -m thucnghiem.chup_form_ghi_de --url "http://localhost:5180/import?receipt=130&line=438" --out ketqua_doichieu/hinh_form_ghi_de.png
Bước: mở trang -> bấm "Xác nhận ghi đè" -> (tuỳ chọn) điền số đã kiểm + lý do -> chụp.
"""
import argparse
import asyncio
import base64
import json
import os
import subprocess
import tempfile
import time
import urllib.request

import websockets

CHROME = r"C:\Program Files\Google\Chrome\Application\chrome.exe"


async def run(args):
    port = 9333
    prof = tempfile.mkdtemp(prefix="cdp_")
    proc = subprocess.Popen([CHROME, "--headless=new", f"--remote-debugging-port={port}", f"--user-data-dir={prof}",
                             "--no-first-run", "--hide-scrollbars", "about:blank"],
                            stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    try:
        for _ in range(50):
            try:
                tabs = json.load(urllib.request.urlopen(f"http://127.0.0.1:{port}/json"))
                ws_url = next(t["webSocketDebuggerUrl"] for t in tabs if t["type"] == "page")
                break
            except Exception:
                time.sleep(0.3)
        async with websockets.connect(ws_url, max_size=50_000_000) as ws:
            mid = [0]

            async def cmd(method, **params):
                mid[0] += 1
                await ws.send(json.dumps({"id": mid[0], "method": method, "params": params}))
                while True:
                    m = json.loads(await ws.recv())
                    if m.get("id") == mid[0]:
                        return m.get("result", {})

            async def js(expr):
                r = await cmd("Runtime.evaluate", expression=expr, awaitPromise=True, returnByValue=True)
                return r.get("result", {}).get("value")

            await cmd("Page.enable")
            await cmd("Emulation.setDeviceMetricsOverride", width=args.w, height=args.h, deviceScaleFactor=args.dpr,
                      mobile=args.w < 600)
            await cmd("Page.navigate", url=args.url)
            for _ in range(60):
                await asyncio.sleep(0.5)
                ok = await js("!!Array.from(document.querySelectorAll('button')).find(b => b.textContent.includes('Xác nhận ghi đè'))")
                if ok:
                    break
            else:
                shot = await cmd("Page.captureScreenshot", format="png")
                open(args.out.replace(".png", "_LOI.png"), "wb").write(base64.b64decode(shot["data"]))
                print((await js("document.body.innerText"))[:1500])
                raise SystemExit("Không thấy nút 'Xác nhận ghi đè'")
            await js("Array.from(document.querySelectorAll('button')).find(b => b.textContent.trim()==='Xác nhận ghi đè').click()")
            await asyncio.sleep(1.0)
            if args.qty is not None or args.note:
                await js(f"""(() => {{
                  const set = (el, v) => {{ const s = Object.getOwnPropertyDescriptor(HTMLInputElement.prototype, 'value').set;
                     s.call(el, v); el.dispatchEvent(new Event('input', {{bubbles: true}})); }};
                  const box = document.querySelector('.lineCard-editing');
                  const num = box.querySelector('input[type=number]'), txt = box.querySelector('input[type=text]');
                  {'' if args.qty is None else f'set(num, "{args.qty}");'}
                  {'' if not args.note else f'set(txt, {json.dumps(args.note)});'}
                  box.scrollIntoView({{block: 'center'}});
                }})()""")
            else:
                await js("document.querySelector('.lineCard-editing').scrollIntoView({block: 'center'})")
            await asyncio.sleep(0.8)
            shot = await cmd("Page.captureScreenshot", format="png")
            os.makedirs(os.path.dirname(os.path.abspath(args.out)), exist_ok=True)
            open(args.out, "wb").write(base64.b64decode(shot["data"]))
            print("Đã lưu", args.out)
    finally:
        proc.terminate()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--url", required=True)
    ap.add_argument("--out", required=True)
    ap.add_argument("--w", type=int, default=1280)
    ap.add_argument("--h", type=int, default=860)
    ap.add_argument("--dpr", type=float, default=1.5)
    ap.add_argument("--qty", default=None)
    ap.add_argument("--note", default="")
    asyncio.run(run(ap.parse_args()))


if __name__ == "__main__":
    main()
