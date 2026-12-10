(()=>{'use strict';
 const toggle=document.querySelector('[data-sidebar-toggle]');
 const setSidebar=collapsed=>{document.documentElement.classList.toggle('sidebar-collapsed',collapsed);if(toggle){toggle.setAttribute('aria-expanded',String(!collapsed));toggle.setAttribute('aria-label',collapsed?'Mở rộng thanh điều hướng':'Thu gọn thanh điều hướng');}document.querySelectorAll('.sidebar .nav-item').forEach(link=>{link.setAttribute('aria-label',link.textContent.trim());link.title=link.textContent.trim();});};
 try{setSidebar(localStorage.getItem('ntu.sidebar.collapsed')==='true');}catch{setSidebar(false);}
 toggle?.addEventListener('click',()=>{const collapsed=!document.documentElement.classList.contains('sidebar-collapsed');setSidebar(collapsed);try{localStorage.setItem('ntu.sidebar.collapsed',String(collapsed));}catch{}});
 document.querySelectorAll('[data-add-tag]').forEach(button=>button.addEventListener('click',()=>{const input=document.getElementById('Form_Tags');const tags=input.value.split(';').map(s=>s.trim()).filter(Boolean);if(!tags.includes(button.dataset.addTag))tags.push(button.dataset.addTag);const value=tags.join('; ');if(value.length<=input.maxLength){input.value=value;input.dispatchEvent(new Event('input',{bubbles:true}));}}));
 const reduced=matchMedia('(prefers-reduced-motion: reduce)').matches;
 document.querySelectorAll('[data-password-toggle]').forEach(b=>b.addEventListener('click',()=>{const i=document.getElementById(b.dataset.passwordToggle);i.type=i.type==='password'?'text':'password';b.setAttribute('aria-pressed',String(i.type==='text'));}));
 document.querySelectorAll('[data-print]').forEach(b=>b.addEventListener('click',()=>window.print()));
 document.querySelectorAll('form').forEach(form=>{let submitting=false;form.addEventListener('submit',e=>{if(submitting){e.preventDefault();return;}const button=e.submitter;if(button?.dataset.confirm&&!confirm(button.dataset.confirm)){e.preventDefault();return;}if(form.classList.contains('upload-form'))return;submitting=true;form.dataset.saved='true';form.querySelectorAll('button[type="submit"],button:not([type])').forEach(b=>{b.disabled=true;b.dataset.previous=b.innerHTML;b.innerHTML='<span class="spinner-border spinner-border-sm me-2" aria-hidden="true"></span> Đang xử lý…';});});});
 const dirtyForms=[...document.querySelectorAll('[data-dirty-form]')];dirtyForms.forEach(f=>f.addEventListener('input',()=>f.dataset.dirty='true'));window.addEventListener('beforeunload',e=>{if(dirtyForms.some(f=>f.dataset.dirty==='true'&&f.dataset.saved!=='true')){e.preventDefault();e.returnValue='';}});
 const selectAll=document.querySelector('[data-select-page]');selectAll?.addEventListener('change',()=>document.querySelectorAll('input[name="ids"]').forEach(c=>c.checked=selectAll.checked));
 document.querySelectorAll('.upload-form').forEach(form=>{
  const input=form.querySelector('input[type=file]');
  form.addEventListener('submit',e=>{
   e.preventDefault();const file=input.files[0];if(!file)return;
   const error=form.querySelector('.upload-error');const button=form.querySelector('button');
   const progress=form.querySelector('progress');const original=button.innerHTML;
   const showError=message=>{button.disabled=false;button.innerHTML=original;if(progress){progress.value=0;progress.hidden=true;}if(error)error.textContent=message;else alert(message);};
   if(file.size>Number(form.dataset.maxBytes||20971520)){showError('Tệp vượt giới hạn dung lượng đã cấu hình.');return;}
   if(button.disabled)return;if(error)error.textContent='';button.disabled=true;
   button.innerHTML='<span class="spinner-border spinner-border-sm me-2" aria-hidden="true"></span> Đang tải tệp…';
   if(progress){progress.value=0;progress.hidden=false;}
   const xhr=new XMLHttpRequest();xhr.open('POST',form.action);xhr.setRequestHeader('X-Requested-With','XMLHttpRequest');
   xhr.upload.onprogress=event=>{if(event.lengthComputable&&progress)progress.value=100*event.loaded/event.total;};
   xhr.onload=()=>{
    let result;try{result=JSON.parse(xhr.responseText);}catch{}
    if(xhr.status>=200&&xhr.status<300&&result?.redirectUrl){
     const target=new URL(result.redirectUrl,location.origin);
     if(target.origin===location.origin){location.assign(target.href);return;}
    }
    showError(result?.error||(xhr.status===401?'Phiên đăng nhập đã hết hạn. Hãy đăng nhập lại và chọn lại tệp.':'Không thể tải tệp. Vui lòng thử lại.'));
   };
   xhr.onerror=()=>showError('Mất kết nối. Hãy thử tải lại.');
   xhr.send(new FormData(form));
  });
  form.addEventListener('dragover',e=>{e.preventDefault();form.classList.add('border-primary');});
  form.addEventListener('dragleave',()=>form.classList.remove('border-primary'));
  form.addEventListener('drop',e=>{e.preventDefault();form.classList.remove('border-primary');if(e.dataTransfer.files.length&&input)input.files=e.dataTransfer.files;});
 });
 if(location.hash){const tab=document.querySelector(`[data-bs-target="${CSS.escape(location.hash)}"]`);if(tab&&window.bootstrap)new bootstrap.Tab(tab).show();}
 if(window.Chart){Chart.defaults.font.family='Be Vietnam Pro, system-ui, Segoe UI, sans-serif';Chart.defaults.font.size=10;Chart.defaults.color='#73829a';document.querySelectorAll('[data-chart="monthly"]').forEach(canvas=>new Chart(canvas,{type:'bar',data:{labels:Array.from({length:12},(_,i)=>`T${i+1}`),datasets:[{label:'Công văn đến',data:JSON.parse(canvas.dataset.incoming),backgroundColor:'#2d63d8',borderRadius:4,maxBarThickness:18},{label:'Công văn đi',data:JSON.parse(canvas.dataset.outgoing),backgroundColor:'#9bbcf7',borderRadius:4,maxBarThickness:18}]},options:{responsive:true,maintainAspectRatio:false,animation:reduced?false:{duration:200},plugins:{legend:{position:'top',align:'end',labels:{usePointStyle:true,boxWidth:6,padding:16}}},scales:{x:{grid:{display:false},border:{display:false}},y:{beginAtZero:true,ticks:{precision:0},grid:{color:'#edf1f7'},border:{display:false}}}}}));document.querySelectorAll('[data-chart="status"]').forEach(canvas=>{const data=JSON.parse(canvas.dataset.status);new Chart(canvas,{type:'doughnut',data:{labels:Object.keys(data),datasets:[{data:Object.values(data),backgroundColor:['#3467d5','#719cf1','#94c7eb','#f5c568','#54ad94','#bcc8de','#c6b2ea','#ed9d9d','#a6bf95','#80b6b0','#c8d4e8','#b0c7f4','#91b2dd'],borderWidth:3,borderColor:'#fff',hoverOffset:3}]},options:{responsive:true,maintainAspectRatio:false,cutout:'72%',animation:reduced?false:{duration:200},plugins:{legend:{display:false}}}});});}
 const badge=document.getElementById('notification-count');
 let countInFlight=false,countPending=false,pageActive=true;
 const countError='Không thể cập nhật số thông báo. Mở trang thông báo để thử lại.';
 async function updateCount(){
  if(!badge||!pageActive)return;
  // Coalesce bursts from SignalR and the timer instead of canceling active SQL reads.
  if(countInFlight){countPending=true;return;}
  countInFlight=true;
  try{
   do{
    countPending=false;
    const response=await fetch('/Notifications/Count',{cache:'no-store'});
    if(!pageActive)return;
    if(!response.ok){badge.title=countError;return;}
    const data=await response.json();
    if(!pageActive)return;
    badge.textContent=data.count>99?'99+':data.count;badge.hidden=!data.count;
    badge.removeAttribute('title');
   }while(countPending&&pageActive);
  }catch(error){if(pageActive&&error.name!=='AbortError')badge.title=countError;}
  finally{countInFlight=false;}
 }
 if(badge){
  window.addEventListener('pagehide',()=>{pageActive=false;countPending=false;});
  window.addEventListener('pageshow',event=>{if(event.persisted){pageActive=true;updateCount();}});
  updateCount();
  if(window.signalR){const connection=new signalR.HubConnectionBuilder().withUrl('/hubs/notifications').withAutomaticReconnect([0,5000,15000,30000]).build();connection.on('Changed',updateCount);connection.onreconnected(updateCount);connection.start().catch(()=>{});setInterval(updateCount,60000);}
 }
})();


