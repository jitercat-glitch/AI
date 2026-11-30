import UIKit

open class Activity: UIViewController {
    private var savedState: Bundle?

    open func onCreate(_ savedInstanceState: Bundle?) {}
    open func onStart() {}
    open func onResume() {}
    open func onPause() {}
    open func onStop() {}
    open func onDestroy() {}

    public final override func viewDidLoad() {
        super.viewDidLoad()
        onCreate(savedState)
    }
    public final override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated); onStart()
    }
    public final override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated); onResume()
    }
    public final override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated); onPause()
    }
    public final override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated); onStop()
    }
    deinit { onDestroy() }

    public func startActivity(_ intent: Intent) {
        guard let cls = intent.target, let next = (cls as? Activity.Type)?.init() else { return }
        next.savedState = intent.extras
        navigationController?.pushViewController(next, animated: true)
    }

    public func finish() {
        if let nav = navigationController, nav.viewControllers.first !== self {
            nav.popViewController(animated: true)
        } else {
            dismiss(animated: true)
        }
    }

    public required override init(nibName nibNameOrNil: String?, bundle nibBundleOrNil: Foundation.Bundle?) {
        super.init(nibName: nibNameOrNil, bundle: nibBundleOrNil)
    }
    public required init?(coder: NSCoder) { super.init(coder: coder) }
    public required init() { super.init(nibName: nil, bundle: nil) }
}
