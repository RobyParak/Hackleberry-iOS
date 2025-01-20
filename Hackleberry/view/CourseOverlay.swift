//
//  CourseOverlay.swift
//  Hackleberry
//
import SwiftUI

struct CourseOverlay: View {
    let courses: [Course]
    let onSelectCourse: (Course) -> Void
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(courses, id: \.id) { course in
                    Button(action: {
                        onSelectCourse(course)
                    }) {
                        VStack {
                            Image(courseIconName(for: course.programmingLanguage))
                                .resizable()
                                .frame(width: 60, height: 60)
                            
                            Text(course.name)
                                .font(.caption)
                                .foregroundColor(Theme.white)
                                .frame(width: 70)
                                .lineLimit(2)
                                .multilineTextAlignment(.center)
                                .minimumScaleFactor(0.8)
                        }
                    }
                    .padding(.horizontal, 8)
                }
            }
        }
        .padding()
        .background(Theme.almostBlack.opacity(0.8))
        .cornerRadius(12)
        .padding(.horizontal)
    }
    
    private func courseIconName(for programmingLanguage: String) -> String {
        switch programmingLanguage.lowercased() {
        case "java":
            return "java"
        case "c#":
            return "c_sharp"
        case "vue":
            return "vue"
        default:
            return "course" 
        }
    }
}
