document.addEventListener('click',function(e){var sidebar=document.getElementById('appSidebar');if(!sidebar)return;var toggle=e.target.closest('.mobile-menu');if(!toggle&&!sidebar.contains(e.target)&&window.innerWidth<=760){sidebar.classList.remove('sidebar-open');}});

(function(){
  var KEY='babycare.sidebar.scrollTop';
  function getMenu(){return document.querySelector('#appSidebar .side-menu');}
  function save(){var menu=getMenu();if(menu){try{sessionStorage.setItem(KEY,String(menu.scrollTop));}catch(e){}}}
  function restore(){var menu=getMenu();if(!menu)return;try{var v=sessionStorage.getItem(KEY);if(v!==null){menu.scrollTop=parseInt(v,10)||0;}}catch(e){}}
  document.addEventListener('DOMContentLoaded',restore);
  window.addEventListener('pageshow',restore);
  document.addEventListener('click',function(e){var menu=getMenu();if(!menu)return;var link=e.target.closest('#appSidebar .side-menu a');if(link){save();}});
  window.addEventListener('beforeunload',save);
})();
