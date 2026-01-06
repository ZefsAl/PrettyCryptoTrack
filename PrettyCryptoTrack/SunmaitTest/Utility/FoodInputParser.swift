//
//  FoodInputParser.swift
//  SunmaitTest
//
//  Created by Serj_M1Pro on 24.11.2025.
//

import Foundation

struct FoodInputParser {
    func parseInput(_ input: String) -> (name: String, amount: Int)? {
        // Ищем: +95$ или -95$
        let pattern = "([+-])\\s*(\\d+)"
        guard let regex = try? NSRegularExpression(pattern: pattern) else { return nil }

        let ns = input as NSString
        guard let match = regex.firstMatch(in: input, range: NSRange(location: 0, length: ns.length)) else {
            return nil
        }

        let sign = ns.substring(with: match.range(at: 1))
        let numberString = ns.substring(with: match.range(at: 2))

        guard let value = Int(numberString) else { return nil }
        let amount = sign == "-" ? -value : value

        // Название — всё до числа
        var name = ns.replacingCharacters(in: match.range, with: "")
        name = name
            .replacingOccurrences(of: "$", with: "")
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .trimmingCharacters(in: CharacterSet(charactersIn: "-:+"))

        guard !name.isEmpty else { return nil }

        return (name, amount)
    }

    
}
