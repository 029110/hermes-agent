import Carbon
import Cocoa
func select(_ id:String)->Bool{
  let l=TISCreateInputSourceList(nil,true).takeRetainedValue() as! [TISInputSource]
  for s in l { let p=TISGetInputSourceProperty(s,kTISPropertyInputSourceID)!; let v=Unmanaged<CFString>.fromOpaque(p).takeUnretainedValue() as String
    if v==id { let a=TISEnableInputSource(s); let b=TISSelectInputSource(s); print("select",id,a,b); return b==0 } }
  print("missing",id, l.count); return false }
func current()->String{ let s=TISCopyCurrentKeyboardInputSource().takeRetainedValue(); return Unmanaged<CFString>.fromOpaque(TISGetInputSourceProperty(s,kTISPropertyInputSourceID)).takeUnretainedValue() as String }
func key(_ c:CGKeyCode,_ f:CGEventFlags=[]){ for d in [true,false]{ let e=CGEvent(keyboardEventSource:nil,virtualKey:c,keyDown:d)!; e.flags=f; e.post(tap:.cghidEventTap); usleep(70000)} }
print("trusted",AXIsProcessTrusted())
let a=CommandLine.arguments
_ = select("com.apple.inputmethod.Korean"); _ = select("com.apple.inputmethod.Korean.2SetKorean"); RunLoop.current.run(until:Date()+2.0)
if a.contains("prep") { print("prep",current()); exit(0) }
if a.contains("toggle") { _ = select("com.apple.keylayout.ABC"); RunLoop.current.run(until:Date()+1.0); _ = select("com.apple.inputmethod.Korean.2SetKorean"); RunLoop.current.run(until:Date()+2.0) }
func click(_ x:Double,_ y:Double){ for t in [CGEventType.leftMouseDown,.leftMouseUp]{ CGEvent(mouseEventSource:nil,mouseType:t,mouseCursorPosition:CGPoint(x:x,y:y),mouseButton:.left)!.post(tap:.cghidEventTap); usleep(80000)} }
if let l=CGWindowListCopyWindowInfo([.optionOnScreenOnly],kCGNullWindowID) as? [[String:Any]] { for x in l { if (x[kCGWindowOwnerName as String] as? String)=="Electron", let b=x[kCGWindowBounds as String] as? [String:Double], b["Width"]! > 500 { print("win",b); click(b["X"]!+100,b["Y"]!+60); break } } }
usleep(500000)
print("current",current(),"front",NSWorkspace.shared.frontmostApplication?.localizedName ?? "nil")
for c:CGKeyCode in [2,40,1,1,32,2] { key(c) }
usleep(300000)
func cmd(_ c:CGKeyCode){ let e=CGEvent(keyboardEventSource:nil,virtualKey:55,keyDown:true)!; e.flags = .maskCommand; e.post(tap:.cghidEventTap); usleep(60000); key(c,.maskCommand); let u=CGEvent(keyboardEventSource:nil,virtualKey:55,keyDown:false)!; u.post(tap:.cghidEventTap); usleep(400000) }
let k:CGKeyCode = a.contains("paste") ? 9 : 40
cmd(k); cmd(k)
print("after",current())
