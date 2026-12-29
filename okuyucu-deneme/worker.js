/* Fiş okuyucu deneme: okuma işçisi. Ana sayfadan ayrı çalışır, ekranı dondurmaz.
   Motor 1: PaddleOCR PP-OCRv4 tanıma modeli (Apache-2.0), yalnız rakam çıktısıyla, ONNX Runtime Web (MIT) ile.
   Kare seçimi: hareket ve netlik ölçülür, hareketli kare okunmaz. */
importScripts("ort/ort.wasm.min.js");
const base=new URL("./",self.location).href;
ort.env.wasm.wasmPaths=base+"ort/";ort.env.wasm.numThreads=1;ort.env.wasm.proxy=false;
let sess=null,prevSmall=null;
const MODEL="rec.onnx",MODEL_VER="fis-okuyucu-model-v1";
async function loadModel(){
  let buf=null;
  try{const c=await caches.open(MODEL_VER);let r=await c.match(base+MODEL);if(!r){r=await fetch(base+MODEL);if(!r.ok)throw new Error("model indirilemedi");await c.put(base+MODEL,r.clone());}buf=await r.arrayBuffer();}
  catch(e){const r=await fetch(base+MODEL);buf=await r.arrayBuffer();}
  sess=await ort.InferenceSession.create(buf,{executionProviders:["wasm"],graphOptimizationLevel:"all"});
}
/* ---- görüntü yardımcıları ---- */
function grayOf(d,w,h){const g=new Uint8Array(w*h);for(let i=0,j=0;i<g.length;i++,j+=4)g[i]=(d[j]*77+d[j+1]*150+d[j+2]*29)>>8;return g;}
function sharpness(g,w,h){/* Laplace varyansı */let s=0,s2=0,n=0;for(let y=1;y<h-1;y+=1)for(let x=1;x<w-1;x+=1){const i=y*w+x;const v=4*g[i]-g[i-1]-g[i+1]-g[i-w]-g[i+w];s+=v;s2+=v*v;n++;}const m=s/n;return s2/n-m*m;}
function small(g,w,h,W=64,H=24){const o=new Uint8Array(W*H);for(let y=0;y<H;y++)for(let x=0;x<W;x++)o[y*W+x]=g[Math.floor(y*h/H)*w+Math.floor(x*w/W)];return o;}
function motion(a,b){if(!a||!b||a.length!==b.length)return 0;let s=0;for(let i=0;i<a.length;i++)s+=Math.abs(a[i]-b[i]);return s/a.length;}
/* uyarlamalı eşik (integral görüntü) */
function adapt(g,w,h,win,c){const ii=new Float64Array((w+1)*(h+1));for(let y=0;y<h;y++){let row=0;for(let x=0;x<w;x++){row+=g[y*w+x];ii[(y+1)*(w+1)+x+1]=ii[y*(w+1)+x+1]+row;}}
  const r=win>>1,b=new Uint8Array(w*h);for(let y=0;y<h;y++){const y0=Math.max(0,y-r),y1=Math.min(h,y+r+1);for(let x=0;x<w;x++){const x0=Math.max(0,x-r),x1=Math.min(w,x+r+1);
    const S=ii[y1*(w+1)+x1]-ii[y0*(w+1)+x1]-ii[y1*(w+1)+x0]+ii[y0*(w+1)+x0];b[y*w+x]=g[y*w+x]<S/((y1-y0)*(x1-x0))-c?1:0;}}return b;}
/* bağlı bileşenler (8 komşu) */
function comps(b,w,h){const lab=new Int32Array(w*h),par=[0];const find=x=>{while(par[x]!==x){par[x]=par[par[x]];x=par[x];}return x;};let n=0;
  for(let y=0;y<h;y++)for(let x=0;x<w;x++){const i=y*w+x;if(!b[i])continue;const nb=[];if(x>0&&b[i-1])nb.push(lab[i-1]);if(y>0){if(b[i-w])nb.push(lab[i-w]);if(x>0&&b[i-w-1])nb.push(lab[i-w-1]);if(x<w-1&&b[i-w+1])nb.push(lab[i-w+1]);}
    if(!nb.length){n++;par.push(n);lab[i]=n;}else{let m=find(nb[0]);for(const q of nb){const f=find(q);if(f<m)m=f;}lab[i]=m;for(const q of nb){const f=find(q);if(f!==m)par[f]=m;}}}
  const st=new Map();for(let i=0;i<w*h;i++){if(!lab[i])continue;const r=find(lab[i]);const x=i%w,y=(i/w)|0;let s=st.get(r);if(!s){s=[x,y,x,y,0];st.set(r,s);}if(x<s[0])s[0]=x;if(y<s[1])s[1]=y;if(x>s[2])s[2]=x;if(y>s[3])s[3]=y;s[4]++;}
  return [...st.values()].map(s=>[s[0],s[1],s[2]-s[0]+1,s[3]-s[1]+1,s[4]]);}
/* rakam kelimeleri: yan yana dizilen, boyu benzer 4-8 bileşen */
function words(g,w,h,scale){const b=adapt(g,w,h,Math.max(15,(Math.floor(Math.min(w,h)/12))|1),12);
  const C=comps(b,w,h).filter(c=>c[3]>=8&&c[3]<=h*.9&&c[2]<=c[3]*1.5&&c[2]>=c[3]*.12&&c[4]>=c[2]*c[3]*.12).sort((a,b)=>a[0]-b[0]);
  const used=new Array(C.length).fill(false),W=[];
  for(let i=0;i<C.length;i++){if(used[i])continue;const grp=[C[i]];used[i]=true;let last=C[i];
    for(let j=i+1;j<C.length;j++){const d=C[j];if(used[j])continue;if(d[0]-(last[0]+last[2])>last[3]*.9)break;
      if(Math.abs((last[1]+last[3]/2)-(d[1]+d[3]/2))<last[3]*.35&&d[3]/last[3]>.7&&d[3]/last[3]<1.4){grp.push(d);used[j]=true;last=d;}}
    if(grp.length>=4&&grp.length<=8){const x0=Math.min(...grp.map(q=>q[0])),y0=Math.min(...grp.map(q=>q[1])),x1=Math.max(...grp.map(q=>q[0]+q[2])),y1=Math.max(...grp.map(q=>q[1]+q[3])),hh=y1-y0;
      W.push({x0:(x0-hh*.35)/scale,y0:(y0-hh*.3)/scale,x1:(x1+hh*.35)/scale,y1:(y1+hh*.3)/scale,h:hh/scale});}}
  return W.sort((a,b)=>b.h-a.h);}
/* tanıma: 48 piksel yüksekliğe getir, BGR, (x/255-0.5)/0.5 */
const RH=48,RW=320;const cv=new OffscreenCanvas(RW,RH),cx=cv.getContext("2d",{willReadFrequently:true});
async function recog(src,sx,sy,sw,sh){const nw=Math.min(RW,Math.max(16,Math.round(sw*RH/sh)));cx.clearRect(0,0,RW,RH);cx.imageSmoothingQuality="high";cx.drawImage(src,sx,sy,sw,sh,0,0,nw,RH);
  const d=cx.getImageData(0,0,nw,RH).data,x=new Float32Array(3*RH*RW);
  for(let y=0;y<RH;y++)for(let i=0;i<nw;i++){const p=(y*nw+i)*4,q=y*RW+i;x[q]=d[p+2]/127.5-1;x[RH*RW+q]=d[p+1]/127.5-1;x[2*RH*RW+q]=d[p]/127.5-1;}
  const out=await sess.run({x:new ort.Tensor("float32",x,[1,3,RH,RW])});const t=out[Object.keys(out)[0]];const T=t.dims[1],K=t.dims[2],p=t.data;
  let s="",cf=[],prev=0;for(let i=0;i<T;i++){let k=0,m=-1;for(let j=0;j<K;j++){const v=p[i*K+j];if(v>m){m=v;k=j;}}if(k!==0&&k!==prev){s+=String(k-1);cf.push(m);}prev=k;}
  return{s,cf:cf.length?cf.reduce((a,b)=>a+b,0)/cf.length:0};}
async function readImage(bmp,digits,maxside,maxWords){const W0=bmp.width,H0=bmp.height,sc=Math.min(1,maxside/Math.max(W0,H0)),w=Math.max(1,Math.round(W0*sc)),h=Math.max(1,Math.round(H0*sc));
  const c=new OffscreenCanvas(w,h),x=c.getContext("2d",{willReadFrequently:true});x.drawImage(bmp,0,0,w,h);const g=grayOf(x.getImageData(0,0,w,h).data,w,h);
  const re=new RegExp("^\\d{"+digits+"}$");let best=null,tried=0;
  for(const b of words(g,w,h,sc).slice(0,maxWords)){const sx=Math.max(0,b.x0),sy=Math.max(0,b.y0),sw=Math.min(W0,b.x1)-sx,sh=Math.min(H0,b.y1)-sy;if(sw<8||sh<8)continue;tried++;
    const r=await recog(bmp,sx,sy,sw,sh);if(re.test(r.s)&&(!best||r.cf>best.cf))best={no:r.s,cf:r.cf,box:[sx,sy,sw,sh]};}
  if(!best){const r=await recog(bmp,0,0,W0,H0);if(re.test(r.s))best={no:r.s,cf:r.cf,box:[0,0,W0,H0]};}
  return{best,g,w,h,tried};}
function digitsRe(d){return d;}
onmessage=async e=>{const m=e.data;
  try{
    if(m.type==="init"){const t=performance.now();await loadModel();postMessage({type:"ready",ms:Math.round(performance.now()-t)});return;}
    if(m.type==="frame"||m.type==="photo"){const t0=performance.now();const bmp=m.bmp;
      if(m.type==="frame"){/* hareket ve netlik */const w=Math.min(256,bmp.width),h=Math.max(1,Math.round(bmp.height*w/bmp.width));const c=new OffscreenCanvas(w,h),x=c.getContext("2d",{willReadFrequently:true});x.drawImage(bmp,0,0,w,h);
        const g=grayOf(x.getImageData(0,0,w,h).data,w,h),sm=small(g,w,h),mv=motion(sm,prevSmall);prevSmall=sm;const sh=sharpness(g,w,h);
        if(m.moving||mv>m.moveLimit){bmp.close();postMessage({type:"result",id:m.id,skip:"hareket",mv,sh,ms:Math.round(performance.now()-t0)});return;}
        const r=await readImage(bmp,m.digits,640,4);let band=null;if(r.best){const[bx,by,bw,bh]=r.best.box;band=await createImageBitmap(bmp,bx,by,bw,bh);}bmp.close();
        postMessage({type:"result",id:m.id,mv,sh,no:r.best&&r.best.no,cf:r.best&&r.best.cf,band,ms:Math.round(performance.now()-t0)},band?[band]:[]);return;}
      const r=await readImage(bmp,m.digits,900,12);let band=null;if(r.best){const[bx,by,bw,bh]=r.best.box;band=await createImageBitmap(bmp,bx,by,bw,bh);}bmp.close();
      postMessage({type:"photo",id:m.id,no:r.best&&r.best.no,cf:r.best&&r.best.cf,band,ms:Math.round(performance.now()-t0)},band?[band]:[]);}
  }catch(err){postMessage({type:"error",id:m.id,msg:String(err&&err.message||err)});}
};
