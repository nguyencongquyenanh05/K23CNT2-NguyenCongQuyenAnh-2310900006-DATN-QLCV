// Restore before styles/layout paint, avoiding a sidebar expansion flash on reload.
try { document.documentElement.classList.toggle('sidebar-collapsed', localStorage.getItem('ntu.sidebar.collapsed') === 'true'); } catch {}
