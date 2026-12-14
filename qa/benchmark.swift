import Cocoa
import WebKit
let app = NSApplication.shared
let config = WKWebViewConfiguration()
config.websiteDataStore = .nonPersistent()
let web = WKWebView(frame:NSRect(x:0,y:0,width:1200,height:810),configuration:config)
let window = NSWindow(contentRect:web.bounds,styleMask:.borderless,backing:.buffered,defer:false)
window.contentView = web
let file = URL(fileURLWithPath:FileManager.default.currentDirectoryPath).deletingLastPathComponent().appendingPathComponent("index.html")
class Delegate:NSObject, WKNavigationDelegate {
 func webView(_ webView:WKWebView,didFinish navigation:WKNavigation!){
let js=try! String(contentsOfFile:"benchmark.js", encoding:.utf8)
web.evaluateJavaScript(js){v,e in
 if let e=e {print(e);exit(1)}
 print(v!);exit(0)
 }
 }
}
let delegate=Delegate()
web.navigationDelegate=delegate
web.loadFileURL(file,allowingReadAccessTo:file)
DispatchQueue.main.asyncAfter(deadline:.now()+25){exit(1)}
app.run()
