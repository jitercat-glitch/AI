import UIKit

public enum Toast {
    public static func show(_ vc: UIViewController, _ message: String, duration: TimeInterval = 2.0) {
        let a = UIAlertController(title: nil, message: message, preferredStyle: .alert)
        vc.present(a, animated: true)
        DispatchQueue.main.asyncAfter(deadline: .now() + duration) { a.dismiss(animated: true) }
    }
}
