//
//  Untitled.swift
//  Hackleberry
//
func checkAnswer(selectedOption: String?, options: [DropdownOption]) -> Bool? {
    guard let selected = selectedOption else { return nil }
    return options.first(where: { $0.text == selected })?.isCorrect
}

func extractCodeBlockText(from question: Question) -> String? {
    if case .trueFalseQuestion(_, _, let codeBlockText, _, _, _) = question {
        return codeBlockText
    }
    return nil
}

func extractAnswers(from question: Question) -> [MCQAnswer] {
    if case .trueFalseQuestion(_, _, _, _, let answers, _) = question {
        return answers
    }
    return []
}

func extractQuestionText(from question: Question) -> String? {
    if case let .multipleChoiceQuestion(_, _, _, questionText, _, _) = question {
        return questionText
    }
    return nil
}

