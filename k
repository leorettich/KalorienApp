<!DOCTYPE html>
<html lang="de">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>NutriPlan – Nährwerte, Wochenplan & Gerichte</title>
<style>
:root{
  --bg:#f6f7f9;--surface:#ffffff;--surface2:#f1f3f6;--ink:#0f172a;--ink2:#475569;--muted:#94a3b8;
  --line:#e5e9ef;--accent:#10b981;--accent2:#059669;--accentSoft:#d1fae5;
  --p:#f43f5e;--c:#f59e0b;--f:#3b82f6;--bad:#ef4444;--ok:#10b981;
  --shadow:0 1px 2px rgba(15,23,42,.04),0 4px 16px rgba(15,23,42,.05);--r:16px;
}
[data-theme="dark"]{
  --bg:#0b1020;--surface:#141a2e;--surface2:#1b2340;--ink:#e8ecf5;--ink2:#a5b0c8;--muted:#6b7794;
  --line:#242d4a;--accentSoft:#0d3b2e;--shadow:0 1px 2px rgba(0,0,0,.3),0 6px 20px rgba(0,0,0,.25);
}
*{box-sizing:border-box;margin:0}
html{-webkit-text-size-adjust:100%}
body{font-family:Inter,ui-sans-serif,system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;background:var(--bg);color:var(--ink);font-size:15px;line-height:1.45}
button{font:inherit;cursor:pointer;color:inherit}
input,select{font:inherit;color:var(--ink)}
.app{display:grid;grid-template-columns:248px 1fr;min-height:100vh}
.side{background:var(--surface);border-right:1px solid var(--line);padding:22px 14px;position:sticky;top:0;height:100vh;display:flex;flex-direction:column;gap:6px}
.brand{display:flex;align-items:center;gap:10px;font-weight:800;font-size:1.2rem;padding:4px 10px 20px;letter-spacing:-.02em}
.brand i{width:34px;height:34px;border-radius:11px;background:linear-gradient(135deg,#34d399,#059669);display:grid;place-items:center;color:#fff;font-style:normal;font-size:1.1rem}
.nav{display:flex;align-items:center;gap:12px;padding:10px 12px;border-radius:12px;border:0;background:none;color:var(--ink2);text-align:left;font-weight:500;width:100%;transition:.15s}
.nav svg{width:19px;height:19px;stroke:currentColor;fill:none;stroke-width:2;stroke-linecap:round;stroke-linejoin:round;flex:none}
.nav:hover{background:var(--surface2);color:var(--ink)}
.nav.on{background:var(--accentSoft);color:var(--accent2);font-weight:600}
.side .grow{flex:1}
.stat{font-size:.78rem;color:var(--muted);padding:10px 12px}
main{padding:28px 32px 80px;max-width:1280px;width:100%}
.ph{display:flex;align-items:center;flex-wrap:wrap;gap:12px;margin-bottom:22px}
.ph h1{font-size:1.65rem;letter-spacing:-.03em;font-weight:800}
.ph .sub{color:var(--ink2);font-size:.92rem}
.sp{flex:1}
.card{background:var(--surface);border:1px solid var(--line);border-radius:var(--r);padding:20px;box-shadow:var(--shadow)}
.card+.card{margin-top:18px}
.card h2{font-size:1.05rem;font-weight:700;margin-bottom:14px;letter-spacing:-.01em}
.card h3{font-size:.95rem;font-weight:700;margin-bottom:10px}
.cols{display:grid;grid-template-columns:minmax(0,1.7fr) minmax(0,1fr);gap:18px;align-items:start}
.cols>div>.card+.card{margin-top:18px}
.two{display:grid;grid-template-columns:1fr 1fr;gap:18px}
.btn{display:inline-flex;align-items:center;gap:6px;border:0;background:var(--accent);color:#fff;padding:9px 16px;border-radius:11px;font-weight:600;transition:.15s;white-space:nowrap}
.btn:hover{background:var(--accent2);transform:translateY(-1px)}
.btn.ghost{background:var(--surface2);color:var(--ink)}
.btn.ghost:hover{background:var(--line)}
.btn.red{background:var(--bad)}
.btn.sm{padding:5px 10px;font-size:.82rem;border-radius:9px}
.icon{width:34px;height:34px;padding:0;justify-content:center}
input[type=text],input[type=search],input[type=number],input[type=date],select{padding:9px 12px;border:1px solid var(--line);border-radius:11px;background:var(--surface);transition:.15s;max-width:100%}
input:focus,select:focus{outline:0;border-color:var(--accent);box-shadow:0 0 0 3px rgba(16,185,129,.18)}
input[type=checkbox]{accent-color:var(--accent);width:16px;height:16px}
label.l{display:block;font-size:.76rem;font-weight:600;color:var(--ink2);margin-bottom:4px;text-transform:uppercase;letter-spacing:.04em}
.seg{display:inline-flex;background:var(--surface2);border-radius:12px;padding:3px;gap:2px}
.seg button{border:0;background:none;padding:6px 12px;border-radius:9px;font-weight:600;font-size:.88rem;color:var(--ink2)}
.seg button.on{background:var(--surface);color:var(--ink);box-shadow:var(--shadow)}
.hero{display:grid;grid-template-columns:200px 1fr;gap:26px;align-items:center}
.ring{position:relative;width:190px;height:190px}
.ring svg{transform:rotate(-90deg)}
.ring .mid{position:absolute;inset:0;display:grid;place-content:center;text-align:center}
.ring .mid b{font-size:2rem;letter-spacing:-.04em;line-height:1}
.ring .mid span{font-size:.78rem;color:var(--ink2)}
.macros{display:grid;gap:14px}
.mac .top{display:flex;justify-content:space-between;font-size:.88rem;margin-bottom:5px}
.mac .top b{font-weight:700}
.bar{height:9px;background:var(--surface2);border-radius:99px;overflow:hidden}
.bar>i{display:block;height:100%;border-radius:99px;transition:width .4s}
.bar.over>i{background:var(--bad)!important}
.nrow{margin-bottom:12px}
.nrow .top{display:flex;justify-content:space-between;font-size:.85rem;margin-bottom:4px;color:var(--ink2)}
.nrow .top b{color:var(--ink)}
.meal{margin-bottom:6px}
.meal+.meal{margin-top:22px}
.mh{display:flex;align-items:center;gap:10px;margin-bottom:8px}
.mh h3{margin:0;font-size:1rem}
.tag{background:var(--surface2);color:var(--ink2);padding:3px 10px;border-radius:99px;font-size:.78rem;font-weight:600}
.tag.g{background:var(--accentSoft);color:var(--accent2)}
.item{display:grid;grid-template-columns:auto 1fr auto auto auto;gap:12px;align-items:center;padding:10px 12px;border-radius:12px;transition:.15s}
.item:hover{background:var(--surface2)}
.item.done .nm{text-decoration:line-through;color:var(--muted)}
.item .nm{font-weight:600}
.item .sm{font-size:.8rem;color:var(--ink2)}
.item input[type=number]{width:78px;padding:6px 8px;text-align:right}
.empty{padding:16px;text-align:center;color:var(--muted);border:1.5px dashed var(--line);border-radius:12px;font-size:.9rem}
.tbl{width:100%;border-collapse:collapse;font-size:.88rem}
.tbl th{font-size:.7rem;text-transform:uppercase;letter-spacing:.05em;color:var(--muted);font-weight:700;padding:10px 8px;text-align:right;border-bottom:1px solid var(--line);white-space:nowrap;position:sticky;top:0;background:var(--surface)}
.tbl td{padding:9px 8px;border-bottom:1px solid var(--line);text-align:right;white-space:nowrap}
.tbl th:first-child,.tbl td:first-child{text-align:left}
.tbl tr:hover td{background:var(--surface2)}
.scroll{overflow:auto;max-height:68vh}
.scroll.free{max-height:none}
.wk{display:grid;grid-template-columns:90px repeat(7,minmax(138px,1fr));gap:8px;min-width:1090px}
.wk .dh{text-align:center;padding:8px;border-radius:12px;background:var(--surface2);font-weight:700;font-size:.86rem}
.wk .dh small{display:block;font-weight:500;color:var(--ink2)}
.wk .dh.today{background:var(--accent);color:#fff}
.wk .dh.today small{color:#d1fae5}
.wk .ml{font-weight:700;font-size:.82rem;color:var(--ink2);padding-top:10px}
.cell{background:var(--surface2);border-radius:12px;padding:6px;min-height:70px;display:flex;flex-direction:column;gap:5px}
.chip{display:flex;justify-content:space-between;gap:6px;background:var(--surface);border:1px solid var(--line);border-radius:9px;padding:4px 8px;font-size:.78rem;cursor:pointer;line-height:1.25}
.chip.done{background:var(--accentSoft);border-color:transparent;color:var(--accent2)}
.chip .x{color:var(--muted);font-weight:700}
.chip .x:hover{color:var(--bad)}
.addc{border:1.5px dashed var(--line);background:none;border-radius:9px;color:var(--muted);padding:2px;font-size:.85rem;margin-top:auto}
.addc:hover{border-color:var(--accent);color:var(--accent)}
.dsum{background:var(--surface);border:1px solid var(--line);border-radius:12px;padding:7px;text-align:center;font-size:.8rem}
.dsum b{font-size:.95rem}
.chart{display:flex;gap:12px;align-items:flex-end;height:190px;position:relative;padding-top:20px;border-bottom:1px solid var(--line)}
.chart .col{flex:1;height:100%;display:flex;flex-direction:column;justify-content:flex-end;align-items:center;gap:4px;z-index:1}
.chart .col span{font-size:.72rem;color:var(--ink2);font-weight:600}
.chart .col i{display:block;width:62%;border-radius:8px 8px 3px 3px;min-height:3px}
.chart .goal{position:absolute;left:0;right:0;border-top:2px dashed var(--muted);opacity:.7}
.chart .goal em{position:absolute;right:0;top:-18px;font-size:.7rem;color:var(--ink2);font-style:normal}
.xl{display:flex;gap:12px;margin-top:6px}
.xl div{flex:1;text-align:center;font-size:.76rem;color:var(--ink2)}
.split{display:flex;height:14px;border-radius:99px;overflow:hidden;margin:6px 0 10px;gap:2px}
.leg{display:flex;gap:14px;flex-wrap:wrap;font-size:.8rem;color:var(--ink2)}
.leg i{display:inline-block;width:9px;height:9px;border-radius:50%;margin-right:5px}
.rgrid{display:grid;grid-template-columns:repeat(auto-fill,minmax(250px,1fr));gap:14px}
.rc{background:var(--surface);border:1px solid var(--line);border-radius:var(--r);padding:16px;box-shadow:var(--shadow);display:flex;flex-direction:column;gap:8px}
.rc h3{margin:0}
.rc .ing{font-size:.82rem;color:var(--ink2);flex:1}
.rc .nums{display:flex;gap:6px;flex-wrap:wrap}
.rc .act{display:flex;gap:6px}
.fgrid{display:grid;grid-template-columns:repeat(3,1fr);gap:12px}
.fgrid .full{grid-column:1/-1}
.fgrid input,.fgrid select{width:100%}
#modal{position:fixed;inset:0;background:rgba(8,12,24,.55);backdrop-filter:blur(4px);display:none;align-items:center;justify-content:center;z-index:80;padding:14px}
#modal.on{display:flex}
.mbox{background:var(--surface);border-radius:20px;padding:24px;width:min(720px,100%);max-height:94vh;overflow:auto;box-shadow:0 20px 60px rgba(0,0,0,.35)}
.mbox.wide{width:min(980px,100%)}
.mhd{display:flex;align-items:center;gap:10px;margin-bottom:14px}
.mhd h3{font-size:1.2rem;margin:0;flex:1;letter-spacing:-.02em}
.list{border:1px solid var(--line);border-radius:14px;max-height:290px;overflow:auto;margin-top:10px}
.lr{display:flex;align-items:center;gap:10px;padding:8px 12px;border-bottom:1px solid var(--line);cursor:pointer}
.lr:last-child{border:0}
.lr:hover{background:var(--surface2)}
.lr .n{flex:1;min-width:0}
.lr .n b{display:block;font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.lr .n small{color