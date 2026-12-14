import Cocoa
import WebKit

let app = NSApplication.shared
app.setActivationPolicy(.prohibited)
let root = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
let config = WKWebViewConfiguration()
config.websiteDataStore = .nonPersistent()
let web = WKWebView(frame:NSRect(x:0,y:0,width:1350,height:1130), configuration:config)
let window = NSWindow(contentRect:web.frame,styleMask:.borderless,backing:.buffered,defer:false)
window.contentView = web
func fail(_ message:String) -> Never { print(message);exit(1) }
func evaluate(_ script:String,_ done:@escaping ()->Void){
    web.evaluateJavaScript(script){ result,error in
        if let error { fail(String(describing:error)) }
        print(result ?? "OK")
        done()
    }
}
func shot(_ name:String,_ done:@escaping ()->Void){
    DispatchQueue.main.asyncAfter(deadline:.now()+0.6){
        web.takeSnapshot(with:nil){ image,error in
            guard let data=image?.tiffRepresentation,let png=NSBitmapImageRep(data:data)?.representation(using:.png,properties:[:]) else {fail("Snapshot failed")}
            try! png.write(to:root.appendingPathComponent("qa/\(name).png"))
            done()
        }
    }
}
class Runner:NSObject,WKNavigationDelegate {
    func webView(_ view:WKWebView,didFinish navigation:WKNavigation!){
        shot("desktop"){
            evaluate(try! String(contentsOf:root.appendingPathComponent("qa/check.js"),encoding:.utf8)){
                shot("evidence"){
                    window.setContentSize(NSSize(width:375,height:1880))
                    evaluate("""
                    $('reset').click(); $('presets').firstChild.click(); scrollTo(0,0);
                    if(innerWidth!==375 || document.documentElement.scrollWidth>375 || document.querySelectorAll('.status.green').length!==2) throw Error('Narrow layout or clue failed');
                    [innerWidth,document.body.scrollHeight]
                    """){
                        shot("narrow"){exit(0)}
                    }
                }
            }
        }
    }
}
let runner=Runner()
web.navigationDelegate=runner
let file=root.appendingPathComponent("index.html")
web.loadFileURL(file,allowingReadAccessTo:file)
DispatchQueue.main.asyncAfter(deadline:.now()+20){fail("Timeout")}
app.run()
