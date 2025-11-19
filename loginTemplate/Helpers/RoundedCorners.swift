//
//  RoundedCorners.swift
//  loginTemplate
//
//  Created by Isain Rodriguez Noreña on 29/9/25.
//

import SwiftUI

// Vista para bordes redondeados solo arriba
struct RoundedCorners: View {
    var color: Color = .gray
    var tl: CGFloat = 0.0
    var tr: CGFloat = 0.0
    var bl: CGFloat = 0.0
    var br: CGFloat = 0.0
    
    var body: some View {
        GeometryReader { geometry in
            Path { path in
                let w = geometry.size.width
                let h = geometry.size.height
                
                // Start top-left
                path.move(to: CGPoint(x: 0, y: tl))
                path.addQuadCurve(to: CGPoint(x: tl, y: 0), control: CGPoint(x: 0, y: 0))
                path.addLine(to: CGPoint(x: w - tr, y: 0))
                path.addQuadCurve(to: CGPoint(x: w, y: tr), control: CGPoint(x: w, y: 0))
                path.addLine(to: CGPoint(x: w, y: h - br))
                path.addQuadCurve(to: CGPoint(x: w - br, y: h), control: CGPoint(x: w, y: h))
                path.addLine(to: CGPoint(x: bl, y: h))
                path.addQuadCurve(to: CGPoint(x: 0, y: h - bl), control: CGPoint(x: 0, y: h))
                path.closeSubpath()
            }
            .fill(color)
        }
    }
}
#Preview {
    RoundedCorners()
}
