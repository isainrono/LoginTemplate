//
//  VideoBackground.swift
//  loginTemplate
//
//  Created by Isain Rodriguez Noreña on 29/9/25.
//

import SwiftUI
import AVKit


// Vista del video de fondo
struct VideoBackground: View {
    private var player: AVPlayer {
        guard let path = Bundle.main.path(forResource: "background", ofType: "mp4") else {
            return AVPlayer()
        }
        let player = AVPlayer(url: URL(fileURLWithPath: path))
        player.isMuted = true
        player.actionAtItemEnd = .none
        player.play()
        
        // Loop
        NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: player.currentItem,
            queue: .main
        ) { _ in
            player.seek(to: .zero)
            player.play()
        }
        
        return player
    }
    
    var body: some View {
        GeometryReader { geometry in
            VideoPlayer(player: player)
                .frame(width: geometry.size.width, height: geometry.size.height + 50) // 50 px extra arriba
                .clipped()
                .offset(y: -100) // sube la mitad del extra para centrarlo
                .ignoresSafeArea(.all, edges: .top) // se asegura de tocar la parte superior
                .disabled(true)
        }
    }
}
