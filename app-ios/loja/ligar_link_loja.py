# Coloca no index.html do SITE (o do QR) o convite para baixar o app na App Store.
# Uso: python3 ligar_link_loja.py caminho/para/index.html
# Só para o site: o app iOS usa o index.html sem isto (app-ios/preparar.mjs esconderia de qualquer jeito).
import sys, pathlib
ID = "6854236215"
URL = f"https://apps.apple.com/app/id{ID}"
p = pathlib.Path(sys.argv[1]); h = p.read_text()
if "apple-itunes-app" in h:
    print("já tem"); sys.exit()
meta = f'<meta name="apple-itunes-app" content="app-id={ID}">'
botao = f"""<a id="baixar-ios" href="{URL}" hidden style="position:fixed;left:50%;bottom:calc(14px + env(safe-area-inset-bottom));transform:translateX(-50%);z-index:9999;background:#000;color:#fff;font:600 16px system-ui,sans-serif;padding:12px 20px;border-radius:14px;text-decoration:none;box-shadow:0 4px 16px rgba(0,0,0,.4)"> Baixar na App Store</a>
<script>(function(){{var ios=/iPhone|iPad|iPod/.test(navigator.userAgent)||(navigator.platform==="MacIntel"&&navigator.maxTouchPoints>1);var app=window.Capacitor||navigator.standalone;if(ios&&!app){{var b=document.getElementById("baixar-ios");b.hidden=false;var ab=document.getElementById("abertura");if(ab){{document.addEventListener("click",function f(e){{if(e.target===b)return;setTimeout(function(){{b.hidden=true}},300);document.removeEventListener("click",f,true)}},true)}}}}}})();</script>"""
h = h.replace("<head>", "<head>" + meta, 1).replace("</body>", botao + "</body>", 1)
p.write_text(h); print("ok", p)
