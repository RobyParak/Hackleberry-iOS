//
//  Untitled.swift
//  Hackleberry
//
import Foundation

func checkAnswer(selectedOption: String?, options: [DropdownOption]) -> Bool? {
    guard let selected = selectedOption else { return nil }
    return options.first(where: { $0.text == selected })?.isCorrect
}

func extractQuestionText(from question: Question) -> String? {
    return question.questionText?.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
}

func extractCodeBlockText(from question: Question) -> String? {
    return question.codeBlockText?.trimmingCharacters(in: CharacterSet.whitespacesAndNewlines)
}

func extractAnswers(from question: Question) -> [MCQAnswer] {
    if case .trueFalseQuestion(_, _, _, _, let answers, _) = question {
        return answers
    }
    return []
}


