import UIKit

final class MainViewController: Activity {
    override func onCreate(_ savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        view.backgroundColor = .systemBackground
        title = "Ported"

        let label = UILabel()
        label.text = AndroidResources.string("app_name") ?? "PortedApp"
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)
        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
        ])

        let token = SharedPrefs.default.string("auth_token")
        if token == nil {
            Http.get("https://example.com/ping") { result in
                switch result {
                case .success(let data): print("ping \(data.count) bytes")
                case .failure(let e): DispatchQueue.main.async { Toast.show(self, e.localizedDescription) }
                }
            }
        }
    }
}
