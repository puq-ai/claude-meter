//
//  ProgressRingView.swift
//  ClaudeMeter
//
//  Copyright (c) 2026 puq.ai. All rights reserved.
//  Licensed under the MIT License. See LICENSE file.
//

import SwiftUI

struct ProgressRingView: View {
    var progress: Double // 0 to 1
    var color: Color
    var lineWidth: CGFloat = 8
    var size: CGFloat = 80
    
    var body: some View {
        // Inset by half the line, or the stroke spills out of the frame and past the edge
        // the ring is aligned to.
        let ring = Circle().inset(by: lineWidth / 2)

        ZStack {
            ring
                .stroke(color.opacity(0.12), lineWidth: lineWidth)
            
            ring
                .trim(from: 0.0, to: min(progress, 1.0))
                .stroke(style: StrokeStyle(lineWidth: lineWidth, lineCap: .round, lineJoin: .round))
                .foregroundColor(color)
                .rotationEffect(Angle(degrees: 270.0))
                .animation(.linear, value: progress)
        }
        .frame(width: size, height: size)
    }
}
