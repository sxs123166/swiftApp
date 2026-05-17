//
//  SecondViewController.swift
//  SwiftApp
//
//  Created by 被风吹落眼泪 on 2026/5/17.
//

import UIKit

// MARK: - SecondViewController

final class SecondViewController: UIViewController {

    // MARK: - Types

    private enum Tab { case aboutMe, moment }

    // MARK: - State

    private var currentTab: Tab = .aboutMe
    private var galleryPage = 0

    // MARK: - Data

    private let galleryColors: [UIColor] = [
        UIColor(red: 0.55, green: 0.45, blue: 0.70, alpha: 1),
        UIColor(red: 0.45, green: 0.55, blue: 0.75, alpha: 1),
        UIColor(red: 0.60, green: 0.50, blue: 0.65, alpha: 1),
        UIColor(red: 0.50, green: 0.60, blue: 0.72, alpha: 1),
    ]

    private let basicInfoTags = [
        "2020/01/24", "Egypt", "167cm",
        "55kg", "Postgraduate", "Writer",
        "Single",
    ]

    private let personalTags: [(String, UIColor, UIColor)] = [
        ("Lively",            UIColor(red: 1.0,  green: 0.82, blue: 0.88, alpha: 1), UIColor(red: 0.82, green: 0.35, blue: 0.55, alpha: 1)),
        ("Clever and lovely", UIColor(red: 1.0,  green: 0.90, blue: 0.78, alpha: 1), UIColor(red: 0.75, green: 0.50, blue: 0.28, alpha: 1)),
        ("Innocent beauty",   UIColor(red: 0.78, green: 0.94, blue: 0.92, alpha: 1), UIColor(red: 0.22, green: 0.60, blue: 0.60, alpha: 1)),
    ]

    // MARK: - Views

    private let bgGrad = CAGradientLayer()

    private lazy var tableView: UITableView = {
        let tv = UITableView(frame: .zero, style: .plain)
        tv.delegate = self
        tv.dataSource = self
        tv.separatorStyle = .none
        tv.backgroundColor = .clear
        tv.showsVerticalScrollIndicator = false
        tv.contentInsetAdjustmentBehavior = .never
        tv.estimatedRowHeight = 160
        tv.rowHeight = UITableView.automaticDimension
        tv.register(PagerCell.self, forCellReuseIdentifier: PagerCell.id)
        if #available(iOS 15.0, *) { tv.sectionHeaderTopPadding = 0 }
        return tv
    }()

    // Gallery (stored so we can update page control)
    private let galleryScroll: UIScrollView = {
        let sv = UIScrollView()
        sv.isPagingEnabled = true
        sv.showsHorizontalScrollIndicator = false
        sv.bounces = false
        return sv
    }()

    // Horizontal tab pager (About Me / Moment)
    private let tabPagerScroll: UIScrollView = {
        let sv = UIScrollView()
        sv.isPagingEnabled = true
        sv.showsHorizontalScrollIndicator = false
        sv.showsVerticalScrollIndicator = false
        sv.bounces = true
        return sv
    }()

    private let galleryPageCtrl: UIPageControl = {
        let pc = UIPageControl()
        pc.currentPageIndicatorTintColor = .white
        pc.pageIndicatorTintColor = UIColor.white.withAlphaComponent(0.45)
        pc.isUserInteractionEnabled = false
        return pc
    }()

    // Floating nav buttons (live in view, not table)
    private let backBtn: UIButton = {
        let b = UIButton(type: .system)
        b.setImage(UIImage(systemName: "chevron.left",
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 13, weight: .semibold)), for: .normal)
        b.tintColor = .white
        b.backgroundColor = UIColor.black.withAlphaComponent(0.28)
        b.layer.cornerRadius = 18
        return b
    }()

    private let editBtn: UIButton = {
        let b = UIButton(type: .system)
        b.setImage(UIImage(systemName: "pencil",
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 13, weight: .semibold)), for: .normal)
        b.tintColor = .white
        b.backgroundColor = UIColor.black.withAlphaComponent(0.28)
        b.layer.cornerRadius = 18
        return b
    }()

    // Tab buttons (used in section header — naturally sticky in .plain style)
    private let aboutMeBtn: UIButton = {
        let b = UIButton(type: .custom)
        b.setTitle("About Me", for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: 15, weight: .semibold)
        b.layer.cornerRadius = 18
        return b
    }()

    private let momentBtn: UIButton = {
        let b = UIButton(type: .custom)
        b.setTitle("Moment 2", for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: 15, weight: .semibold)
        b.layer.cornerRadius = 18
        return b
    }()

    // Cached section header — UITableView .plain sticks it automatically
    private lazy var tabSectionHeader: UIView = {
        let v = UIView()
        v.backgroundColor = UIColor(red: 0.99, green: 0.96, blue: 0.98, alpha: 1)
        let stack = UIStackView(arrangedSubviews: [aboutMeBtn, momentBtn])
        stack.axis = .horizontal
        stack.spacing = 12
        stack.distribution = .fillEqually
        stack.translatesAutoresizingMaskIntoConstraints = false
        v.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: v.topAnchor, constant: 8),
            stack.bottomAnchor.constraint(equalTo: v.bottomAnchor, constant: -8),
            stack.leadingAnchor.constraint(equalTo: v.leadingAnchor, constant: 16),
            stack.trailingAnchor.constraint(equalTo: v.trailingAnchor, constant: -16),
        ])
        return v
    }()

    // Bottom bar
    private let bottomBar = UIView()

    private let completeProfileBtn: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("Complete Profile", for: .normal)
        b.setTitleColor(.white, for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        b.backgroundColor = UIColor(red: 1.0, green: 0.43, blue: 0.36, alpha: 1)
        b.layer.cornerRadius = 24
        return b
    }()

    private let postNewsBtn: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("Post News", for: .normal)
        b.setTitleColor(UIColor(red: 0.45, green: 0.48, blue: 0.56, alpha: 1), for: .normal)
        b.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        b.backgroundColor = UIColor(red: 0.93, green: 0.95, blue: 0.98, alpha: 1)
        b.layer.cornerRadius = 24
        return b
    }()

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        navigationController?.setNavigationBarHidden(true, animated: false)

        setupBackground()
        setupBottomBar()
        setupTableView()
        setupFloatingButtons()
        buildTableHeader()
        setupTabPager()

        aboutMeBtn.addTarget(self, action: #selector(onAboutMe), for: .touchUpInside)
        momentBtn.addTarget(self, action: #selector(onMoment), for: .touchUpInside)
        backBtn.addTarget(self, action: #selector(onBack), for: .touchUpInside)

        refreshTabStyle()
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        bgGrad.frame = view.bounds
        sizeTableHeader()
    }

    // MARK: - Setup

    private func setupBackground() {
        bgGrad.colors = [
            UIColor(red: 1.0, green: 0.93, blue: 0.96, alpha: 1).cgColor,
            UIColor(red: 0.95, green: 0.92, blue: 1.0, alpha: 1).cgColor,
        ]
        bgGrad.startPoint = .zero
        bgGrad.endPoint = CGPoint(x: 1, y: 1)
        view.layer.insertSublayer(bgGrad, at: 0)
    }

    private func setupBottomBar() {
        bottomBar.backgroundColor = .white
        let sep = UIView()
        sep.backgroundColor = UIColor(white: 0.90, alpha: 1)

        [bottomBar, completeProfileBtn, postNewsBtn, sep].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        bottomBar.addSubview(sep)
        bottomBar.addSubview(completeProfileBtn)
        bottomBar.addSubview(postNewsBtn)
        view.addSubview(bottomBar)

        NSLayoutConstraint.activate([
            bottomBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomBar.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            sep.topAnchor.constraint(equalTo: bottomBar.topAnchor),
            sep.leadingAnchor.constraint(equalTo: bottomBar.leadingAnchor),
            sep.trailingAnchor.constraint(equalTo: bottomBar.trailingAnchor),
            sep.heightAnchor.constraint(equalToConstant: 0.5),

            completeProfileBtn.topAnchor.constraint(equalTo: bottomBar.topAnchor, constant: 14),
            completeProfileBtn.leadingAnchor.constraint(equalTo: bottomBar.leadingAnchor, constant: 16),
            completeProfileBtn.heightAnchor.constraint(equalToConstant: 48),
            completeProfileBtn.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -12),

            postNewsBtn.topAnchor.constraint(equalTo: completeProfileBtn.topAnchor),
            postNewsBtn.leadingAnchor.constraint(equalTo: completeProfileBtn.trailingAnchor, constant: 12),
            postNewsBtn.trailingAnchor.constraint(equalTo: bottomBar.trailingAnchor, constant: -16),
            postNewsBtn.heightAnchor.constraint(equalToConstant: 48),
            postNewsBtn.widthAnchor.constraint(equalTo: completeProfileBtn.widthAnchor),
        ])
    }

    private func setupTableView() {
        tableView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(tableView)
        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: bottomBar.topAnchor),
        ])
    }

    private func setupFloatingButtons() {
        [backBtn, editBtn].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        NSLayoutConstraint.activate([
            backBtn.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 8),
            backBtn.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            backBtn.widthAnchor.constraint(equalToConstant: 36),
            backBtn.heightAnchor.constraint(equalToConstant: 36),

            editBtn.topAnchor.constraint(equalTo: backBtn.topAnchor),
            editBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            editBtn.widthAnchor.constraint(equalToConstant: 36),
            editBtn.heightAnchor.constraint(equalToConstant: 36),
        ])
    }

    // MARK: - Table Header (gallery + profile card)

    private func buildTableHeader() {
        tableView.tableHeaderView = makeHeaderView()
    }

    private func makeHeaderView() -> UIView {
        let container = UIView()

        // Gallery scroll
        galleryScroll.delegate = self
        galleryPageCtrl.numberOfPages = galleryColors.count
        galleryScroll.addGestureRecognizer(
            UITapGestureRecognizer(target: self, action: #selector(galleryTapped))
        )

        let pageStack = UIStackView()
        pageStack.axis = .horizontal
        pageStack.spacing = 0
        pageStack.distribution = .fill
        galleryScroll.addSubview(pageStack)
        [galleryScroll, pageStack].forEach { $0.translatesAutoresizingMaskIntoConstraints = false }

        NSLayoutConstraint.activate([
            pageStack.topAnchor.constraint(equalTo: galleryScroll.contentLayoutGuide.topAnchor),
            pageStack.bottomAnchor.constraint(equalTo: galleryScroll.contentLayoutGuide.bottomAnchor),
            pageStack.leadingAnchor.constraint(equalTo: galleryScroll.contentLayoutGuide.leadingAnchor),
            pageStack.trailingAnchor.constraint(equalTo: galleryScroll.contentLayoutGuide.trailingAnchor),
            pageStack.heightAnchor.constraint(equalTo: galleryScroll.frameLayoutGuide.heightAnchor),
        ])
        for color in galleryColors {
            let p = UIView()
            p.backgroundColor = color
            pageStack.addArrangedSubview(p)
            p.widthAnchor.constraint(equalTo: galleryScroll.frameLayoutGuide.widthAnchor).isActive = true
        }

        // Profile card (overlaps gallery bottom)
        let card = UIView()
        card.backgroundColor = .white
        card.layer.cornerRadius = 24
        card.layer.maskedCorners = [.layerMinXMinYCorner, .layerMaxXMinYCorner]

        let avatarBg = UIView()
        avatarBg.backgroundColor = UIColor(red: 0.92, green: 0.88, blue: 0.96, alpha: 1)
        avatarBg.layer.cornerRadius = 36
        avatarBg.layer.borderWidth = 3
        avatarBg.layer.borderColor = UIColor.white.cgColor

        let avatarIV = UIImageView()
        avatarIV.image = UIImage(systemName: "person.fill",
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 28, weight: .medium))
        avatarIV.tintColor = UIColor(red: 0.65, green: 0.55, blue: 0.78, alpha: 1)
        avatarIV.contentMode = .scaleAspectFit
        avatarBg.addSubview(avatarIV)
        avatarIV.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            avatarIV.centerXAnchor.constraint(equalTo: avatarBg.centerXAnchor),
            avatarIV.centerYAnchor.constraint(equalTo: avatarBg.centerYAnchor),
        ])

        let nameLbl = UILabel()
        nameLbl.text = "Adelaide Gross"
        nameLbl.font = .systemFont(ofSize: 22, weight: .bold)
        nameLbl.textColor = UIColor(red: 0.12, green: 0.10, blue: 0.18, alpha: 1)

        let tagsRow = makeProfileTagsRow()

        [avatarBg, nameLbl, tagsRow].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            card.addSubview($0)
        }
        NSLayoutConstraint.activate([
            avatarBg.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            avatarBg.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            avatarBg.widthAnchor.constraint(equalToConstant: 72),
            avatarBg.heightAnchor.constraint(equalToConstant: 72),

            nameLbl.topAnchor.constraint(equalTo: avatarBg.bottomAnchor, constant: 10),
            nameLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            nameLbl.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),

            tagsRow.topAnchor.constraint(equalTo: nameLbl.bottomAnchor, constant: 8),
            tagsRow.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            tagsRow.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -20),
        ])

        [galleryScroll, galleryPageCtrl, card].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            container.addSubview($0)
        }
        NSLayoutConstraint.activate([
            galleryScroll.topAnchor.constraint(equalTo: container.topAnchor),
            galleryScroll.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            galleryScroll.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            galleryScroll.heightAnchor.constraint(equalToConstant: 280),

            galleryPageCtrl.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            galleryPageCtrl.bottomAnchor.constraint(equalTo: galleryScroll.bottomAnchor, constant: -16),

            // card overlaps gallery by 56 pt → rounded corners appear in gallery area
            card.topAnchor.constraint(equalTo: galleryScroll.bottomAnchor, constant: -56),
            card.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            card.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            card.bottomAnchor.constraint(equalTo: container.bottomAnchor),
        ])

        return container
    }

    private func makeProfileTagsRow() -> UIStackView {
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 8
        stack.alignment = .center

        stack.addArrangedSubview(pill("♀ 24",
            bg: UIColor(red: 1.0, green: 0.82, blue: 0.88, alpha: 1),
            fg: UIColor(red: 0.85, green: 0.35, blue: 0.55, alpha: 1)))

        let flag = UILabel()
        flag.text = "🏳️‍🌈"
        flag.font = .systemFont(ofSize: 16)
        stack.addArrangedSubview(flag)

        stack.addArrangedSubview(pill("INFP",
            bg: UIColor(red: 0.94, green: 0.90, blue: 1.0, alpha: 1),
            fg: UIColor(red: 0.55, green: 0.38, blue: 0.88, alpha: 1),
            border: UIColor(red: 0.65, green: 0.50, blue: 0.90, alpha: 1)))

        stack.addArrangedSubview(pill("ID 12236 📋",
            bg: UIColor(white: 0.93, alpha: 1),
            fg: UIColor(red: 0.45, green: 0.48, blue: 0.56, alpha: 1)))

        return stack
    }

    /// Self-sizes the tableHeaderView each layout pass (standard pattern for autolayout headers).
    private func sizeTableHeader() {
        guard let h = tableView.tableHeaderView else { return }
        let target = CGSize(width: tableView.bounds.width, height: UIView.layoutFittingCompressedSize.height)
        let sz = h.systemLayoutSizeFitting(target,
            withHorizontalFittingPriority: .required,
            verticalFittingPriority: .fittingSizeLevel)
        guard sz.height != h.frame.size.height else { return }
        h.frame.size.height = sz.height
        tableView.tableHeaderView = h
    }

    // MARK: - Tab Pager

    private func setupTabPager() {
        tabPagerScroll.delegate = self

        let aboutMePage = makeAboutMePageView()
        let momentPage  = makeMomentPageView()

        let hStack = UIStackView(arrangedSubviews: [aboutMePage, momentPage])
        hStack.axis = .horizontal
        hStack.spacing = 0
        hStack.alignment = .top

        tabPagerScroll.addSubview(hStack)
        hStack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            hStack.topAnchor.constraint(equalTo: tabPagerScroll.contentLayoutGuide.topAnchor),
            hStack.leadingAnchor.constraint(equalTo: tabPagerScroll.contentLayoutGuide.leadingAnchor),
            hStack.trailingAnchor.constraint(equalTo: tabPagerScroll.contentLayoutGuide.trailingAnchor),
            hStack.bottomAnchor.constraint(equalTo: tabPagerScroll.contentLayoutGuide.bottomAnchor),
            // Disable vertical scrolling: frame height == content height
            tabPagerScroll.frameLayoutGuide.heightAnchor.constraint(
                equalTo: tabPagerScroll.contentLayoutGuide.heightAnchor),
            // Each page occupies exactly one screen width
            aboutMePage.widthAnchor.constraint(equalTo: tabPagerScroll.frameLayoutGuide.widthAnchor),
            momentPage.widthAnchor.constraint(equalTo: tabPagerScroll.frameLayoutGuide.widthAnchor),
        ])
    }

    // MARK: About Me page

    private func makeAboutMePageView() -> UIView {
        let page = UIView()
        page.backgroundColor = .clear

        let stack = UIStackView(arrangedSubviews: [
            makeBioCardView(),
            makeBasicInfoCardView(),
            makePersonalTagsCardView(),
        ])
        stack.axis = .vertical
        stack.spacing = 0

        page.addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: page.topAnchor),
            stack.leadingAnchor.constraint(equalTo: page.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: page.trailingAnchor),
            stack.bottomAnchor.constraint(equalTo: page.bottomAnchor),
        ])
        return page
    }

    private func makeBioCardView() -> UIView {
        let container = cardContainer()
        let card = container.subviews[0]

        let titleLbl = UILabel()
        titleLbl.text = "Bio"
        titleLbl.font = .systemFont(ofSize: 16, weight: .bold)
        titleLbl.textColor = UIColor(red: 0.12, green: 0.10, blue: 0.18, alpha: 1)

        let editIcon = UIButton(type: .system)
        editIcon.setImage(UIImage(systemName: "pencil",
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 13, weight: .medium)), for: .normal)
        editIcon.tintColor = UIColor(red: 0.60, green: 0.62, blue: 0.70, alpha: 1)

        let bodyLbl = UILabel()
        bodyLbl.text = "Your story is waiting to be told. Add a bio and let others know the real you!"
        bodyLbl.font = .systemFont(ofSize: 14)
        bodyLbl.textColor = UIColor(red: 0.48, green: 0.50, blue: 0.58, alpha: 1)
        bodyLbl.numberOfLines = 0

        [titleLbl, editIcon, bodyLbl].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            card.addSubview($0)
        }
        NSLayoutConstraint.activate([
            titleLbl.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            titleLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),

            editIcon.centerYAnchor.constraint(equalTo: titleLbl.centerYAnchor),
            editIcon.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -12),
            editIcon.widthAnchor.constraint(equalToConstant: 28),
            editIcon.heightAnchor.constraint(equalToConstant: 28),

            bodyLbl.topAnchor.constraint(equalTo: titleLbl.bottomAnchor, constant: 10),
            bodyLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            bodyLbl.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            bodyLbl.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -16),
        ])
        return container
    }

    private func makeBasicInfoCardView() -> UIView {
        let container = cardContainer()
        let card = container.subviews[0]

        let titleLbl = UILabel()
        titleLbl.text = "Basic Information"
        titleLbl.font = .systemFont(ofSize: 16, weight: .bold)
        titleLbl.textColor = UIColor(red: 0.12, green: 0.10, blue: 0.18, alpha: 1)

        let flowStack = UIStackView()
        flowStack.axis = .vertical
        flowStack.spacing = 8
        flowStack.alignment = .leading

        let rows = stride(from: 0, to: basicInfoTags.count, by: 3).map {
            Array(basicInfoTags[$0 ..< min($0 + 3, basicInfoTags.count)])
        }
        for row in rows {
            let rowStack = UIStackView()
            rowStack.axis = .horizontal
            rowStack.spacing = 8
            for tag in row {
                rowStack.addArrangedSubview(pill(tag,
                    bg: UIColor(white: 0.93, alpha: 1),
                    fg: UIColor(red: 0.38, green: 0.40, blue: 0.48, alpha: 1)))
            }
            flowStack.addArrangedSubview(rowStack)
        }

        [titleLbl, flowStack].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            card.addSubview($0)
        }
        NSLayoutConstraint.activate([
            titleLbl.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            titleLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            titleLbl.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),

            flowStack.topAnchor.constraint(equalTo: titleLbl.bottomAnchor, constant: 12),
            flowStack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            flowStack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            flowStack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -16),
        ])
        return container
    }

    private func makePersonalTagsCardView() -> UIView {
        let container = cardContainer()
        let card = container.subviews[0]

        let titleLbl = UILabel()
        titleLbl.text = "Personalized Tags"
        titleLbl.font = .systemFont(ofSize: 16, weight: .bold)
        titleLbl.textColor = UIColor(red: 0.12, green: 0.10, blue: 0.18, alpha: 1)

        let editIcon = UIButton(type: .system)
        editIcon.setImage(UIImage(systemName: "pencil",
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 13, weight: .medium)), for: .normal)
        editIcon.tintColor = UIColor(red: 0.60, green: 0.62, blue: 0.70, alpha: 1)

        let flowStack = UIStackView()
        flowStack.axis = .vertical
        flowStack.spacing = 8
        flowStack.alignment = .leading

        let rows = stride(from: 0, to: personalTags.count, by: 2).map {
            Array(personalTags[$0 ..< min($0 + 2, personalTags.count)])
        }
        for row in rows {
            let rowStack = UIStackView()
            rowStack.axis = .horizontal
            rowStack.spacing = 8
            for (text, bg, fg) in row {
                rowStack.addArrangedSubview(pill(text, bg: bg, fg: fg))
            }
            flowStack.addArrangedSubview(rowStack)
        }

        [titleLbl, editIcon, flowStack].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            card.addSubview($0)
        }
        NSLayoutConstraint.activate([
            titleLbl.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            titleLbl.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),

            editIcon.centerYAnchor.constraint(equalTo: titleLbl.centerYAnchor),
            editIcon.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -12),
            editIcon.widthAnchor.constraint(equalToConstant: 28),
            editIcon.heightAnchor.constraint(equalToConstant: 28),

            flowStack.topAnchor.constraint(equalTo: titleLbl.bottomAnchor, constant: 12),
            flowStack.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 16),
            flowStack.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -16),
            flowStack.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -16),
        ])
        return container
    }

    // MARK: Moment page

    private func makeMomentPageView() -> UIView {
        let page = UIView()
        page.backgroundColor = .clear

        let cards = (0..<18).map { makeMomentCardView(index: $0) }
        let stack = UIStackView(arrangedSubviews: cards)
        stack.axis = .vertical
        stack.spacing = 0

        page.addSubview(stack)
        stack.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: page.topAnchor),
            stack.leadingAnchor.constraint(equalTo: page.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: page.trailingAnchor),
            stack.bottomAnchor.constraint(equalTo: page.bottomAnchor),
        ])
        return page
    }

    private func makeMomentCardView(index: Int) -> UIView {
        let container = cardContainer()
        let card = container.subviews[0]

        let thumb = UIView()
        thumb.backgroundColor = galleryColors[index % galleryColors.count]
        thumb.layer.cornerRadius = 10
        thumb.layer.masksToBounds = true

        let titleLbl = UILabel()
        titleLbl.text = "Shared a new moment #\(index + 1)"
        titleLbl.font = .systemFont(ofSize: 15, weight: .semibold)
        titleLbl.textColor = UIColor(red: 0.12, green: 0.10, blue: 0.18, alpha: 1)
        titleLbl.numberOfLines = 2

        let subtitleLbl = UILabel()
        subtitleLbl.text = "2 hours ago · \(13 + index) likes"
        subtitleLbl.font = .systemFont(ofSize: 13)
        subtitleLbl.textColor = UIColor(red: 0.50, green: 0.52, blue: 0.60, alpha: 1)

        [thumb, titleLbl, subtitleLbl].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            card.addSubview($0)
        }
        NSLayoutConstraint.activate([
            thumb.topAnchor.constraint(equalTo: card.topAnchor, constant: 12),
            thumb.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 12),
            thumb.widthAnchor.constraint(equalToConstant: 72),
            thumb.heightAnchor.constraint(equalToConstant: 72),
            thumb.bottomAnchor.constraint(lessThanOrEqualTo: card.bottomAnchor, constant: -12),

            titleLbl.topAnchor.constraint(equalTo: card.topAnchor, constant: 16),
            titleLbl.leadingAnchor.constraint(equalTo: thumb.trailingAnchor, constant: 12),
            titleLbl.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -12),

            subtitleLbl.topAnchor.constraint(equalTo: titleLbl.bottomAnchor, constant: 6),
            subtitleLbl.leadingAnchor.constraint(equalTo: titleLbl.leadingAnchor),
            subtitleLbl.trailingAnchor.constraint(equalTo: titleLbl.trailingAnchor),
            subtitleLbl.bottomAnchor.constraint(lessThanOrEqualTo: card.bottomAnchor, constant: -12),
        ])

        // Ensure card height fits thumb
        card.heightAnchor.constraint(greaterThanOrEqualToConstant: 96).isActive = true

        return container
    }

    // Card container: white rounded card with 8pt vertical / 16pt horizontal inset
    private func cardContainer() -> UIView {
        let container = UIView()
        container.backgroundColor = .clear

        let card = UIView()
        card.backgroundColor = .white
        card.layer.cornerRadius = 16
        card.layer.shadowColor = UIColor.black.cgColor
        card.layer.shadowOpacity = 0.06
        card.layer.shadowOffset = CGSize(width: 0, height: 2)
        card.layer.shadowRadius = 8

        container.addSubview(card)
        card.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            card.topAnchor.constraint(equalTo: container.topAnchor, constant: 8),
            card.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -8),
            card.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            card.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
        ])
        return container
    }

    // MARK: - Tab Style

    private func refreshTabStyle() {
        let dark = UIColor(red: 0.12, green: 0.16, blue: 0.30, alpha: 1)
        let dim  = UIColor(red: 0.45, green: 0.48, blue: 0.58, alpha: 1)
        for (btn, on) in [(aboutMeBtn, currentTab == .aboutMe), (momentBtn, currentTab == .moment)] {
            btn.backgroundColor = on ? dark : .white
            btn.setTitleColor(on ? .white : dim, for: .normal)
            btn.layer.borderWidth = on ? 0 : 1
            btn.layer.borderColor = UIColor(white: 0.88, alpha: 1).cgColor
        }
    }

    // MARK: - Actions

    @objc private func onAboutMe() {
        currentTab = .aboutMe
        refreshTabStyle()
        tabPagerScroll.setContentOffset(.zero, animated: true)
    }

    @objc private func onMoment() {
        currentTab = .moment
        refreshTabStyle()
        tabPagerScroll.setContentOffset(CGPoint(x: view.bounds.width, y: 0), animated: true)
    }

    @objc private func onBack() {
        guard let nav = navigationController, nav.viewControllers.count > 1 else { return }
        nav.popViewController(animated: true)
    }

    @objc private func galleryTapped() {
        let vc = GalleryPreviewVC(colors: galleryColors, startIndex: galleryPage)
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true)
    }

    // MARK: - Pill factory

    static func pill(_ text: String, bg: UIColor, fg: UIColor, border: UIColor? = nil) -> UIView {
        let v = UIView()
        v.backgroundColor = bg
        v.layer.cornerRadius = 11
        v.layer.masksToBounds = true
        if let b = border { v.layer.borderWidth = 1.5; v.layer.borderColor = b.cgColor }

        let lbl = UILabel()
        lbl.text = text
        lbl.font = .systemFont(ofSize: 12, weight: .medium)
        lbl.textColor = fg
        v.addSubview(lbl)
        lbl.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            lbl.topAnchor.constraint(equalTo: v.topAnchor, constant: 4),
            lbl.bottomAnchor.constraint(equalTo: v.bottomAnchor, constant: -4),
            lbl.leadingAnchor.constraint(equalTo: v.leadingAnchor, constant: 8),
            lbl.trailingAnchor.constraint(equalTo: v.trailingAnchor, constant: -8),
        ])
        return v
    }

    private func pill(_ text: String, bg: UIColor, fg: UIColor, border: UIColor? = nil) -> UIView {
        SecondViewController.pill(text, bg: bg, fg: fg, border: border)
    }
}

// MARK: - UIScrollViewDelegate

extension SecondViewController: UIScrollViewDelegate {
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard scrollView.bounds.width > 0 else { return }
        if scrollView === galleryScroll {
            galleryPage = Int(round(scrollView.contentOffset.x / scrollView.bounds.width))
            galleryPageCtrl.currentPage = galleryPage
        } else if scrollView === tabPagerScroll {
            let page = Int(round(scrollView.contentOffset.x / scrollView.bounds.width))
            let newTab: Tab = page == 0 ? .aboutMe : .moment
            guard newTab != currentTab else { return }
            currentTab = newTab
            refreshTabStyle()
        }
    }
}

// MARK: - UITableViewDelegate / DataSource

extension SecondViewController: UITableViewDelegate, UITableViewDataSource {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        1
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: PagerCell.id, for: indexPath) as! PagerCell
        cell.embed(scrollView: tabPagerScroll)
        return cell
    }

    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        tabSectionHeader
    }

    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        52
    }
}

// MARK: - PagerCell

private final class PagerCell: UITableViewCell {
    static let id = "PagerCell"

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        backgroundColor = .clear
        contentView.backgroundColor = .clear
    }

    required init?(coder: NSCoder) { fatalError() }

    /// Embeds the pager scroll view into this cell, wiring it to fill the cell's contentView.
    func embed(scrollView: UIScrollView) {
        guard scrollView.superview !== contentView else { return }
        scrollView.removeFromSuperview()
        contentView.addSubview(scrollView)
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: contentView.topAnchor),
            scrollView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            scrollView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
        ])
    }
}

// MARK: - GalleryPreviewVC

private final class GalleryPreviewVC: UIViewController, UIScrollViewDelegate {

    private let colors: [UIColor]
    private let startIndex: Int
    private var jumped = false

    private let scroll: UIScrollView = {
        let sv = UIScrollView()
        sv.isPagingEnabled = true
        sv.showsHorizontalScrollIndicator = false
        sv.bounces = false
        sv.backgroundColor = .black
        return sv
    }()

    private let pageCtrl = UIPageControl()
    private let closeBtn = UIButton(type: .system)

    init(colors: [UIColor], startIndex: Int) {
        self.colors = colors
        self.startIndex = startIndex
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .black
        scroll.delegate = self

        pageCtrl.numberOfPages = colors.count
        pageCtrl.currentPage = startIndex
        pageCtrl.currentPageIndicatorTintColor = .white
        pageCtrl.pageIndicatorTintColor = UIColor.white.withAlphaComponent(0.45)

        closeBtn.setImage(UIImage(systemName: "xmark",
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 18, weight: .medium)), for: .normal)
        closeBtn.tintColor = .white
        closeBtn.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        closeBtn.layer.cornerRadius = 20
        closeBtn.addTarget(self, action: #selector(close), for: .touchUpInside)

        // Pages in horizontal stack inside scroll
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.spacing = 0
        stack.distribution = .fill
        scroll.addSubview(stack)

        [scroll, pageCtrl, closeBtn, stack].forEach { $0.translatesAutoresizingMaskIntoConstraints = false }
        [scroll, pageCtrl, closeBtn].forEach { view.addSubview($0) }

        NSLayoutConstraint.activate([
            scroll.topAnchor.constraint(equalTo: view.topAnchor),
            scroll.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            scroll.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            scroll.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            stack.topAnchor.constraint(equalTo: scroll.contentLayoutGuide.topAnchor),
            stack.bottomAnchor.constraint(equalTo: scroll.contentLayoutGuide.bottomAnchor),
            stack.leadingAnchor.constraint(equalTo: scroll.contentLayoutGuide.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: scroll.contentLayoutGuide.trailingAnchor),
            stack.heightAnchor.constraint(equalTo: scroll.frameLayoutGuide.heightAnchor),

            pageCtrl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            pageCtrl.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -24),

            closeBtn.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 12),
            closeBtn.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            closeBtn.widthAnchor.constraint(equalToConstant: 40),
            closeBtn.heightAnchor.constraint(equalToConstant: 40),
        ])

        for color in colors {
            let p = UIView()
            p.backgroundColor = color
            stack.addArrangedSubview(p)
            p.widthAnchor.constraint(equalTo: scroll.frameLayoutGuide.widthAnchor).isActive = true
        }
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        guard !jumped, scroll.bounds.width > 0 else { return }
        jumped = true
        scroll.contentOffset.x = CGFloat(startIndex) * scroll.bounds.width
    }

    @objc private func close() { dismiss(animated: true) }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard scrollView.bounds.width > 0 else { return }
        pageCtrl.currentPage = Int(round(scrollView.contentOffset.x / scrollView.bounds.width))
    }
}
