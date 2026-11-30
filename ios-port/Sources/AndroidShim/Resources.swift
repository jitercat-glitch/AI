import Foundation

public enum AndroidResources {
    private static let strings: [String: String] = {
        guard let url = Foundation.Bundle.main.url(forResource: "android_strings", withExtension: "plist"),
              let dict = NSDictionary(contentsOf: url) as? [String: String] else { return [:] }
        return dict
    }()
    public static func string(_ key: String) -> String? { strings[key] }
}
