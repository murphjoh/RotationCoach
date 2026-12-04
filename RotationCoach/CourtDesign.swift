//
//  CourtDesign.swift
//  RotationCoach
//
//

import SwiftUI

extension Color {
    static let night = Color(red: 0.055, green: 0.076, blue: 0.102)
    static let scorePanel = Color(red: 0.106, green: 0.135, blue: 0.168)
    static let courtOrange = Color(red: 1, green: 0.655, blue: 0.325)
    static let secondaryInk = Color(red: 0.72, green: 0.76, blue: 0.80)
    static let subGreen = Color(red: 0.56, green: 0.85, blue: 0.72)
}

struct CourtButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .multilineTextAlignment(.center)
            .foregroundStyle(Color.night)
            .padding(.horizontal, 12)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(Color.courtOrange, in: RoundedRectangle(cornerRadius: 15))
            .opacity(isEnabled ? 1 : 0.55)
            .opacity(configuration.isPressed ? 0.78 : 1)
    }
}

struct CourtGraphic: View {
    var compact = false

    private var lineColor: Color {
        Color.night.opacity(compact ? 0.16 : 0.44)
    }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 4)
                .strokeBorder(lineColor, lineWidth: 2)

            Rectangle()
                .fill(lineColor)
                .frame(width: 2)

            Circle()
                .strokeBorder(lineColor, lineWidth: 2)
                .frame(width: compact ? 42 : 64)

            HStack {
                Rectangle()
                    .strokeBorder(lineColor, lineWidth: 2)
                    .frame(width: compact ? 48 : 63, height: compact ? 48 : 78)

                Spacer()

                Rectangle()
                    .strokeBorder(lineColor, lineWidth: 2)
                    .frame(width: compact ? 48 : 63, height: compact ? 48 : 78)
            }

            if !compact {
                Image(systemName: "basketball.fill")
                    .font(.system(size: 82))
                    .foregroundStyle(Color.night)
            }
        }
        .padding(compact ? 12 : 18)
        .background(Color.courtOrange)
        .clipShape(RoundedRectangle(cornerRadius: 22))
    }
}
