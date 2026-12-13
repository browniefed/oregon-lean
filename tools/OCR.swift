// Offline macOS Vision fallback for scanned pages in public documents.
// One tab-separated input path, output directory and comma-separated page list per line.
import Foundation
import CoreGraphics
import Vision

while let line = readLine() {
    let fields = line.components(separatedBy: "\t")
    guard fields.count == 3, let pdf = CGPDFDocument(URL(fileURLWithPath: fields[0]) as CFURL) else {continue}
    for index in fields[2].split(separator: ",").compactMap({Int($0)}) {
        autoreleasepool {
            guard let page = pdf.page(at: index + 1) else {return}
            let r = page.getBoxRect(.mediaBox)
            let scale = min(2.5, 2200 / max(1, max(r.width, r.height)))
            let rotated = page.rotationAngle % 180 != 0
            let w = Int((rotated ? r.height : r.width) * scale)
            let h = Int((rotated ? r.width : r.height) * scale)
            guard let context = CGContext(data:nil, width:w, height:h, bitsPerComponent:8, bytesPerRow:0,
                 space:CGColorSpaceCreateDeviceRGB(),bitmapInfo:CGImageAlphaInfo.premultipliedLast.rawValue) else {return}
            let box = CGRect(x:0,y:0,width:w,height:h)
            context.setFillColor(gray:1,alpha:1)
            context.fill(box)
            context.concatenate(page.getDrawingTransform(.mediaBox, rect:box, rotate:0, preserveAspectRatio:true))
            context.drawPDFPage(page)
            guard let image = context.makeImage() else {return}
            let request = VNRecognizeTextRequest()
            request.recognitionLevel = .accurate
            request.recognitionLanguages = ["en-US"]
            request.usesLanguageCorrection = false
            do {
                try VNImageRequestHandler(cgImage:image).perform([request])
                let lines = (request.results ?? []).compactMap { $0.topCandidates(1).first?.string }
                try lines.joined(separator:"\n").write(toFile:"\(fields[1])/\(index).txt", atomically:true, encoding:.utf8)
            } catch {
                FileHandle.standardError.write(Data("\(fields[0]) \(index) \(error)\n".utf8))
            }
        }
    }
}
