//
//  HomeViewController.swift
//  SwiftApp
//
//  Created by 被风吹落眼泪 on 2026/5/17.
//

import UIKit

// MARK: - Data Model

struct InterpretationItem {
    let tabTitle: String
    let cardTitle: String
    let cardBody: String
}

// MARK: - HomeViewController

class HomeViewController: UIViewController {

    // MARK: Data

    private let items: [InterpretationItem] = [
        InterpretationItem(
            tabTitle: "Basic\nInterpretation",
            cardTitle: "Born Adventurer",
            cardBody: "You are a born adventurer, with a free spirit that always yearns for distant places, combined with a keen emotional radar and a remarkable ability to empathize."
        ),
        InterpretationItem(
            tabTitle: "Intelligent\nInterpretation",
            cardTitle: "Deep Thinker",
            cardBody: "Your analytical mind cuts through complexity with ease. You approach every challenge with curiosity and a desire to understand the world at its deepest level."
        ),
        InterpretationItem(
            tabTitle: "Best\nComplement",
            cardTitle: "Harmony Seeker",
            cardBody: "You thrive in partnership, naturally balancing your strengths with others. Your warmth and intuition make you an ideal collaborator and trusted confidant."
        ),
        InterpretationItem(
            tabTitle: "Compatibility",
            cardTitle: "Cosmic Alignment",
            cardBody: "The stars reveal a powerful resonance between your energy and those around you. Your connections are often fated, filled with depth and transformative potential."
        ),
    ]

    private var selectedIndex: Int = 0
    private var isSyncingScroll = false
    private var didCenterInitialTab = false

    // MARK: Views

    private let tabBarBackgroundView: UIView = {
        let v = UIView()
        v.backgroundColor = .white
        v.layer.cornerRadius = 14
        v.layer.masksToBounds = true
        return v
    }()

    private let tabScrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.showsHorizontalScrollIndicator = false
        sv.backgroundColor = .clear
        return sv
    }()

    private let tabStackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .horizontal
        sv.spacing = 0
        sv.alignment = .fill
        sv.distribution = .fill
        return sv
    }()

    private var tabButtons: [UIButton] = []

    private let contentScrollView: UIScrollView = {
        let sv = UIScrollView()
        sv.isPagingEnabled = true
        sv.showsHorizontalScrollIndicator = false
        sv.bounces = true
        sv.backgroundColor = .clear
        return sv
    }()

    private let contentStackView: UIStackView = {
        let sv = UIStackView()
        sv.axis = .horizontal
        sv.spacing = 0
        sv.alignment = .fill
        sv.distribution = .fillEqually
        return sv
    }()

    // MARK: Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor(red: 0.97, green: 0.97, blue: 0.99, alpha: 1)
        setupTabBar()
        setupContentPager()
        updateTabSelection(at: selectedIndex, animated: false)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        guard !didCenterInitialTab else { return }
        didCenterInitialTab = true
        centerTab(at: selectedIndex, animated: false)
    }

    // MARK: Setup

    private func setupTabBar() {
        view.addSubview(tabBarBackgroundView)
        tabBarBackgroundView.addSubview(tabScrollView)
        tabScrollView.addSubview(tabStackView)

        tabBarBackgroundView.translatesAutoresizingMaskIntoConstraints = false
        tabScrollView.translatesAutoresizingMaskIntoConstraints = false
        tabStackView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            tabBarBackgroundView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 16),
            tabBarBackgroundView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            tabBarBackgroundView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
            tabBarBackgroundView.heightAnchor.constraint(equalToConstant: 72),

            tabScrollView.topAnchor.constraint(equalTo: tabBarBackgroundView.topAnchor),
            tabScrollView.bottomAnchor.constraint(equalTo: tabBarBackgroundView.bottomAnchor),
            tabScrollView.leadingAnchor.constraint(equalTo: tabBarBackgroundView.leadingAnchor),
            tabScrollView.trailingAnchor.constraint(equalTo: tabBarBackgroundView.trailingAnchor),

            tabStackView.topAnchor.constraint(equalTo: tabScrollView.contentLayoutGuide.topAnchor),
            tabStackView.bottomAnchor.constraint(equalTo: tabScrollView.contentLayoutGuide.bottomAnchor),
            tabStackView.leadingAnchor.constraint(equalTo: tabScrollView.contentLayoutGuide.leadingAnchor),
            tabStackView.trailingAnchor.constraint(equalTo: tabScrollView.contentLayoutGuide.trailingAnchor),
            tabStackView.heightAnchor.constraint(equalTo: tabScrollView.frameLayoutGuide.heightAnchor),
        ])

        for (index, item) in items.enumerated() {
            let tab = makeTabButton(title: item.tabTitle, index: index)
            tabStackView.addArrangedSubview(tab)
            tabButtons.append(tab)
        }
    }

    private func setupContentPager() {
        contentScrollView.delegate = self
        view.addSubview(contentScrollView)
        contentScrollView.addSubview(contentStackView)

        contentScrollView.translatesAutoresizingMaskIntoConstraints = false
        contentStackView.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            contentScrollView.topAnchor.constraint(equalTo: tabBarBackgroundView.bottomAnchor, constant: 16),
            contentScrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            contentScrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            contentScrollView.bottomAnchor.constraint(lessThanOrEqualTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -16),

            contentStackView.topAnchor.constraint(equalTo: contentScrollView.contentLayoutGuide.topAnchor),
            contentStackView.bottomAnchor.constraint(equalTo: contentScrollView.contentLayoutGuide.bottomAnchor),
            contentStackView.leadingAnchor.constraint(equalTo: contentScrollView.contentLayoutGuide.leadingAnchor),
            contentStackView.trailingAnchor.constraint(equalTo: contentScrollView.contentLayoutGuide.trailingAnchor),
            contentStackView.heightAnchor.constraint(equalTo: contentScrollView.frameLayoutGuide.heightAnchor),
        ])

        for item in items {
            let pageContainer = UIView()
            let card = makeContentCard(item: item)
            pageContainer.addSubview(card)
            contentStackView.addArrangedSubview(pageContainer)

            pageContainer.translatesAutoresizingMaskIntoConstraints = false
            card.translatesAutoresizingMaskIntoConstraints = false

            NSLayoutConstraint.activate([
                pageContainer.widthAnchor.constraint(equalTo: contentScrollView.frameLayoutGuide.widthAnchor),

                card.topAnchor.constraint(equalTo: pageContainer.topAnchor),
                card.bottomAnchor.constraint(equalTo: pageContainer.bottomAnchor),
                card.leadingAnchor.constraint(equalTo: pageContainer.leadingAnchor, constant: 16),
                card.trailingAnchor.constraint(equalTo: pageContainer.trailingAnchor, constant: -16),
            ])
        }
    }

    private func makeTabButton(title: String, index: Int) -> UIButton {
        let button = UIButton(type: .custom)
        button.tag = index

        let label = UILabel()
        label.text = title
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = UIColor(red: 0.55, green: 0.52, blue: 0.62, alpha: 1)
        label.textAlignment = .center
        label.numberOfLines = 2
        label.isUserInteractionEnabled = false
        label.translatesAutoresizingMaskIntoConstraints = false

        let indicator = UIView()
        indicator.backgroundColor = .clear
        indicator.layer.cornerRadius = 2
        indicator.tag = 999
        indicator.isUserInteractionEnabled = false
        indicator.translatesAutoresizingMaskIntoConstraints = false

        button.addSubview(label)
        button.addSubview(indicator)
        button.backgroundColor = .clear
        button.layer.cornerRadius = 14
        button.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            button.widthAnchor.constraint(greaterThanOrEqualToConstant: 90),

            label.topAnchor.constraint(equalTo: button.topAnchor, constant: 10),
            label.leadingAnchor.constraint(equalTo: button.leadingAnchor, constant: 12),
            label.trailingAnchor.constraint(equalTo: button.trailingAnchor, constant: -12),

            indicator.topAnchor.constraint(equalTo: label.bottomAnchor, constant: 6),
            indicator.bottomAnchor.constraint(equalTo: button.bottomAnchor, constant: -8),
            indicator.centerXAnchor.constraint(equalTo: button.centerXAnchor),
            indicator.widthAnchor.constraint(equalToConstant: 28),
            indicator.heightAnchor.constraint(equalToConstant: 3),
        ])

        button.addTarget(self, action: #selector(tabButtonTapped(_:)), for: .touchUpInside)
        return button
    }

    private func makeContentCard(item: InterpretationItem) -> UIView {
        let card = UIView()
        card.backgroundColor = UIColor(red: 0.97, green: 0.96, blue: 1.0, alpha: 1)
        card.layer.cornerRadius = 20
        card.layer.shadowColor = UIColor.black.cgColor
        card.layer.shadowOpacity = 0.06
        card.layer.shadowOffset = CGSize(width: 0, height: 4)
        card.layer.shadowRadius = 12

        let iconContainer = UIView()
        iconContainer.backgroundColor = .white
        iconContainer.layer.cornerRadius = 16
        iconContainer.layer.shadowColor = UIColor(red: 0.6, green: 0.4, blue: 1.0, alpha: 1).cgColor
        iconContainer.layer.shadowOpacity = 0.15
        iconContainer.layer.shadowOffset = CGSize(width: 0, height: 2)
        iconContainer.layer.shadowRadius = 6

        let iconImageView = UIImageView()
        iconImageView.contentMode = .scaleAspectFit
        iconImageView.tintColor = UIColor(red: 0.55, green: 0.40, blue: 0.90, alpha: 1)
        let config = UIImage.SymbolConfiguration(pointSize: 26, weight: .medium)
        iconImageView.image = UIImage(systemName: "book.pages.fill", withConfiguration: config)

        let sparkleLarge = UILabel()
        sparkleLarge.text = "✦"
        sparkleLarge.font = .systemFont(ofSize: 18, weight: .thin)
        sparkleLarge.textColor = UIColor(red: 0.70, green: 0.60, blue: 0.95, alpha: 0.8)

        let sparkleSmall = UILabel()
        sparkleSmall.text = "✦"
        sparkleSmall.font = .systemFont(ofSize: 10, weight: .thin)
        sparkleSmall.textColor = UIColor(red: 0.70, green: 0.60, blue: 0.95, alpha: 0.6)

        let titleLabel = UILabel()
        titleLabel.text = item.cardTitle
        titleLabel.font = .systemFont(ofSize: 20, weight: .bold)
        titleLabel.textColor = UIColor(red: 0.13, green: 0.10, blue: 0.20, alpha: 1)
        titleLabel.numberOfLines = 1

        let bodyLabel = UILabel()
        bodyLabel.text = item.cardBody
        bodyLabel.font = .systemFont(ofSize: 15, weight: .regular)
        bodyLabel.textColor = UIColor(red: 0.30, green: 0.27, blue: 0.38, alpha: 1)
        bodyLabel.numberOfLines = 0
        bodyLabel.lineBreakMode = .byWordWrapping

        card.addSubview(iconContainer)
        iconContainer.addSubview(iconImageView)
        card.addSubview(sparkleLarge)
        card.addSubview(sparkleSmall)
        card.addSubview(titleLabel)
        card.addSubview(bodyLabel)

        card.translatesAutoresizingMaskIntoConstraints = false
        iconContainer.translatesAutoresizingMaskIntoConstraints = false
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        sparkleLarge.translatesAutoresizingMaskIntoConstraints = false
        sparkleSmall.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        bodyLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            iconContainer.topAnchor.constraint(equalTo: card.topAnchor, constant: 20),
            iconContainer.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 20),
            iconContainer.widthAnchor.constraint(equalToConstant: 60),
            iconContainer.heightAnchor.constraint(equalToConstant: 60),

            iconImageView.centerXAnchor.constraint(equalTo: iconContainer.centerXAnchor),
            iconImageView.centerYAnchor.constraint(equalTo: iconContainer.centerYAnchor),
            iconImageView.widthAnchor.constraint(equalToConstant: 30),
            iconImageView.heightAnchor.constraint(equalToConstant: 30),

            sparkleLarge.topAnchor.constraint(equalTo: card.topAnchor, constant: 14),
            sparkleLarge.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -22),

            sparkleSmall.topAnchor.constraint(equalTo: sparkleLarge.bottomAnchor, constant: 4),
            sparkleSmall.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -44),

            titleLabel.topAnchor.constraint(equalTo: iconContainer.bottomAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -20),

            bodyLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 10),
            bodyLabel.leadingAnchor.constraint(equalTo: card.leadingAnchor, constant: 20),
            bodyLabel.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -20),
            bodyLabel.bottomAnchor.constraint(equalTo: card.bottomAnchor, constant: -24),
        ])

        return card
    }

    // MARK: State Update

    private func selectIndex(_ index: Int, animated: Bool) {
        guard index >= 0, index < items.count else { return }
        selectedIndex = index
        updateTabSelection(at: index, animated: animated)
        scrollContent(to: index, animated: animated)
    }

    private func updateTabSelection(at index: Int, animated: Bool) {
        let duration = animated ? 0.22 : 0.0
        UIView.animate(withDuration: duration) {
            for (i, button) in self.tabButtons.enumerated() {
                let isSelected = i == index
                button.backgroundColor = isSelected ? .white : .clear

                if isSelected {
                    button.layer.shadowColor = UIColor.black.cgColor
                    button.layer.shadowOpacity = 0.08
                    button.layer.shadowOffset = CGSize(width: 0, height: 2)
                    button.layer.shadowRadius = 6
                } else {
                    button.layer.shadowOpacity = 0
                }

                if let label = button.subviews.compactMap({ $0 as? UILabel }).first {
                    label.font = isSelected
                        ? .systemFont(ofSize: 14, weight: .bold)
                        : .systemFont(ofSize: 14, weight: .semibold)
                    label.textColor = isSelected
                        ? UIColor(red: 0.13, green: 0.10, blue: 0.20, alpha: 1)
                        : UIColor(red: 0.55, green: 0.52, blue: 0.62, alpha: 1)
                }

                if let indicator = button.subviews.first(where: { $0.tag == 999 }) {
                    indicator.backgroundColor = isSelected
                        ? UIColor(red: 0.47, green: 0.29, blue: 0.90, alpha: 1)
                        : .clear
                }
            }
        }

        centerTab(at: index, animated: animated)
    }

    private func centerTab(at index: Int, animated: Bool) {
        guard index >= 0, index < tabButtons.count else { return }
        view.layoutIfNeeded()

        let button = tabButtons[index]
        let buttonFrame = tabStackView.convert(button.bounds, from: button)
        let scrollWidth = tabScrollView.bounds.width
        guard scrollWidth > 0 else { return }

        var offsetX = buttonFrame.midX - scrollWidth / 2
        let maxOffsetX = max(0, tabScrollView.contentSize.width - scrollWidth)
        offsetX = max(0, min(offsetX, maxOffsetX))

        tabScrollView.setContentOffset(CGPoint(x: offsetX, y: 0), animated: animated)
    }

    private func scrollContent(to index: Int, animated: Bool) {
        guard contentScrollView.bounds.width > 0 else { return }
        let offsetX = CGFloat(index) * contentScrollView.bounds.width
        guard contentScrollView.contentOffset.x != offsetX else { return }

        isSyncingScroll = true
        contentScrollView.setContentOffset(CGPoint(x: offsetX, y: 0), animated: animated)
        if !animated {
            isSyncingScroll = false
        }
    }

    private func currentContentPage() -> Int {
        guard contentScrollView.bounds.width > 0 else { return selectedIndex }
        let page = Int(round(contentScrollView.contentOffset.x / contentScrollView.bounds.width))
        return max(0, min(page, items.count - 1))
    }

    // MARK: Actions

    @objc private func tabButtonTapped(_ sender: UIButton) {
        guard sender.tag != selectedIndex else { return }
        selectIndex(sender.tag, animated: true)
    }
}

// MARK: - UIScrollViewDelegate

extension HomeViewController: UIScrollViewDelegate {

    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        guard scrollView === contentScrollView else { return }
        syncSelectionFromContentScroll()
    }

    func scrollViewDidEndScrollingAnimation(_ scrollView: UIScrollView) {
        guard scrollView === contentScrollView else { return }
        isSyncingScroll = false
        syncSelectionFromContentScroll()
    }

    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        guard scrollView === contentScrollView, !isSyncingScroll else { return }

        let page = currentContentPage()
        guard page != selectedIndex else { return }
        selectedIndex = page
        updateTabSelection(at: page, animated: true)
    }

    private func syncSelectionFromContentScroll() {
        let page = currentContentPage()
        guard page != selectedIndex else { return }
        selectedIndex = page
        updateTabSelection(at: page, animated: true)
    }
}