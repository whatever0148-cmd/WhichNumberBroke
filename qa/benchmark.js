(()=>{
let clean=0,altered=0,isolated=0,ambiguous=0
for(let i=1;i<=20;i++){
 const speed=i+3, seconds=60*(i+1),distance=speed*seconds
 const source=[distance,speed,seconds]
 const text=([d,v,t])=>[i%2?d+' m':(d/1000)+' km',i%3?v+' m/s':(v*3.6).toFixed(3)+' km/h',i%4?t+' s':(t/60)+' min'].join(', ')
 const original=parse(text(source))
 if(solve(original).consistent)clean++
 const k=i%3,copy=[...source];copy[k]*=2
 const model=solve(parse(text(copy)))
 if(!model.consistent&&Math.abs(model.replacements[k]-source[k])<.0001)altered++
 const proof=model.fits(original[k])
 if(proof.filter(Boolean).length===1&&proof[k])isolated++
 if(model.fits(original[(k+1)%3]).filter(Boolean).length===2)ambiguous++
}
if([clean,altered,isolated,ambiguous].some(x=>x!==20))throw Error([clean,altered,isolated,ambiguous].join())
return '20 clean, 20 changed, 20 isolated, 20 correctly ambiguous'
})()
