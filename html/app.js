const main=document.querySelector('main'),results=document.querySelector('#results'),aside=document.querySelector('aside'),notice=document.querySelector('#notice');
let generation=0, duration=2500, waiting=false, timeout;
const buttons=[...document.querySelectorAll('[data-count]')];
function busy(v){waiting=v;buttons.forEach(b=>b.disabled=v);clearTimeout(timeout);}
function post(name,data={}){return fetch(`https://${GetParentResourceName()}/${name}`,{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(data)}).catch(()=>{busy(false);notice.textContent='Unable to contact game resource.';});}
function el(tag,text,cls){const e=document.createElement(tag);if(text)e.textContent=text;if(cls)e.className=cls;return e;}
function reset(){generation++;busy(false);results.replaceChildren();aside.hidden=true;notice.textContent='';}
function render(d){reset();const token=generation;let remaining=d.rows.length;notice.textContent='Click each cup to reveal its message.';
 d.rows.forEach((r,i)=>{const a=el('article'),cup=el('button',null,'tea-cup'),liquid=el('span',null,'tea-liquid'),leaves=el('span',null,'tea-leaves'),hint=el('span','Click to swirl','tea-hint'),content=el('div',null,'fortune'),img=el('img');
 const label=d.rows.length===3?['PAST','PRESENT','FUTURE'][i]:'OMEN';cup.type='button';cup.setAttribute('aria-label','Reveal '+label.toLowerCase());
 for(let j=0;j<22;j++){const leaf=el('i');const angle=j*2.39996,rad=12+((j*17)%30);leaf.style.left=`${50+Math.cos(angle)*rad}%`;leaf.style.top=`${50+Math.sin(angle)*rad}%`;leaf.style.transform=`rotate(${j*57}deg)`;leaves.append(leaf);}
 liquid.append(leaves);cup.append(liquid,hint);img.src=r.image;img.alt=r.name+' tea leaf pattern';content.hidden=true;content.append(img,el('h2',r.name),el('p',r.description),el('p',r.meaning));a.append(el('small',label),cup,content);results.append(a);
 cup.onclick=()=>{if(cup.disabled)return;cup.disabled=true;cup.classList.add('swirling');cup.style.setProperty('--swirl-time',`${duration}ms`);hint.textContent='Reading the leaves…';setTimeout(()=>{if(token!==generation||main.hidden)return;cup.hidden=true;content.hidden=false;content.classList.add('revealed');remaining--;if(!remaining){notice.textContent=d.shared?'Shared reading':'Your reading is complete.';aside.hidden=!!d.shared;}},duration);};
 });
}
window.addEventListener('message',({data:d})=>{if(d.action==='open'){reset();main.hidden=false;main.style.setProperty('--size',`${d.size}px`);duration=Math.max(0,Math.min(15000,Number(d.swirlDuration??2500)||0));}if(d.action==='close'){reset();main.hidden=true;}if(d.action==='notice'){busy(false);notice.textContent=d.message;}if(d.action==='result'&&!main.hidden)render(d);});
buttons.forEach(b=>b.onclick=()=>{if(waiting)return;busy(true);notice.textContent='Preparing your tea…';post('draw',{count:Number(b.dataset.count)});timeout=setTimeout(()=>{busy(false);notice.textContent='No response. Please try again.';},8000);});
document.querySelector('#share').onclick=()=>post('share',{target:Number(aside.querySelector('input').value)});document.addEventListener('keydown',e=>{if(e.key==='Escape'||(e.key==='Backspace'&&e.target.tagName!=='INPUT')){e.preventDefault();post('close');}});
