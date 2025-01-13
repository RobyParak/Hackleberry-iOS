//
//  MockDataLoader.swift
//  Hackleberry
//

import Foundation

class MockDataLoader {
    static func loadMockCourse() -> [Course]? {
           guard let dtos: [CourseResponseDTO] = loadJson(filename: "MockCourse", type: [CourseResponseDTO].self) else {
               return nil
           }
           return dtos.map { Course.mapCourse(from: $0) }
       }

    static func loadModule(byId id: String) -> Module? {
        guard let modules: [Module] = loadJson(filename: "MockModules", type: [Module].self) else {
            return nil
        }
        return modules.first { $0.id == UUID(uuidString: id) }
    }
    
    static func loadTopics(forModuleId moduleId: String) -> [Topic]? {
        guard let topics: [Topic] = loadJson(filename: "MockTopics", type: [Topic].self) else {
            return nil
        }
        return topics.filter { $0.moduleId.uuidString == moduleId }
    }

    static func loadExercise(forTopicId topicId: String) -> [Exercise]? {
        guard let exercises: [Exercise] = loadJson(filename: "MockExercises", type: [Exercise].self) else {
            return nil
        }
        return exercises.filter { $0.topicId.uuidString == topicId }
    }
    
    static func loadMockQuestions() -> [Question]? {
        return loadJson(filename: "MockQuestion", type: [Question].self)
    }
    
    private static func loadJson<T: Decodable>(filename: String, type: T.Type) -> T? {
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            print("JSON file \(filename) not found.")
            return nil
        }

        do {
            let data = try Data(contentsOf: url)
            print("JSON file size: \(data.count) bytes")
            let decoder = JSONDecoder()
            let result = try decoder.decode(T.self, from: data)
            print("Successfully decoded JSON")
            return result
        } catch {
            print("Error decoding \(filename): \(error.localizedDescription)")
            return nil
        }
    }
}
