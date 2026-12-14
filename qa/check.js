(()=>{
let checks=0
function assert(ok,name){if(!ok) throw Error(name); checks++}
const fit=()=>document.querySelectorAll('.status.green').length
function submit(s){
  $('story').value=s
  $('story').dispatchEvent(new Event('input'))
  $('problem').querySelector('.primary').click()
}
assert(fit()===3,'initial ambiguity')
assert([...document.querySelectorAll('.value')].map(e=>e.textContent).join(',')==='4.5 km,24 km/h,20 min','all corrections')
$('presets').firstChild.click()
assert(fit()===2,'time confirmed')
$('clear').click()
assert(fit()===3,'clear')
$("kind").selectedIndex=0; $("kind").dispatchEvent(new Event("change"));
$('amount').value='4500'
$('reading').querySelector('button').click()
assert(fit()===1 && $('verdict').textContent.includes('distance'),'converted evidence')
$('amount').value='5000'
$('reading').querySelector('button').click()
assert(fit()===0,'conflicting evidence')
$('amount').value='-2'
$('reading').querySelector('button').click()
assert($('warning').textContent,'invalid evidence')
for(const s of ['1 km 500 s 2 m/s','36 kilometres per hour for .5 hours covers 18000 metres','44.704 m 10 mph 10 seconds','120 cm 2 s 0.6 m/s','3000 mm 3 m/s 1 s']){
  submit(s)
  assert($('result').textContent.includes('numbers agree') && $('evidence').hidden,s)
}
for(const s of ['','1 m 2 s','2 km 3 km 1 h 2 km/h','-3 m 2 s 3 m/s','1 m 0 s 3 m/s','1,000 m 1 h 2 mph','1 yard 1 s 3 m/s','1/2 m 1 s 2 m/s','1 m 1 s 2 m/s 4','2 m 2 s 2 m/s 3 m/s']){
  submit(s)
  assert($('error').textContent && !$('result').textContent,s)
}
$('reset').click()
$('presets').lastChild.click()
assert(fit()===1 && $('verdict').textContent.includes('speed'),'speed evidence')
return checks+' checks passed'
})()
