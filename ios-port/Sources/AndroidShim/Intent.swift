import Foundation

public struct Intent {
    public var target: AnyClass?
    public var extras: Bundle = [:]
    public var action: String?
    public var data: URL?

    public init(target: AnyClass? = nil) { self.target = target }
    public mutating func putExtra(_ key: String, _ value: Any) { extras[key] = value }
}
