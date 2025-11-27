import UIKit

class SearchViewController: UITableViewController, UISearchResultsUpdating {

    private let searchController = UISearchController(searchResultsController: nil)
    private var data: [String] = (1...30).map { "Item \($0)" }
    private var filtered: [String] = []

    init() {
        super.init(style: .insetGrouped)
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
    }

    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "Search Items"
        view.backgroundColor = .systemBackground
        
        setupNavigationBar()
        setupSearchController()
        setupTableView()
    }

    // MARK: - Navigation Bar
    private func setupNavigationBar() {
        if #available(iOS 26.0, *) {
            // iOS 26 native appearance with Liquid Glass effect
            let appearance = UINavigationBarAppearance()
            appearance.configureWithDefaultBackground() // system default Liquid Glass
            appearance.shadowColor = nil
            navigationController?.navigationBar.standardAppearance = appearance
            navigationController?.navigationBar.scrollEdgeAppearance = appearance
            navigationController?.navigationBar.compactAppearance = appearance
            navigationController?.navigationBar.compactScrollEdgeAppearance = appearance

            navigationController?.navigationBar.prefersLargeTitles = true
            navigationItem.largeTitleDisplayMode = .always
            
            // Let system decide the search bar placement
            navigationItem.preferredSearchBarPlacement = .automatic
        } else {
            // Fallback for earlier iOS versions
            let appearance = UINavigationBarAppearance()
            appearance.configureWithTransparentBackground()
            navigationController?.navigationBar.standardAppearance = appearance
            navigationController?.navigationBar.scrollEdgeAppearance = appearance
            navigationController?.navigationBar.prefersLargeTitles = true
            navigationItem.largeTitleDisplayMode = .always
        }
    }

    // MARK: - Search Controller
    private func setupSearchController() {
        searchController.obscuresBackgroundDuringPresentation = false
        searchController.searchResultsUpdater = self
        searchController.searchBar.placeholder = "Search items"
        navigationItem.searchController = searchController
        navigationItem.hidesSearchBarWhenScrolling = false
        definesPresentationContext = true
    }

    // MARK: - TableView
    private func setupTableView() {
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.contentInsetAdjustmentBehavior = .always
    }

    // MARK: - Table view data source
    override func numberOfSections(in tableView: UITableView) -> Int { 1 }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        isFiltering ? filtered.count : data.count
    }

    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        let item = isFiltering ? filtered[indexPath.row] : data[indexPath.row]
        var config = cell.defaultContentConfiguration()
        config.text = item
        cell.contentConfiguration = config
        return cell
    }

    // MARK: - Search Filtering
    var isFiltering: Bool {
        guard let text = searchController.searchBar.text, !text.isEmpty else { return false }
        return true
    }

    func updateSearchResults(for searchController: UISearchController) {
        let text = searchController.searchBar.text ?? ""
        filtered = text.isEmpty ? [] : data.filter { $0.localizedCaseInsensitiveContains(text) }
        tableView.reloadData()
    }
}
