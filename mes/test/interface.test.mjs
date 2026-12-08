import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import test from 'node:test';
import { runInNewContext } from 'node:vm';
import { openStore, roles } from '../domain.mjs';

test('la interfaz presenta el acceso, la sesión y las vistas del piloto',async t=>{
  const store = openStore(':memory:','simulation');
  t.after(()=>store.db.close());
  const state = store.snapshot();
  Object.assign(state.metrics, { availability:.9,performance:.22,quality:.95,oee:.1881,cycleMs:12091,idealCycleMs:2660 });
  const handlers = new Map();
  const root = { innerHTML:'',addEventListener:(event,handler)=>handlers.set(event,handler) };
  const toast = {};
  const user = { username:'supervisor',role:'supervisor',name:'Supervisión',permissions:roles.supervisor };
  const response = (status,payload) => ({ status,ok:status<400,json:async()=>payload });
  const browser = {
    document:{ querySelector:selector=>selector==='#root'?root:toast },
    window:{ scrollTo() {} },
    fetch:async (path,options)=>{
      if (path.endsWith('/health')) return response(200,{ mode:'simulation' });
      if (path.endsWith('/session')) return response(401,{ error:'Inicia sesión' });
      if (path.endsWith('/login')) {
        assert.equal(JSON.parse(options.body).username,'supervisor');
        return response(200,user);
      }
      if (path.endsWith('/snapshot')) return response(200,state);
      throw new Error('Ruta de prueba inesperada: '+path);
    },
    EventSource:class { addEventListener() {} close() {} },
  };
  const script = readFileSync(new URL('../public/app.js',import.meta.url),'utf8');
  await runInNewContext('(async()=>{\n'+script+'\n})()',browser);
  assert.match(root.innerHTML,/Ingresa a operaciones/);
  const click = dataset => handlers.get('click')({ target:{closest:()=>({dataset})} });
  await click({ action:'demo:supervisor' });
  assert.match(root.innerHTML,/OEE simulado del turno<\/span><strong>72,68 %/);
  assert.match(root.innerHTML,/Desglose del OEE simulado/);
  assert.match(root.innerHTML,/Rendimiento simulado<\/span><strong>85 %/);
  assert.match(root.innerHTML,/Rendimiento antes del límite: 88 %/);
  assert.match(root.innerHTML,/Medido: 22 %/);
  assert.equal((root.innerHTML.match(/OEE medido: 18,81 %/g) ?? []).length,2);
  assert.match(root.innerHTML,/ciclo equivalente 3,02 s/);
  assert.match(root.innerHTML,/10,64 s se divide por 4 para proyectar 2,66 s/);
  for (const [view,title] of [
    ['orders','Órdenes de producción'],['assets','Planta en vivo'],['quality','Calidad en línea'],
    ['trace','Buscar genealogía'],['recipes','Recetas de producción'],['audit','Auditoría operativa'],
  ]) {
    await click({view});
    assert.ok(root.innerHTML.includes(title),title);
  }
  await click({view:'assets'});
  assert.match(root.innerHTML,/Rendimiento simulado del turno<\/span><strong>85 %<\/strong><small>Medido: 22 %/);
  const active = state.orders.find(order=>order.status==='executing');
  await click({ action:'trace:'+active.batch_id });
  assert.match(root.innerHTML,/MP-LECHE-021/);
  await click({ action:'order:'+active.id });
  assert.match(root.innerHTML,/Registrar conteo manual/);
});
