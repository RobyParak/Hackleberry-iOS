//
//  Question.swift
//  Hackleberry
//


enum QuestionTypeEnums {
    case multipleChoice
    case dropdown
    case dragAndDrop
    case matching
}

enum Question {
    case multipleChoiceQuestion(
        id: String,
        explanation: String?,
        questionText: String,
        answers: [MCQAnswer],
        type: QuestionTypeEnums = .multipleChoice
    )
    case dropdownQuestion(
        id: String,
        explanation: String?,
        codeBlockText: String,
        options: [MCQAnswer],
        type: QuestionTypeEnums = .dropdown
    )
    case dragAndDropQuestion(
        id: String,
        explanation: String?,
        questionText: String,
        answers: [MCQAnswer],
        type: QuestionTypeEnums = .dragAndDrop
    )
    case matchingQuestion(
        id: String,
        explanation: String?,
        leftColumnTitle: String,
        rightColumnTitle: String,
        leftColumn: [MatchingLeftColumnQuestion],
        rightColumn: [MatchingRightColumnAnswer],
        type: QuestionTypeEnums = .matching
    )
}

struct MCQAnswer {
    let id: String
    let text: String
    let isCorrect: Bool?
}

struct MatchingLeftColumnQuestion : Identifiable {
    let id: String
    let text: String
}

struct MatchingRightColumnAnswer : Identifiable {
    let id: String
    let text: String
    let matchId: String
}

struct DropdownOption: Identifiable {
    let id: String
    let text: String
    let isCorrect: Bool
}

struct DropdownApiResponse {
    let id: String
    let explanation: String
    let codeBlockText: String
    let options: [DropdownOption]
    let type: String
}

