import Foundation

public final class SharedPrefs {
    public static let `default` = SharedPrefs(suite: nil)
    private let defaults: UserDefaults

    public init(suite: String?) {
        self.defaults = suite.flatMap { UserDefaults(suiteName: $0) } ?? .standard
    }

    public func string(_ key: String) -> String? { defaults.string(forKey: key) }
    public func int(_ key: String, _ fallback: Int = 0) -> Int {
        defaults.object(forKey: key) == nil ? fallback : defaults.integer(forKey: key)
    }
    public func bool(_ key: String, _ fallback: Bool = false) -> Bool {
        defaults.object(forKey: key) == nil ? fallback : defaults.bool(forKey: key)
    }
    public func put(_ key: String, _ value: Any?) {
        if let v = value { defaults.set(v, forKey: key) } else { defaults.removeObject(forKey: key) }
    }
}
