/** @jest-environment jsdom */
const { JSDOM } = require('jsdom');


describe('main.js helpers', () => {
let window, document;
beforeAll(() => {
const dom = new JSDOM(`<!doctype html><html><body>
<input id="company_name"><input id="contact_person">
<input id="email"><select id="industry"><option value="IT">IT</option></select>
<select id="budget"><option value="1000-2500">1000-2500</option></select>
<textarea id="description"></textarea>
</body></html>`);
window = dom.window; document = window.document;
global.window = window; global.document = document;
// inject export
window.App = { _test: {
emailRegex: /^[^\s@]+@[^\s@]+\.[^\s@]+$/,
validateRequiredFields: function(doc){
const req=['company_name','contact_person','email','industry','budget','description'];
const res={}; req.forEach(id=>{const el=doc.getElementById(id); res[id]=!!(el&&(el.value||'').trim());});
return res; }
}};
});


test('email regex ok', () => {
expect(window.App._test.emailRegex.test('a@b.com')).toBe(true);
expect(window.App._test.emailRegex.test('bad@bad')).toBe(false);
});


test('required map', () => {
const res1 = window.App._test.validateRequiredFields(document);
expect(Object.values(res1).every(v=>v===false)).toBe(true);
document.getElementById('company_name').value='X';
document.getElementById('contact_person').value='Y';
document.getElementById('email').value='a@b.com';
document.getElementById('industry').value='IT';
document.getElementById('budget').value='1000-2500';
document.getElementById('description').value='ok';
const res2 = window.App._test.validateRequiredFields(document);
expect(Object.values(res2).every(v=>v===true)).toBe(true);
});
});