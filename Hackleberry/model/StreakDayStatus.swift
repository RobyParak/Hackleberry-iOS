//
//  StreakDayStatus.swift
//  Hackleberry
//
enum StreakDayStatus {
    case kept
    case lost
    case freeze
    
    var iconName: String {
        switch self {
        case .kept: return "streak_kept"
        case .lost: return "streak_lost"
        case .freeze: return "streak_freeze"
        }
    }
}
