import AppKit
import Foundation
let W:CGFloat=1800,H:CGFloat=900
let im=NSImage(size:NSSize(width:2*W,height:2*H)); im.lockFocus(); let scale=AffineTransform(scale:2); (scale as NSAffineTransform).concat()
NSColor.white.setFill(); NSBezierPath(rect:NSRect(x:0,y:0,width:W,height:H)).fill()
let col=NSColor(calibratedWhite:0.12,alpha:1)
func line(_ x1:CGFloat,_ y1:CGFloat,_ x2:CGFloat,_ y2:CGFloat,_ width:CGFloat=3,_ dashed:Bool=false,_ c:NSColor=NSColor.black) {
    c.setStroke();let p=NSBezierPath();p.move(to:NSPoint(x:x1,y:y1));p.line(to:NSPoint(x:x2,y:y2));p.lineWidth=width
    if dashed {p.setLineDash([14,10],count:2,phase:0)}
    p.stroke()
}
func label(_ str:String,_ x:CGFloat,_ y:CGFloat,_ size:CGFloat=27,_ bold:Bool=false,_ center:Bool=false) {
    let a:[NSAttributedString.Key:Any]=[.font: bold ? NSFont.boldSystemFont(ofSize:size):NSFont.systemFont(ofSize:size),.foregroundColor:col]
    let t=NSAttributedString(string:str,attributes:a)
    let w=t.size().width
    t.draw(at:NSPoint(x:center ? x-w/2:x,y:y))
}
func marker(_ x:CGFloat,_ y:CGFloat,_ fill:Bool) {
    let p=NSBezierPath(ovalIn:NSRect(x:x-7,y:y-7,width:14,height:14));p.lineWidth=3
    if fill {NSColor.black.setFill();p.fill()} else {NSColor.white.setFill();p.fill();NSColor.black.setStroke();p.stroke()}
}
let x:CGFloat=120,y:CGFloat=180,ww:CGFloat=680,hh:CGFloat=550
let X:(Double)->CGFloat={x+CGFloat($0/6)*ww}
let Y:(Double)->CGFloat={y+CGFloat($0)*hh}
label("A  Analytischer Referenzfall",x,810,34,true)
label("Fehlerwahrscheinlichkeit q(n)",x,755,29)
line(x,y,x+ww,y,4);line(x,y,x,y+hh,4)
for i in 0...6 {let v=X(Double(i));line(v,y,v,y-10,2);label(String(i),v,y-48,26,false,true)}
for j in 0...4 {let v=Double(j)/4;let p=Y(v);line(x-9,p,x,p,2);label(String(format:"%.2f",v).replacingOccurrences(of:".",with:","),x-78,p-12,24)}
let coherent=(0...6).map{pow(sin(Double($0)*Double.pi/6),2)}
let stochastic=(0...6).map{(1-pow(0.5,Double($0)))/2}
for i in 0..<6 {let j=i+1;line(X(Double(i)),Y(coherent[i]),X(Double(j)),Y(coherent[j]),4);line(X(Double(i)),Y(stochastic[i]),X(Double(j)),Y(stochastic[j]),4,true)}
for i in 0...6 {marker(X(Double(i)),Y(coherent[i]),true);marker(X(Double(i)),Y(stochastic[i]),false)}
label("Anzahl gleicher Gatter n",x+ww/2,80,30,false,true)
line(200,40,265,40,4);label("kohärent",280,25,26)
line(490,40,555,40,4,true);label("stochastisch",570,25,26)
let xx:CGFloat=1010, yy:CGFloat=180, w2:CGFloat=680, h2:CGFloat=550
let BX:(Double)->CGFloat={xx+CGFloat(($0-1)/4)*w2}
let BY:(Double)->CGFloat={yy+CGFloat($0/45)*h2}
label("B  Veröffentlichte IQM-Auswertung",xx-20,810,34,true)
label("Blockfehler ε(n)  [10⁻⁴]",xx,755,29)
line(xx,yy,xx+w2,yy,4);line(xx,yy,xx,yy+h2,4)
for i in 1...5 {let v=BX(Double(i));line(v,yy,v,yy-10,2);label(String(i),v,yy-48,26,false,true)}
for j in stride(from:0,through:40,by:10){let p=BY(Double(j));line(xx-9,p,xx,p,2);label(String(j),xx-58,p-12,24)}
let vals=[5.7,20.0,40.0], ns=[1.0,3.0,5.0], err=[0.7,1.0,1.0]
line(BX(1),BY(vals[0]),BX(5),BY(vals[2]),3,true,NSColor.darkGray)
for i in 0..<3{let p=BX(ns[i]);line(p,BY(vals[i]-err[i]),p,BY(vals[i]+err[i]),3);line(p-12,BY(vals[i]-err[i]),p+12,BY(vals[i]-err[i]),3);line(p-12,BY(vals[i]+err[i]),p+12,BY(vals[i]+err[i]),3);marker(p,BY(vals[i]),true)}
let affine=(vals[0]+vals[2])/2
marker(BX(3),BY(affine),false)
line(BX(3)+18,BY(vals[1]),BX(3)+18,BY(affine),2)
label("K/2 = 2,85",BX(3)+26,BY(affine)-6,24)
label("Anzahl interleavter CZ-Gatter n",xx+w2/2,80,30,false,true)
line(1015,40,1080,40,3,true);label("Affine Verbindung der Randwerte",1093,25,24)
im.unlockFocus()
let rep=NSBitmapImageRep(data:im.tiffRepresentation!)!
try rep.representation(using:.png,properties:[:])!.write(to:URL(fileURLWithPath:CommandLine.arguments[1]))
