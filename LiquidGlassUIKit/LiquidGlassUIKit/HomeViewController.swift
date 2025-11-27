import UIKit

class HomeViewController: UIViewController {

    private let scrollView = UIScrollView()
    private let contentView = UIView()

    private let headerImageView: UIImageView = {
        let iv = UIImageView(image: UIImage(named: "header_image"))
        iv.contentMode = .scaleAspectFill
        iv.clipsToBounds = true
        iv.translatesAutoresizingMaskIntoConstraints = false
        return iv
    }()

    private let stackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .vertical
        sv.alignment = .fill
        sv.spacing = 16
        sv.translatesAutoresizingMaskIntoConstraints = false
        return sv
    }()

    private let slider = UISlider()
    private let toggle = UISwitch()
    private let toggleLabel: UILabel = {
        let lbl = UILabel()
        lbl.text = "Enable option"
        lbl.font = .preferredFont(forTextStyle: .body)
        lbl.adjustsFontForContentSizeCategory = true
        lbl.translatesAutoresizingMaskIntoConstraints = false
        return lbl
    }()

    private lazy var moreButton: UIButton = {
        var config = UIButton.Configuration.borderedProminent()
        config.title = "More"
        let btn = UIButton(configuration: config)
        btn.translatesAutoresizingMaskIntoConstraints = false
        return btn
    }()


    private let toolbar = UIToolbar()
    private let backgroundView = UIVisualEffectView(effect: UIBlurEffect(style: .systemUltraThinMaterial))

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.systemBackground
        navigationItem.largeTitleDisplayMode = .always
        navigationController?.navigationBar.prefersLargeTitles = true

        setupHierarchy()
        setupConstraints()
        configureToolbar()
        configureBackgroundView()
        configureMenus()
    }

    // MARK: - Background
    private func configureBackgroundView() {
        backgroundView.translatesAutoresizingMaskIntoConstraints = false
        view.insertSubview(backgroundView, at: 0)

        NSLayoutConstraint.activate([
            backgroundView.topAnchor.constraint(equalTo: view.topAnchor),
            backgroundView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            backgroundView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            backgroundView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])

        if UIAccessibility.isReduceTransparencyEnabled {
            backgroundView.effect = nil
            backgroundView.backgroundColor = UIColor.systemBackground
        }
    }

    // MARK: - Setup Hierarchy
    private func setupHierarchy() {
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(scrollView)
        scrollView.addSubview(contentView)
  

        contentView.addSubview(headerImageView)
        contentView.addSubview(stackView)

        slider.translatesAutoresizingMaskIntoConstraints = false
        toggle.translatesAutoresizingMaskIntoConstraints = false

        let toggleRow = UIStackView(arrangedSubviews: [toggle, toggleLabel])
        toggleRow.axis = .horizontal
        toggleRow.alignment = .center
        toggleRow.spacing = 12
        toggleRow.translatesAutoresizingMaskIntoConstraints = false

        stackView.addArrangedSubview(slider)
        stackView.addArrangedSubview(toggleRow)
        stackView.addArrangedSubview(moreButton)

      

        toolbar.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(toolbar)
    }

    // MARK: - Constraints
    private func setupConstraints() {
        let guide = view.safeAreaLayoutGuide
      
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: guide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: toolbar.topAnchor),

            contentView.topAnchor.constraint(equalTo: scrollView.contentLayoutGuide.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.contentLayoutGuide.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.contentLayoutGuide.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.frameLayoutGuide.widthAnchor),
            
            headerImageView.topAnchor.constraint(equalTo: contentView.topAnchor),
            headerImageView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            headerImageView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            headerImageView.heightAnchor.constraint(equalToConstant: 220),

            stackView.topAnchor.constraint(equalTo: headerImageView.bottomAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.leadingAnchor),
            stackView.trailingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.trailingAnchor),
            stackView.bottomAnchor.constraint(lessThanOrEqualTo: contentView.bottomAnchor, constant: -20),

            toolbar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            toolbar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            toolbar.bottomAnchor.constraint(equalTo: guide.bottomAnchor, constant: -20)
        ])
    }

    // MARK: - Toolbar (Liquid Glass style)
    private func configureToolbar() {
        // Undo/Redo group
        let undo = UIBarButtonItem(systemItem: .undo, primaryAction: UIAction { _ in self.handleUndo() })
        let redo = UIBarButtonItem(systemItem: .redo, primaryAction: UIAction { _ in self.handleRedo() })
        
        let undoRedoGroup = [undo, redo]
        
        // Markup/More group
        let markup = UIBarButtonItem(title: "Markup", image: UIImage(systemName: "pencil.tip"), primaryAction: UIAction { _ in
            self.handleMarkup()
        })
        let more = UIBarButtonItem(title: "More", image: UIImage(systemName: "ellipsis"), primaryAction: UIAction { action in
            self.handleMore(action)
        })
        let markupMoreGroup = [markup, more]

        let fixedSpacer = UIBarButtonItem(systemItem: .fixedSpace)
        fixedSpacer.width = 12

        toolbar.items = undoRedoGroup + [fixedSpacer] + markupMoreGroup

        if #available(iOS 26.0, *) {
            toolbar.backgroundColor = .clear
            toolbar.scrollEdgeAppearance = UIToolbarAppearance()
            toolbar.standardAppearance = UIToolbarAppearance()
            toolbar.standardAppearance.configureWithTransparentBackground()
        }
    }

    // MARK: - Menus
    private func configureMenus() {
        let cut = UIAction(title: "Cut", image: UIImage(systemName: "scissors")) { _ in print("Cut") }
        let copy = UIAction(title: "Copy", image: UIImage(systemName: "doc.on.doc")) { _ in print("Copy") }
        let paste = UIAction(title: "Paste", image: UIImage(systemName: "doc.on.clipboard")) { _ in print("Paste") }

        let menu = UIMenu(title: "Edit Actions", children: [cut, copy, paste])
        moreButton.menu = menu
        moreButton.showsMenuAsPrimaryAction = true
    }

    // MARK: - Actions
    @objc private func handleUndo() {
        let alert = UIAlertController(title: "Undo", message: "There's nothing to undo.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    @objc private func handleRedo() {
        let alert = UIAlertController(title: "Redo", message: "There's nothing to redo.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    @objc private func handleMarkup() {
        let alert = UIAlertController(title: "Markup", message: "Open your markup editor here.", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    @objc private func handleGlassButton() {
        let alert = UIAlertController(title: "Glass Button", message: "Tapped!", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }

    @objc private func handleMore(_ sender: Any) {
        let sheet = UIAlertController(title: "More", message: nil, preferredStyle: .actionSheet)
        sheet.addAction(UIAlertAction(title: "Action 1", style: .default))
        sheet.addAction(UIAlertAction(title: "Action 2", style: .default))
        sheet.addAction(UIAlertAction(title: "Cancel", style: .cancel))

        if let pop = sheet.popoverPresentationController {
            if let barButton = sender as? UIBarButtonItem {
                pop.barButtonItem = barButton
            } else if let button = sender as? UIView {
                pop.sourceView = button
                pop.sourceRect = button.bounds
            } else {
                pop.sourceView = view
                pop.sourceRect = CGRect(x: view.bounds.midX, y: view.bounds.maxY - 1, width: 1, height: 1)
            }
        }
        present(sheet, animated: true)
    }
}
