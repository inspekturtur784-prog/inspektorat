{{-- PROFIL-REDESIGN-V1 --}}
@extends('layouts.app')

@section('title', 'Profil Inspektorat — Inspektorat Kota Mojokerto')
@section('meta_description', 'Profil Inspektorat Kota Mojokerto: tentang Inspektorat, kedudukan, peran, tujuan, fungsi, serta visi dan misi.')

@section('content')

<style>
.pf{--nv:var(--navy,#0f2240);--n1:#0a1629;--n2:#122a4d;--gd:#c8a96a;--gs:#e4d3a6;--iv:#f6f2e9;--ln:#e7e1d3;--mt:#5b6678;--sf:Georgia,'Times New Roman',serif;color:#1b2a41}
.pf *{box-sizing:border-box}
.pf-w{width:min(1180px,100% - 48px);margin-inline:auto;position:relative}
.pf-eb{display:inline-flex;align-items:center;gap:12px;font:600 12px/1 ui-monospace,Consolas,monospace;letter-spacing:.16em;text-transform:uppercase;color:#a8883f}
.pf-eb::before{content:"";width:28px;height:1px;background:currentColor}
.pf-dk .pf-eb,.pf-eb-l{color:var(--gd)}
.pf h2{font-size:clamp(26px,3.4vw,40px);line-height:1.15;margin:16px 0 0;color:var(--nv)}
.pf-dk h2{color:#fff}
.pf-sec{padding:clamp(64px,8vw,110px) 0;scroll-margin-top:130px}
.pf-iv{background:var(--iv)}
.pf-js .pf-r{opacity:0;transform:translateY(28px);transition:opacity .8s ease,transform .8s cubic-bezier(.2,.7,.2,1);transition-delay:var(--d,0ms)}
.pf-js .pf-r.in{opacity:1;transform:none}
@media (prefers-reduced-motion:no-preference){html{scroll-behavior:smooth}}
@media (prefers-reduced-motion:reduce){.pf *{animation:none!important;transition:none!important}.pf-js .pf-r{opacity:1;transform:none}}

/* HERO */
.pf-hero{position:relative;overflow:hidden;color:#fff;padding:clamp(70px,10vw,130px) 0 clamp(60px,8vw,104px);background:radial-gradient(900px 420px at 88% -10%,rgba(200,169,106,.2),transparent 62%),linear-gradient(160deg,var(--n2),var(--n1))}
.pf-orn{position:absolute;pointer-events:none;border:1px solid rgba(200,169,106,.28);border-radius:50%}
.pf-o1{width:540px;height:540px;right:-150px;top:-170px}
.pf-o2{width:350px;height:350px;right:-55px;top:-75px;border-color:rgba(200,169,106,.16)}
.pf-o3{width:140px;height:140px;right:14%;bottom:-48px;border-radius:0;transform:rotate(45deg);animation:pf-fl 12s ease-in-out infinite}
@keyframes pf-fl{50%{transform:rotate(45deg) translateY(-18px)}}
.pf-hero h1{color:#fff;font-size:clamp(40px,6.4vw,78px);line-height:1.04;margin:20px 0 24px;letter-spacing:-.012em}
.pf-js .pf-wd{display:inline-block;overflow:hidden;vertical-align:top;padding-bottom:.14em;margin-bottom:-.14em}
.pf-js .pf-wd>span{display:inline-block;transform:translateY(108%);transition:transform .95s cubic-bezier(.2,.7,.2,1);transition-delay:calc(var(--i)*120ms + 150ms)}
.pf-hero.go .pf-wd>span{transform:none}
.pf-hl{display:block;height:2px;width:0;background:linear-gradient(90deg,var(--gd),var(--gs));transition:width 1.1s .5s cubic-bezier(.2,.7,.2,1)}
.pf-hero.go .pf-hl{width:88px}
.pf-hp{max-width:58ch;margin:26px 0 0;font-size:clamp(16px,1.5vw,18.5px);line-height:1.75;color:rgba(255,255,255,.78)}

/* NAV BAB */
.pf-nav{position:sticky;top:var(--pf-top,0px);z-index:30;background:rgba(255,255,255,.92);backdrop-filter:blur(10px);-webkit-backdrop-filter:blur(10px);border-bottom:1px solid var(--ln)}
.pf-nav ul{display:flex;gap:4px;list-style:none;margin:0;padding:0;overflow-x:auto;scrollbar-width:none}
.pf-nav ul::-webkit-scrollbar{display:none}
.pf-nav a{position:relative;display:block;padding:17px 18px;font-size:14px;font-weight:600;color:var(--mt);white-space:nowrap;text-decoration:none;transition:color .3s}
.pf-nav a::after{content:"";position:absolute;left:18px;right:18px;bottom:0;height:2px;background:var(--gd);transform:scaleX(0);transform-origin:left;transition:transform .4s cubic-bezier(.2,.7,.2,1)}
.pf-nav a:hover,.pf-nav a.on{color:var(--nv)}
.pf-nav a.on::after{transform:scaleX(1)}

/* TENTANG */
.pf-about{display:grid;grid-template-columns:minmax(0,5fr) minmax(0,7fr);gap:clamp(28px,6vw,88px);align-items:start}
.pf-lead{margin:0;font-family:var(--pf-serif,var(--sf));font-size:clamp(19px,2vw,25px);line-height:1.6;color:var(--nv);padding-left:26px;border-left:2px solid var(--gd)}
.pf-cards{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:22px;margin-top:clamp(40px,5vw,64px)}
.pf-card{position:relative;overflow:hidden;background:var(--iv);border:1px solid var(--ln);border-radius:20px;padding:34px 30px 32px}
.pf-card::before{content:"";position:absolute;left:0;top:0;height:3px;width:100%;background:linear-gradient(90deg,var(--gd),var(--gs));transform:scaleX(.18);transform-origin:left;transition:transform .6s cubic-bezier(.2,.7,.2,1)}
.pf-card:hover::before{transform:scaleX(1)}
.pf-card:hover{transform:translateY(-6px);box-shadow:0 22px 44px -22px rgba(15,34,64,.35);transition-delay:0ms;transition-duration:.35s}
.pf-no{display:block;font-family:var(--pf-serif,var(--sf));font-size:44px;line-height:1;color:var(--gd);opacity:.9;margin-bottom:22px}
.pf-card h3{margin:0 0 12px;font-size:22px;color:var(--nv)}
.pf-card p{margin:0;font-size:15px;line-height:1.75;color:var(--mt)}
.pf-note{margin:26px 0 0;font-size:13.5px;color:var(--mt)}
.pf-note a{color:var(--nv);text-decoration:underline;text-underline-offset:3px}

/* VISI MISI */
.pf-dk{position:relative;overflow:hidden;color:#fff;background:radial-gradient(800px 380px at 8% 0%,rgba(200,169,106,.14),transparent 60%),linear-gradient(165deg,var(--n2),var(--n1))}
.pf-vm{display:grid;grid-template-columns:minmax(0,6fr) minmax(0,6fr);gap:clamp(32px,6vw,84px);margin-top:clamp(40px,5vw,64px);align-items:start}
.pf-lb{display:inline-block;font:600 12px/1 ui-monospace,Consolas,monospace;letter-spacing:.16em;text-transform:uppercase;color:var(--gd);padding:8px 14px;border:1px solid rgba(200,169,106,.4);border-radius:999px;margin-bottom:26px}
.pf-visi{position:relative;margin:0;font-family:var(--pf-serif,var(--sf));font-style:italic;font-size:clamp(24px,3vw,38px);line-height:1.38;color:#fff}
.pf-visi{padding-top:38px}
.pf-visi::before{content:"\201C";position:absolute;left:-6px;top:-22px;font-size:130px;line-height:1;color:var(--gd);opacity:.35}
.pf-ml{list-style:none;margin:0;padding:0;counter-reset:m}
.pf-ml li{counter-increment:m;position:relative;padding:20px 0 20px 64px;border-bottom:1px solid rgba(255,255,255,.12);font-size:16px;line-height:1.7;color:rgba(255,255,255,.86)}
.pf-ml li:first-child{padding-top:4px}
.pf-ml li:first-child::before{top:2px}
.pf-ml li::before{content:counter(m,decimal-leading-zero);position:absolute;left:0;top:18px;width:42px;height:42px;display:grid;place-items:center;border:1px solid rgba(200,169,106,.5);border-radius:50%;font:600 13px/1 ui-monospace,Consolas,monospace;color:var(--gd);transition:background .3s,color .3s}
.pf-ml li:hover::before{background:var(--gd);color:var(--n1)}
/* VISI MISI: penyempurnaan */
#visi-misi .pf-vm{grid-template-columns:minmax(0,5fr) minmax(0,6fr);gap:clamp(36px,6vw,88px);margin-top:clamp(36px,4.5vw,56px)}
#visi-misi .pf-lb{font:600 11.5px/1 'Plus Jakarta Sans',system-ui,sans-serif;letter-spacing:.18em;margin-bottom:28px}
#visi-misi .pf-visi{padding-top:42px;font-family:'Plus Jakarta Sans',system-ui,sans-serif;font-style:normal;font-weight:600;font-size:clamp(21px,2.1vw,27px);line-height:1.5;letter-spacing:-.012em;color:#fbf8f1;text-wrap:balance}
#visi-misi .pf-visi::before{top:-6px;left:-2px;font-family:'Plus Jakarta Sans',system-ui,sans-serif;font-size:84px;font-weight:600;line-height:1;opacity:.55}
#visi-misi .pf-ml li{padding:24px 0 24px 64px;border-bottom:1px solid rgba(255,255,255,.1);font-family:'Plus Jakarta Sans',system-ui,sans-serif;font-size:16px;font-weight:400;line-height:1.7;color:rgba(255,255,255,.88)}
#visi-misi .pf-ml li:first-child{padding-top:4px}
#visi-misi .pf-ml li:last-child{border-bottom:0;padding-bottom:0}
#visi-misi .pf-ml li::before{top:22px;font:600 12.5px/1 'Plus Jakarta Sans',system-ui,sans-serif}
#visi-misi .pf-ml li:first-child::before{top:2px}
@media (prefers-reduced-motion:no-preference){
.pf-js #visi-misi .pf-ml li.pf-r{transform:translateY(14px);transition-duration:.6s}
.pf-js #visi-misi .pf-ml li.pf-r.in{opacity:1;transform:none}
}
@media (max-width:900px){
#visi-misi .pf-vm{grid-template-columns:1fr;gap:44px}
#visi-misi .pf-visi{font-size:clamp(20px,3.4vw,26px)}
}
@media (max-width:560px){
#visi-misi .pf-visi{font-size:21px}
#visi-misi .pf-ml li{padding-left:56px}
#visi-misi .pf-ml li:first-child{padding-top:4px}
}

/* VISI MISI: penyempurnaan akhir */
#visi-misi .pf-vm > div > .pf-lb{display:block;width:fit-content;margin:0 0 28px;line-height:1}
#visi-misi .pf-visi{padding-top:40px;font-weight:500;line-height:1.58;letter-spacing:-.01em}
#visi-misi .pf-visi::before{top:-4px;left:-2px;font-size:72px;font-weight:500;opacity:.5}
#visi-misi .pf-ml{padding-top:40px}
#visi-misi .pf-ml li{color:rgba(255,255,255,.88)}
@media (max-width:900px){
#visi-misi .pf-ml{padding-top:0}
#visi-misi .pf-visi{padding-top:36px;line-height:1.55}
}
@media (max-width:560px){
#visi-misi .pf-visi{padding-top:34px}
#visi-misi .pf-visi::before{font-size:60px}
}

/* VISI MISI: redesain editorial */
#visi-misi .pf-vm{display:grid;grid-template-columns:minmax(0,5fr) minmax(0,7fr);gap:clamp(28px,4vw,64px);align-items:stretch}
#visi-misi .pf-vm>div{position:relative;min-width:0}
#visi-misi .pf-vm>div:first-child{padding:clamp(28px,3.4vw,52px);border:1px solid rgba(201,162,75,.30);border-radius:20px;background:linear-gradient(160deg,rgba(255,255,255,.08),rgba(255,255,255,.02));box-shadow:0 24px 60px -30px rgba(0,0,0,.55);overflow:hidden}
#visi-misi .pf-vm>div:first-child::after{content:"";position:absolute;top:0;left:clamp(28px,3.4vw,52px);width:64px;height:3px;border-radius:0 0 3px 3px;background:linear-gradient(90deg,#c9a24b,#e8cf8e)}
#visi-misi .pf-vm>div:last-child{padding:clamp(8px,1vw,16px) 0}
#visi-misi .pf-vm > div > .pf-lb{display:block;width:fit-content;margin:0 0 26px;line-height:1;letter-spacing:.24em;text-transform:uppercase}
#visi-misi .pf-vm .pf-visi{padding-top:48px;font-family:"Playfair Display",Georgia,"Times New Roman",serif;font-style:normal;font-weight:500;font-size:clamp(22px,2.3vw,30px);line-height:1.5;letter-spacing:-.005em}
#visi-misi .pf-vm .pf-visi::before{top:-8px;left:-2px;font-size:96px;line-height:1;font-weight:500;color:#c9a24b;opacity:.35}
#visi-misi .pf-vm .pf-ml{padding-top:0}
#visi-misi .pf-vm .pf-ml li{padding-top:20px;padding-bottom:20px;border-bottom:1px solid rgba(255,255,255,.10);color:rgba(255,255,255,.88);transition:transform .35s cubic-bezier(.2,.7,.2,1),color .25s ease}
#visi-misi .pf-vm .pf-ml li:last-child{border-bottom:0}
#visi-misi .pf-vm .pf-ml li:hover{transform:translateX(6px);color:#fff}
@keyframes vmNaik{from{opacity:0;transform:translateY(26px)}to{opacity:1;transform:none}}
@supports (animation-timeline:view()){
#visi-misi .pf-vm>div:first-child{animation:vmNaik both linear;animation-timeline:view();animation-range:entry 0% entry 45%}
#visi-misi .pf-vm .pf-ml li{animation:vmNaik both linear;animation-timeline:view();animation-range:entry 5% entry 55%}
}
@media (max-width:900px){
#visi-misi .pf-vm{grid-template-columns:minmax(0,1fr);gap:28px}
#visi-misi .pf-vm>div:first-child{padding:28px 24px}
#visi-misi .pf-vm>div:first-child::after{left:24px}
#visi-misi .pf-vm .pf-visi{padding-top:42px;font-size:clamp(20px,4.2vw,26px)}
}
@media (max-width:560px){
#visi-misi .pf-vm .pf-visi::before{font-size:72px}
#visi-misi .pf-vm .pf-ml li:hover{transform:none}
}
@media (prefers-reduced-motion:reduce){
#visi-misi .pf-vm>div:first-child,#visi-misi .pf-vm .pf-ml li{animation:none!important;transition:none!important}
#visi-misi .pf-vm .pf-ml li:hover{transform:none}
}

/* VISI MISI: redesain editorial */
#visi-misi .pf-vm{display:grid;grid-template-columns:minmax(0,5fr) minmax(0,7fr);gap:clamp(28px,4vw,64px);align-items:stretch}
#visi-misi .pf-vm>div{position:relative;min-width:0}
#visi-misi .pf-vm>div:first-child{padding:clamp(28px,3.4vw,52px);border:1px solid rgba(201,162,75,.30);border-radius:20px;background:linear-gradient(160deg,rgba(255,255,255,.08),rgba(255,255,255,.02));box-shadow:0 24px 60px -30px rgba(0,0,0,.55);overflow:hidden}
#visi-misi .pf-vm>div:first-child::after{content:"";position:absolute;top:0;left:clamp(28px,3.4vw,52px);width:64px;height:3px;border-radius:0 0 3px 3px;background:linear-gradient(90deg,#c9a24b,#e8cf8e)}
#visi-misi .pf-vm>div:last-child{padding:clamp(8px,1vw,16px) 0}
#visi-misi .pf-vm > div > .pf-lb{display:block;width:fit-content;margin:0 0 26px;line-height:1;letter-spacing:.24em;text-transform:uppercase}
#visi-misi .pf-vm .pf-visi{padding-top:48px;font-family:"Playfair Display",Georgia,"Times New Roman",serif;font-style:normal;font-weight:500;font-size:clamp(22px,2.3vw,30px);line-height:1.5;letter-spacing:-.005em}
#visi-misi .pf-vm .pf-visi::before{top:-8px;left:-2px;font-size:96px;line-height:1;font-weight:500;color:#c9a24b;opacity:.35}
#visi-misi .pf-vm .pf-ml{padding-top:0}
#visi-misi .pf-vm .pf-ml li{padding-top:20px;padding-bottom:20px;border-bottom:1px solid rgba(255,255,255,.10);color:rgba(255,255,255,.88);transition:transform .35s cubic-bezier(.2,.7,.2,1),color .25s ease}
#visi-misi .pf-vm .pf-ml li:last-child{border-bottom:0}
#visi-misi .pf-vm .pf-ml li:hover{transform:translateX(6px);color:#fff}
@keyframes vmNaik{from{opacity:0;transform:translateY(26px)}to{opacity:1;transform:none}}
@supports (animation-timeline:view()){
#visi-misi .pf-vm>div:first-child{animation:vmNaik both linear;animation-timeline:view();animation-range:entry 0% entry 45%}
#visi-misi .pf-vm .pf-ml li{animation:vmNaik both linear;animation-timeline:view();animation-range:entry 5% entry 55%}
}
@media (max-width:900px){
#visi-misi .pf-vm{grid-template-columns:minmax(0,1fr);gap:28px}
#visi-misi .pf-vm>div:first-child{padding:28px 24px}
#visi-misi .pf-vm>div:first-child::after{left:24px}
#visi-misi .pf-vm .pf-visi{padding-top:42px;font-size:clamp(20px,4.2vw,26px)}
}
@media (max-width:560px){
#visi-misi .pf-vm .pf-visi::before{font-size:72px}
#visi-misi .pf-vm .pf-ml li:hover{transform:none}
}
@media (prefers-reduced-motion:reduce){
#visi-misi .pf-vm>div:first-child,#visi-misi .pf-vm .pf-ml li{animation:none!important;transition:none!important}
#visi-misi .pf-vm .pf-ml li:hover{transform:none}
}

/* VISI MISI: v4 dinamis */
#visi-misi .pf-vm>div:first-child{border-radius:28px 28px 28px 6px;background:radial-gradient(circle at 100% 100%,rgba(201,162,75,.10) 0,transparent 46%),linear-gradient(160deg,rgba(255,255,255,.07),rgba(255,255,255,.015))}
#visi-misi .pf-vm .pf-visi{color:rgba(255,255,255,.88)}
#visi-misi .pf-vm .pf-visi::first-line{font-weight:600;color:#fff}
#visi-misi .pf-vm .pf-ml li{position:relative;isolation:isolate}
#visi-misi .pf-vm .pf-ml li::after{content:"";position:absolute;inset:4px -16px;z-index:-1;border-radius:16px;background:rgba(255,255,255,.05);border:1px solid rgba(201,162,75,.28);opacity:0;transform:scale(.98);transition:opacity .3s ease,transform .3s ease;pointer-events:none}
#visi-misi .pf-vm .pf-ml li:hover::after{opacity:1;transform:none}
@keyframes vmKiri{from{opacity:0;transform:translateX(-24px)}to{opacity:1;transform:none}}
@keyframes vmKanan{from{opacity:0;transform:translateX(24px)}to{opacity:1;transform:none}}
@supports (animation-timeline:view()){
#visi-misi .pf-vm>div:first-child{animation-name:vmKiri}
#visi-misi .pf-vm .pf-ml li{animation-name:vmKanan}
}
@media (min-width:901px){
#visi-misi .pf-vm{align-items:start}
#visi-misi .pf-vm>div:first-child{position:sticky;top:96px}
#visi-misi .pf-vm .pf-ml li:nth-child(even){margin-left:clamp(12px,2.4vw,36px)}
}
@media (max-width:900px){
#visi-misi .pf-vm>div:first-child{border-radius:22px 22px 22px 6px}
#visi-misi .pf-vm .pf-ml li::after{inset:4px -10px}
}
@media (prefers-reduced-motion:reduce){
#visi-misi .pf-vm .pf-ml li::after{transition:none}
}

/* VISI MISI: v5 formal */
#visi-misi .pf-vm{grid-template-columns:minmax(0,5fr) minmax(0,7fr);gap:clamp(40px,6vw,96px);align-items:start}
#visi-misi .pf-vm>div:first-child,
#visi-misi .pf-vm>div:last-child{position:relative;top:auto;padding:28px 0 0;border:0;border-top:1px solid rgba(255,255,255,.16);border-radius:0;box-shadow:none;background:linear-gradient(#c9a24b,#c9a24b) 0 0/56px 2px no-repeat;translate:none;overflow:visible}
#visi-misi .pf-vm>div:first-child:hover{border-color:rgba(255,255,255,.16);box-shadow:none;translate:none}
#visi-misi .pf-vm>div:first-child::after{display:none}
#visi-misi .pf-vm .pf-visi{padding-top:0;font-weight:500;font-size:clamp(22px,2.2vw,30px);line-height:1.5;letter-spacing:-.015em;color:#fff}
#visi-misi .pf-vm .pf-visi::first-line{font-weight:inherit;color:inherit}
#visi-misi .pf-vm .pf-visi::before{display:none}
#visi-misi .pf-vm .pf-ml{padding-top:0}
#visi-misi .pf-vm .pf-ml li{margin-left:0;padding-top:18px;padding-bottom:18px;border-bottom:1px solid rgba(255,255,255,.10);color:rgba(255,255,255,.9);font-size:clamp(15px,1.2vw,17px);line-height:1.7;translate:none}
#visi-misi .pf-vm .pf-ml li:first-child{padding-top:0}
#visi-misi .pf-vm .pf-ml li:last-child{border-bottom:0}
#visi-misi .pf-vm .pf-ml li:nth-child(even){margin-left:0}
#visi-misi .pf-vm .pf-ml li::after{display:none}
#visi-misi .pf-vm .pf-ml li:hover{translate:none;color:#fff}
@supports (animation-timeline:view()){
#visi-misi .pf-vm>div:first-child{animation-name:vmLembut}
#visi-misi .pf-vm .pf-ml li{animation-name:vmLembut}
}
@media (min-width:761px) and (max-width:900px){
#visi-misi .pf-vm{grid-template-columns:minmax(0,5fr) minmax(0,6fr);gap:32px}
#visi-misi .pf-vm .pf-visi{font-size:clamp(19px,2.6vw,23px)}
#visi-misi .pf-vm .pf-ml li{font-size:15px}
}
@media (max-width:760px){
#visi-misi .pf-vm{grid-template-columns:minmax(0,1fr);gap:40px}
#visi-misi .pf-vm .pf-visi{font-size:20px;line-height:1.55}
#visi-misi .pf-vm .pf-ml li{font-size:15px}
}

/* TUGAS FUNGSI */
.pf-tp{position:relative;margin-top:clamp(32px,4vw,48px);padding:clamp(28px,4vw,46px);background:var(--iv);border:1px solid var(--ln);border-radius:22px}
.pf-tp::before{content:"";position:absolute;left:0;top:26px;bottom:26px;width:3px;border-radius:3px;background:var(--gd)}
.pf-tp .pf-lb{color:#a8883f;border-color:var(--ln);margin-bottom:18px}
.pf-tp p{margin:0;max-width:72ch;font-family:var(--pf-serif,var(--sf));font-size:clamp(18px,1.8vw,22px);line-height:1.7;color:var(--nv)}
.pf-sub{margin:clamp(48px,6vw,72px) 0 28px}
.pf-sub h3{margin:14px 0 0;font-size:clamp(22px,2.4vw,28px);color:var(--nv)}
.pf-fg{display:grid;grid-template-columns:repeat(auto-fill,minmax(270px,1fr));gap:22px}
.pf-fc{position:relative;background:#fff;border:1px solid var(--ln);border-radius:20px;padding:30px 28px;overflow:hidden}
.pf-fc:hover{transform:translateY(-6px);border-color:var(--gd);box-shadow:0 22px 44px -24px rgba(15,34,64,.35);transition-delay:0ms;transition-duration:.35s}
.pf-fc .pf-no{position:absolute;right:22px;top:16px;font-size:34px;margin:0;opacity:.28}
.pf-ic{width:52px;height:52px;display:grid;place-items:center;border-radius:14px;background:var(--nv);color:var(--gs);margin-bottom:22px;transition:transform .4s}
.pf-ic svg{width:24px;height:24px}
.pf-fc:hover .pf-ic{transform:rotate(-6deg) scale(1.06)}
.pf-fc h3{margin:0 0 10px;font-size:19px;color:var(--nv)}
.pf-fc p{margin:0;font-size:14.5px;line-height:1.75;color:var(--mt)}
.pf-empty{color:var(--mt)}

/* TUGAS FUNGSI: redesain */
.pf-tp{padding:clamp(32px,5vw,64px);background:linear-gradient(150deg,var(--n2),var(--n1));border:1px solid rgba(200,169,106,.3);border-radius:24px;overflow:hidden}
.pf-tp::before{left:clamp(32px,5vw,64px);right:auto;top:0;bottom:auto;width:72px;height:3px;border-radius:0 0 3px 3px;background:linear-gradient(90deg,var(--gd),var(--gs))}
.pf-tp .pf-lb{color:var(--gs);border-color:rgba(200,169,106,.4);margin-bottom:24px}
.pf-tp p{max-width:58ch;font-size:clamp(19px,2vw,26px);line-height:1.6;font-weight:500;letter-spacing:-.005em;color:var(--iv,#f7f3ea)}
.pf-fg{grid-template-columns:repeat(4,minmax(0,1fr));gap:clamp(32px,4vw,48px) clamp(24px,3vw,40px)}
.pf-fg .pf-fc{padding:88px 4px 8px 0;background:none;border:0;border-top:1px solid var(--ln);border-radius:0;overflow:visible}
.pf-fg .pf-fc::before{content:"";position:absolute;left:0;top:-1px;width:48px;height:2px;background:var(--gd);transition:width .5s cubic-bezier(.2,.7,.2,1)}
.pf-fg .pf-fc:hover{transform:none;border-color:var(--ln);box-shadow:none}
.pf-fg .pf-fc:hover::before{width:100%}
.pf-fg .pf-fc .pf-no{left:0;right:auto;top:26px;font-size:42px;line-height:1;opacity:1;color:#a8883f}
.pf-fg .pf-fc .pf-ic{position:absolute;right:0;top:24px;width:46px;height:46px;margin:0;border-radius:50%;background:transparent;border:1px solid var(--ln);color:var(--nv);transition:background .3s,color .3s,border-color .3s}
.pf-fg .pf-fc:hover .pf-ic{transform:none;background:var(--nv);color:var(--gs);border-color:var(--nv)}
.pf-fg .pf-fc h3{font-size:19px;line-height:1.35;margin:0 0 12px}
.pf-fg .pf-fc p{font-size:15px}
@media (max-width:1020px){
.pf-fg{grid-template-columns:repeat(2,minmax(0,1fr))}
}
@media (max-width:600px){
.pf-fg{grid-template-columns:minmax(0,1fr)}
.pf-fg .pf-fc{padding-bottom:12px}
}
@media (prefers-reduced-motion:reduce){
.pf-fg .pf-fc::before,.pf-fg .pf-fc .pf-ic{transition:none}
}

/* STRUKTUR */
.pf-sh p{margin:14px 0 0;max-width:60ch;color:var(--mt);line-height:1.7}
.pf-chart{display:flex;flex-direction:column;align-items:center;margin:clamp(40px,5vw,60px) 0}
.pf-top{position:relative;margin-bottom:22px;padding:18px 36px;background:var(--nv);color:#fff;border-radius:14px;font-weight:600;text-align:center;box-shadow:0 18px 36px -18px rgba(15,34,64,.6)}
.pf-top::after,.pf-bn::before{content:"";position:absolute;width:1px;background:var(--gd);transform:scaleY(0);transform-origin:top;transition:transform .5s ease}
.pf-top::after{left:50%;top:100%;height:22px}
.pf-chart.in .pf-top::after{transform:none;transition-delay:.4s}
.pf-branch{position:relative;display:grid;grid-template-columns:repeat(var(--n,6),minmax(0,1fr));gap:14px;width:100%;padding-top:22px}
.pf-branch::before{content:"";position:absolute;top:0;left:calc(50% / var(--n,6));right:calc(50% / var(--n,6));height:1px;background:var(--gd);transform:scaleX(0);transition:transform .9s .8s cubic-bezier(.2,.7,.2,1)}
.pf-chart.in .pf-branch::before{transform:none}
.pf-bn{position:relative;padding:16px 12px;background:#fff;border:1px solid var(--ln);border-radius:12px;text-align:center;font-size:14px;font-weight:600;color:var(--nv);opacity:0;transform:translateY(14px);transition:opacity .6s,transform .6s,border-color .3s,box-shadow .3s;transition-delay:calc(var(--i)*90ms + 1.1s)}
.pf-bn::before{left:50%;top:-22px;height:22px;transition-delay:calc(var(--i)*90ms + 1s)}
.pf-chart.in .pf-bn{opacity:1;transform:none}
.pf-chart.in .pf-bn::before{transform:none}
.pf-bn:hover{border-color:var(--gd);box-shadow:0 12px 24px -14px rgba(15,34,64,.4)}
.pf-acc{display:grid;gap:12px;max-width:900px;margin-inline:auto}
.pf-item{background:#fff;border:1px solid var(--ln);border-radius:16px;transition:border-color .3s,box-shadow .3s}
.pf-item:hover,.pf-item[open]{border-color:var(--gd)}
.pf-item[open]{box-shadow:0 16px 34px -22px rgba(15,34,64,.35)}
.pf-item summary{display:flex;align-items:center;justify-content:space-between;gap:16px;padding:20px 24px;cursor:pointer;list-style:none;font-weight:600;font-size:16.5px;color:var(--nv)}
.pf-item summary::-webkit-details-marker{display:none}
.pf-tg{flex:none;width:32px;height:32px;display:grid;place-items:center;border:1px solid var(--gd);border-radius:50%;color:#a8883f;font-size:18px;line-height:1;transition:transform .35s,background .3s,color .3s}
.pf-item[open] .pf-tg{transform:rotate(45deg);background:var(--gd);color:var(--n1)}
.pf-ib{padding:0 24px 24px;font-size:15px;line-height:1.75;color:var(--mt)}
.pf-ib p{margin:10px 0 0}
.pf-ib strong{color:var(--nv)}
.pf-ch{display:inline-block;margin:4px 6px 4px 0;padding:6px 12px;border-radius:999px;background:var(--iv);border:1px solid var(--ln);font-size:13.5px;color:var(--nv)}
.pf-dl{display:inline-flex;align-items:center;gap:8px;margin-top:16px;font-weight:600;color:var(--nv);text-decoration:none;border-bottom:1px solid var(--gd);padding-bottom:2px}
.pf-dl svg{width:16px;height:16px;transition:transform .3s}
.pf-dl:hover svg{transform:translateX(5px)}
.pf-sn{margin:26px auto 0;max-width:900px;font-size:13px;color:var(--mt)}
.pf-sn a{color:var(--nv);text-decoration:underline;text-underline-offset:3px}

/* BAGIAN LAIN */
.pf-more{display:flex;align-items:center;gap:26px;max-width:620px;padding:30px;border-radius:22px;color:#fff;text-decoration:none;background:linear-gradient(150deg,var(--n2),var(--n1));border:1px solid rgba(200,169,106,.3);transition:transform .35s,box-shadow .35s}
.pf-more:hover{transform:translateY(-5px);box-shadow:0 26px 48px -24px rgba(10,22,41,.7)}
.pf-more .pf-ic{background:rgba(200,169,106,.14);border:1px solid rgba(200,169,106,.4);margin:0;flex:none}
.pf-more h3{margin:0 0 6px;font-size:21px;color:#fff}
.pf-more p{margin:0 0 12px;font-size:14.5px;line-height:1.65;color:rgba(255,255,255,.75)}
.pf-more span.pf-dl{color:var(--gs);border-color:var(--gd);margin:0}

@media (max-width:900px){
.pf-about,.pf-vm{grid-template-columns:1fr}
.pf-cards{grid-template-columns:1fr}
.pf-visi::before{top:-22px}
.pf-chart{align-items:stretch}
.pf-top{align-self:flex-start}
.pf-top::after{left:0}
.pf-branch{grid-template-columns:1fr;padding:0 0 0 24px;gap:10px}
.pf-branch::before{left:0;right:auto;top:0;bottom:22px;width:1px;height:auto;transform:scaleY(0);transform-origin:top}
.pf-chart.in .pf-branch::before{transform:none}
.pf-bn{text-align:left;padding:14px 16px}
.pf-bn::before{left:-24px;top:50%;width:24px;height:1px;transform:scaleX(0);transform-origin:left}
.pf-chart.in .pf-bn::before{transform:none}
.pf-more{flex-direction:column;align-items:flex-start}
}
@media (max-width:560px){.pf-nav a{padding:15px 13px}.pf-nav a::after{left:13px;right:13px}.pf-item summary{padding:17px 18px}.pf-ib{padding:0 18px 20px}}
</style>

<div class="pf">
<script>document.documentElement.classList.add('pf-js')</script>

{{-- ============ HERO ============ --}}
<section class="pf-hero">
    <i class="pf-orn pf-o1"></i><i class="pf-orn pf-o2"></i><i class="pf-orn pf-o3"></i>
    <div class="pf-w">
        <span class="pf-eb pf-eb-l pf-r">Tentang Kami</span>
        <h1>Profil Inspektorat</h1>
        <span class="pf-hl"></span>
        <p class="pf-hp pf-r" style="--d:500ms">
            Kenali lebih jauh Inspektorat Kota Mojokerto — mulai dari kedudukan,
            peran, tujuan, fungsi, hingga visi dan misi yang kami jalankan.
        </p>
    </div>
</section>

{{-- ============ NAVIGASI BAB ============ --}}
<nav class="pf-nav" aria-label="Navigasi bab profil">
    <div class="pf-w">
        <ul>
            <li><a href="#tentang">Tentang</a></li>
            <li><a href="#visi-misi">Visi &amp; Misi</a></li>
            <li><a href="#tugas-fungsi">Tugas &amp; Fungsi</a></li>
            <li><a href="#struktur-organisasi">Struktur</a></li>
        </ul>
    </div>
</nav>

{{-- ============ A. TENTANG INSPEKTORAT ============ --}}
<section class="pf-sec" id="tentang">
    <div class="pf-w">
        <div class="pf-about">
            <div class="pf-r">
                <span class="pf-eb">A. Tentang Inspektorat</span>
                <h2>Apa itu Inspektorat?</h2>
            </div>
            <p class="pf-lead pf-r" style="--d:120ms">{{ $p['tentang_intro'] ?? '' }}</p>
        </div>

        <div class="pf-cards" data-stagger>
            <div class="pf-card pf-r">
                <span class="pf-no">01</span>
                <h3>Kedudukan</h3>
                <p>{{ $p['kedudukan'] ?? '' }}</p>
            </div>
            <div class="pf-card pf-r">
                <span class="pf-no">02</span>
                <h3>Peran</h3>
                <p>{{ $p['peran'] ?? '' }}</p>
            </div>
            <div class="pf-card pf-r">
                <span class="pf-no">03</span>
                <h3>Tujuan</h3>
                <p>{{ $p['tujuan'] ?? '' }}</p>
            </div>
        </div>
        <p class="pf-note pf-r">
            Penjelasan lengkap Fungsi ada di bagian <a href="#tugas-fungsi">Tugas &amp; Fungsi</a> di bawah.
        </p>
    </div>
</section>

{{-- ============ B. VISI & MISI ============ --}}
<section class="pf-sec pf-dk" id="visi-misi">
    <i class="pf-orn" style="width:420px;height:420px;right:-160px;bottom:-190px"></i>
    <div class="pf-w">
        <div class="pf-r">
            <span class="pf-eb">B. Visi &amp; Misi</span>
            <h2>Arah yang kami tuju</h2>
            <p style="margin:14px 0 0;max-width:60ch;color:rgba(255,255,255,.72);line-height:1.7">Landasan kerja Inspektorat Kota Mojokerto dalam menjalankan tugas pengawasan.</p>
        </div>

        <div class="pf-vm">
            <div class="pf-r">
                <span class="pf-lb">Visi</span>
                <blockquote class="pf-visi">{{ $p['visi'] ?? '' }}</blockquote>
            </div>
            <div>
                <span class="pf-lb pf-r">Misi</span>
                <ol class="pf-ml" data-stagger>
                    @foreach ($misiList as $misi)
                        @if (trim($misi) !== '')
                            <li class="pf-r">{{ preg_replace('/^\s*\d+\s*[\.\)]\s*/', '', $misi) }}</li>
                        @endif
                    @endforeach
                </ol>
            </div>
        </div>
    </div>
</section>

<script>
(function () {
    var list = document.querySelector('#visi-misi .pf-ml');
    if (!list) return;
    var items = list.querySelectorAll('li');
    function showAll() { Array.prototype.forEach.call(items, function (li) { li.classList.add('in'); }); }
    if (!('IntersectionObserver' in window)) { showAll(); return; }
    var io = new IntersectionObserver(function (es) {
        if (es[0].isIntersecting) { showAll(); io.disconnect(); }
    }, { threshold: 0.05 });
    io.observe(list);
})();
</script>

{{-- ============ C. TUGAS & FUNGSI ============ --}}
<section class="pf-sec" id="tugas-fungsi">
    <div class="pf-w">
        <div class="pf-sh pf-r">
            <span class="pf-eb">C. Tugas &amp; Fungsi</span>
            <h2>Apa yang kami kerjakan</h2>
            <p>Penjabaran tugas pokok dan fungsi yang dijalankan Inspektorat.</p>
        </div>

        <div class="pf-tp pf-r">
            <span class="pf-lb">Tugas Pokok</span>
            <p>{{ $p['tugas_pokok'] ?? '' }}</p>
        </div>

        <div class="pf-sub pf-r">
            <span class="pf-eb">Fungsi</span>
            <h3>Fungsi utama kami</h3>
        </div>

        @if ($tugasFungsiList->isEmpty())
            <p class="pf-empty">Belum ada kartu Fungsi. Tambahkan lewat panel Admin.</p>
        @else
            <div class="pf-fg" data-stagger>
                @foreach ($tugasFungsiList as $item)
                    <div class="pf-fc pf-r">
                        <span class="pf-no">{{ str_pad($loop->iteration, 2, '0', STR_PAD_LEFT) }}</span>
                        <div class="pf-ic">
                            @include('partials.icon', ['key' => $item->icon])
                        </div>
                        <h3>{{ $item->judul }}</h3>
                        <p>{{ $item->deskripsi }}</p>
                    </div>
                @endforeach
            </div>
        @endif
    </div>
</section>

{{-- ============ D. STRUKTUR ORGANISASI ============ --}}
<section class="pf-sec pf-iv" id="struktur-organisasi">
    <div class="pf-w">
        <div class="pf-sh pf-r" style="text-align:center">
            <span class="pf-eb">D. Struktur Organisasi</span>
            <h2>Susunan organisasi Inspektorat</h2>
            <p style="margin-inline:auto">Klik salah satu bagian untuk melihat detail tugasnya — bukan sekadar bagan gambar.</p>
        </div>

        @php
            $top = $strukturList->firstWhere('is_top', true);
            $branch = $strukturList->where('is_top', false);
        @endphp

        @if ($strukturList->isEmpty())
            <p class="pf-empty" style="margin-top:32px">Belum ada bagian struktur organisasi. Tambahkan lewat panel Admin.</p>
        @else
            <div class="pf-chart" style="--n:{{ max(1, min($branch->count(), 6)) }}">
                @if ($top)
                    <div class="pf-top">{{ $top->nama }}</div>
                @endif
                <div class="pf-branch">
                    @foreach ($branch as $b)
                        <div class="pf-bn" style="--i:{{ $loop->index }}">{{ $b->nama }}</div>
                    @endforeach
                </div>
            </div>

            <div class="pf-acc">
                @foreach ($strukturList as $index => $bagian)
                    <details class="pf-item pf-r" {{ $index === 0 ? 'open' : '' }}>
                        <summary>
                            <span>{{ $bagian->nama }}</span>
                            <span class="pf-tg">+</span>
                        </summary>
                        <div class="pf-ib">
                            <div>
                                <strong>Pejabat:</strong>
                                @forelse ($bagian->pejabat as $pjb)
                                    <span class="pf-ch">{{ $pjb->nama }} — {{ $pjb->jabatan }}</span>
                                @empty
                                    <span>Belum ada data, tambahkan di Data Pegawai.</span>
                                @endforelse
                            </div>
                            @if ($bagian->jabatan_desc)
                                <p><strong>Jabatan:</strong> {{ $bagian->jabatan_desc }}</p>
                            @endif
                            @if ($bagian->tugas)
                                <p><strong>Tugas:</strong> {{ $bagian->tugas }}</p>
                            @endif
                            <a href="{{ route('struktur.show', $bagian) }}" class="pf-dl">
                                Lihat detail lengkap bagian ini
                                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4"><path d="M5 12h14M13 6l6 6-6 6"/></svg>
                            </a>
                        </div>
                    </details>
                @endforeach
            </div>
        @endif

        <p class="pf-sn">
            Data pejabat di atas tersinkron otomatis dengan halaman <a href="{{ url('/profil/data-pegawai') }}">Data Pegawai</a>.
        </p>
    </div>
</section>

{{-- ============ BAGIAN LAINNYA ============ --}}
<section class="pf-sec">
    <div class="pf-w">
        <div class="pf-sh pf-r" style="margin-bottom:32px">
            <span class="pf-eb">Bagian Lainnya</span>
            <h2 style="font-size:clamp(24px,2.6vw,30px)">Jelajahi profil lebih lanjut</h2>
        </div>

        <a href="{{ url('/profil/data-pegawai') }}" class="pf-more pf-r">
            <div class="pf-ic">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/>
                    <path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                </svg>
            </div>
            <div>
                <h3>Data Pegawai</h3>
                <p>Daftar pegawai yang bertugas di lingkungan Inspektorat Kota Mojokerto.</p>
                <span class="pf-dl">Lihat Bagian Ini
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4"><path d="M5 12h14M13 6l6 6-6 6"/></svg>
                </span>
            </div>
        </a>
    </div>
</section>
</div>

<script>
(function () {
    var d = document, pf = d.querySelector('.pf');
    if (!pf) return;
    var rm = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    var hero = pf.querySelector('.pf-hero'), h1 = hero.querySelector('h1');

    // font serif mengikuti font judul situs
    pf.style.setProperty('--pf-serif', getComputedStyle(h1).fontFamily);

    // nav bab menempel tepat di bawah header situs (jika header sticky/fixed)
    var hdr = d.querySelector('header');
    if (hdr) {
        var setTop = function () {
            var pos = getComputedStyle(hdr).position;
            var b = (pos === 'fixed' || pos === 'sticky') ? hdr.getBoundingClientRect().bottom : 0;
            pf.style.setProperty('--pf-top', Math.max(0, Math.round(b) - 1) + 'px');
        };
        setTop();
        addEventListener('scroll', setTop, { passive: true });
        addEventListener('resize', setTop);
        if ('ResizeObserver' in window) new ResizeObserver(setTop).observe(hdr);
    }

    // judul muncul kata demi kata
    var words = h1.textContent.trim().split(/\s+/);
    h1.setAttribute('aria-label', words.join(' '));
    h1.innerHTML = words.map(function (w, i) {
        return '<span class="pf-wd" aria-hidden="true"><span style="--i:' + i + '">' + w + '</span></span>';
    }).join(' ');
    requestAnimationFrame(function () { requestAnimationFrame(function () { hero.classList.add('go'); }); });

    // jeda bertingkat untuk grup kartu/daftar
    pf.querySelectorAll('[data-stagger]').forEach(function (g) {
        Array.prototype.forEach.call(g.children, function (c, i) { c.style.setProperty('--d', (i * 110) + 'ms'); });
    });

    // reveal saat di-scroll
    var targets = pf.querySelectorAll('.pf-r, .pf-chart');
    function show(el) {
        el.classList.add('in');
        setTimeout(function () { el.style.setProperty('--d', '0ms'); }, 1600);
    }
    if (rm || !('IntersectionObserver' in window)) {
        targets.forEach(show);
    } else {
        var io = new IntersectionObserver(function (es) {
            es.forEach(function (e) { if (e.isIntersecting) { show(e.target); io.unobserve(e.target); } });
        }, { threshold: 0.14, rootMargin: '0px 0px -6% 0px' });
        targets.forEach(function (t) { io.observe(t); });
    }

    // penanda bab aktif
    var links = {};
    pf.querySelectorAll('.pf-nav a').forEach(function (a) { links[a.getAttribute('href').slice(1)] = a; });
    if ('IntersectionObserver' in window) {
        var so = new IntersectionObserver(function (es) {
            es.forEach(function (e) {
                if (!e.isIntersecting) return;
                Object.keys(links).forEach(function (k) { links[k].classList.toggle('on', k === e.target.id); });
            });
        }, { rootMargin: '-35% 0px -55% 0px' });
        Object.keys(links).forEach(function (k) { var s = d.getElementById(k); if (s) so.observe(s); });
    }

    // accordion buka-tutup halus
    if (!rm && pf.querySelector('.pf-item').animate) {
        pf.querySelectorAll('.pf-item').forEach(function (el) {
            var s = el.querySelector('summary'), a;
            s.addEventListener('click', function (e) {
                e.preventDefault();
                if (a) a.cancel();
                el.style.overflow = 'hidden';
                var h0 = el.offsetHeight;
                if (el.open) {
                    a = el.animate({ height: [h0 + 'px', s.offsetHeight + 'px'] }, { duration: 320, easing: 'ease' });
                    a.onfinish = function () { el.open = false; el.style.overflow = ''; a = null; };
                } else {
                    el.open = true;
                    var h1 = el.offsetHeight;
                    a = el.animate({ height: [h0 + 'px', h1 + 'px'] }, { duration: 380, easing: 'ease' });
                    a.onfinish = function () { el.style.overflow = ''; a = null; };
                }
            });
        });
    }
})();
</script>

@endsection