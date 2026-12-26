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
_ = select("com.apple.inputmethod.Korean"); _ = select("com.apple.inputmethod.Korean.2SetKorean"); RunLoop.current.run(until:Date()+1.0)
print("current",current(),"front",NSWorkspace.shared.frontmostApplication?.localizedName ?? "nil")
for c:CGKeyCode in [2,40,1,1,32,2] { key(c) }
usleep(300000)
func cmd(_ c:CGKeyCode){ let e=CGEvent(keyboardEventSource:nil,virtualKey:55,keyDown:true)!; e.flags = .maskCommand; e.post(tap:.cghidEventTap); usleep(60000); key(c,.maskCommand); let u=CGEvent(keyboardEventSource:nil,virtualKey:55,keyDown:false)!; u.post(tap:.cghidEventTap); usleep(400000) }
let k:CGKeyCode = a.contains("paste") ? 9 : 40
cmd(k); cmd(k)
print("after",current())
