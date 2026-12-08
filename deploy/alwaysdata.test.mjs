import assert from 'node:assert/strict';
import { mkdtempSync, readdirSync, rmdirSync, unlinkSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { Readable } from 'node:stream';
import test from 'node:test';
import { createCloud } from './alwaysdata.mjs';

test('sirve dos aplicaciones, protege sus cookies e integra ERP con MES',async t=>{
  const origin='https://kuajo-test.alwaysdata.net';
  const directory=mkdtempSync(join(tmpdir(),'kuajo-cloud-test-'));
  const password='clave-larga-de-prueba';
  const passwords=roles=>Object.fromEntries(roles.map(role=>[role,password]));
  const bridgeToken='p3-token-de-prueba-0123456789abcdef';
  const app=createCloud({origin,directory,seed:true,bridgeToken,erpToken:'erp-token-de-prueba-0123456789abcdef',
    mesPasswords:passwords(['supervisor','operador','calidad']),
    erpPasswords:passwords(['administrador','planeador','compras','almacen','ventas','finanzas'])});
  t.after(()=>{
    app.stop();
    for(const file of readdirSync(directory)) unlinkSync(join(directory,file));
    rmdirSync(directory);
  });
  const send=(url,body,headers={})=>new Promise(resolve=>{
    const req=Readable.from(body===undefined?[]:[Buffer.from(JSON.stringify(body))]);
    Object.assign(req,{url,method:body===undefined?'GET':'POST',socket:{remoteAddress:'127.0.0.1'},
      headers:{host:new URL(origin).host,origin,'content-type':'application/json','x-forwarded-proto':'https',...headers}});
    const output={};
    app.server.emit('request',req,{setHeader(k,v){output[k]=v;},writeHead(status,extra){this.status=status;Object.assign(output,extra);},
      end(payload){resolve({status:this.status,headers:output,payload:String(payload??'')});}});
  });
  assert.equal((await send('/')).headers.Location,'/mes/');
  assert.equal((await send('/mes/api/v1/health',undefined,{'x-forwarded-proto':'http'})).status,403);
  assert.match((await send('/mes/')).payload,/src="\/mes\/app.js"/);
  assert.match((await send('/erp/')).payload,/href="\/erp\/brand\/base.css"/);
  assert.match((await send('/mes/app.js')).payload,/\/mes\/api\/v1/);
  assert.match((await send('/erp/brand/base.css')).payload,/\/erp\/brand\/bricolage/);
  const access=await send('/erp/api/v1/login',{username:'administrador',password});
  assert.equal(access.status,200);
  assert.match(access.headers['Set-Cookie'],/Path=\/erp\/.*; Secure/);
  assert.equal((await send('/erp/api/v1/integrations/mes/outbox')).status,404);
  const dispatch='/mes/api/v1/integrations/node-red/orders';
  const bridgeHeaders={authorization:'Bearer '+bridgeToken};
  assert.equal((await send(dispatch)).status,403);
  const cookie=access.headers['Set-Cookie'].split(';')[0];
  const created=await send('/erp/api/v1/actions/production',{sku:'Y1',qty:12,due:'2026-12-21'},{cookie});
  assert.equal(created.status,200,created.payload);
  const { id }=JSON.parse(created.payload);
  assert.ok(id);
  assert.deepEqual(JSON.parse((await send(dispatch,undefined,bridgeHeaders)).payload),[]);
  const released=await send('/erp/api/v1/actions/release',{id},{cookie});
  assert.equal(released.status,200,released.payload);
  const sync=await app.apps.mes.erp.sync();
  assert.equal(sync.connected,true,sync.error);
  const response=await send(dispatch,undefined,bridgeHeaders);
  assert.equal(response.status,200,response.payload);
  const [order]=JSON.parse(response.payload);
  assert.equal(order.external_id,id);
  assert.equal(order.recipe,'Y1');
  assert.equal(order.unit,'U-232');
  assert.equal(order.status,'released');
  assert.equal(order.target,12);
  assert.equal(order.plcRecipe,1);
  assert.equal(order.plcLotSize,12);
});
