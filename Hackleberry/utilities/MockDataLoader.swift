//
//  MockDataLoader.swift
//  Hackleberry
//

//
//  MockDataLoader.swift
//  Hackleberry
//

import Foundation

class MockDataLoader {
    static func loadCourse() -> Course? {
        guard let dto: CourseResponseDTO = loadJson(filename: "MockCourse", type: CourseResponseDTO.self) else {
            return nil
        }
        let course = Course.mapCourse(from: dto)
        return course
    }

    static func loadModule(byId id: String) -> Module? {
        guard let modules: [Module] = loadJson(filename: "MockModules", type: [Module].self) else {
            return nil
        }
        return modules.first { $0.id.uuidString == id }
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
    
    static func loadMockQuestions() -> ExerciseQuestions? {
        return loadJson(filename: "MockQuestions", type: ExerciseQuestions.self)
    }
    
    private static func loadJson<T: Decodable>(filename: String, type: T.Type) -> T? {
        guard let url = Bundle.main.url(forResource: filename, withExtension: "json") else {
            return nil
        }
        guard let data = try? Data(contentsOf: url) else {
            print("Failed to load data from \(filename).json")
            return nil
        }

        let decoder = JSONDecoder()
        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            print("Error decoding \(filename).json: \(error)")
            return nil
        }
    }
}
