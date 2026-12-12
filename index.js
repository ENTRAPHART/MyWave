// MY WAVE / AI BETA 0.9.9
// The full page and native right panel use the same presentation and engine.
function render(){
 const R=Spicetify.React;
 function MyWaveRoute090(){
  const [ready,setReady]=R.useState(!!window.__myWaveMini090?.Full);
  R.useEffect(()=>{if(ready)return;const t=setInterval(()=>{if(window.__myWaveMini090?.Full)setReady(true);},150);return()=>clearInterval(t);},[ready]);
  return ready?R.createElement(window.__myWaveMini090.Full):R.createElement('main',{className:'mw-root'},R.createElement('p',{className:'mw-status'},(typeof mwUiLanguage070==='function'?mwUiLanguage070():String(Spicetify.Locale?.getLocale?.()||Spicetify.Locale?._locale||document.documentElement.lang||navigator.language).toLowerCase().split(/[-_]/)[0])==='ru'?'Загрузка MyWave…':'Loading MyWave…'));
 }
 return R.createElement(MyWaveRoute090);
}
