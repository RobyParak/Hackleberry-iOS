//
//  StreakComponent.swift
//  Hackleberry
//
import SwiftUI

struct StreakComponent: View {
    let streakNumber: Int
    let streakFreezeAvailable: Bool
    let lastStreakDay: String // Expects "yyyy-MM-dd" format

    private let daysOfWeek = ["M", "T", "W", "T", "F", "S", "S"]

    var streakDays: [StreakDayStatus] {
        guard let lastStreakDate = parseDate(from: lastStreakDay) else {
            return Array(repeating: .lost, count: 7)
        }

        var result = Array(repeating: StreakDayStatus.lost, count: 7)
        let calendar = Calendar.current
        let today = Date()

        for i in 0..<7 {
            if let day = calendar.date(byAdding: .day, value: -i, to: today) {
                if calendar.isDate(day, inSameDayAs: lastStreakDate) || i < streakNumber {
                    result[6 - i] = i == 1 && streakFreezeAvailable ? .freeze : .kept
                }
            }
        }

        return result
    }

    var body: some View {
            VStack(alignment: .leading, spacing: 20) {
                // Current Streak
                Text("Your current streak: \(streakNumber)")
                    .font(.headline)
                    .foregroundColor(Theme.white)

                // Streak Days and Freeze Section
                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 10) {
                        ForEach(0..<7, id: \.self) { index in
                            VStack {
                                Image(streakDays[index].iconName)
                                    .resizable()
                                    .frame(width: 30, height: 30)
                                Text(daysOfWeek[index])
                                    .font(.subheadline)
                                    .foregroundColor(Theme.white)
                            }
                        }
                    }

                    // Freeze Available Section
                    if streakFreezeAvailable {
                        HStack(spacing: 5) {
                            Image("streak_freeze")
                                .resizable()
                                .frame(width: 30, height: 30)
                            Text("Freeze available")
                                .font(.subheadline)
                                .foregroundColor(.white)
                        }
                    }
                }
            }
            .padding()
        }

        private func parseDate(from dateString: String) -> Date? {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            return formatter.date(from: dateString)
        }
    }


struct StreakComponent_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            StreakComponent(
                streakNumber: 3,
                streakFreezeAvailable: true,
                lastStreakDay: "2025-01-10"
            )
            .previewLayout(.sizeThatFits)
            .background(Color.black)
            .padding()
            .previewDisplayName("With Freeze")

            StreakComponent(
                streakNumber: 5,
                streakFreezeAvailable: false,
                lastStreakDay: "2025-01-10"
            )
            .previewLayout(.sizeThatFits)
            .background(Color.black)
            .padding()
            .previewDisplayName("Without Freeze")
        }
    }
}
