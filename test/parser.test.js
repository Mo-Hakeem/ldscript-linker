const test=require('node:test');const assert=require('node:assert/strict');const fs=require('node:fs');const path=require('node:path');const {parseLinkerScript}=require('../out/parser.js');const fx=n=>path.join(__dirname,'fixtures',n);
test('parseLinkerScript gnu',()=>{const d=parseLinkerScript(fs.readFileSync(fx('firmware.ld'),'utf8'));assert.ok(d.regions.length>=4);assert.ok(d.sections.length>=70);assert.ok(d.asserts.length>=1);});
test('parseLinkerScript keil sct',()=>{const d=parseLinkerScript(fs.readFileSync(fx('firmware.sct'),'utf8'));assert.ok(d.regions.length>=1);assert.ok(d.sections.length>=4);});
test('parseLinkerScript iar icf',()=>{const d=parseLinkerScript(fs.readFileSync(fx('firmware.icf'),'utf8'));assert.ok(d.regions.length>=3);assert.ok(d.sections.length>=6);});
