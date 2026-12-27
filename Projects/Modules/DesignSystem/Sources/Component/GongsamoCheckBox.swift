import UIKit

public final class GongsamoCheckBox: UIButton {

    public init(title: String) {
        super.init(frame: .zero)
        configure(title: title)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func configure(title: String) {
        var configuration = UIButton.Configuration.plain()
        configuration.contentInsets = .zero
        configuration.imagePadding = 7
        configuration.imagePlacement = .leading
        configuration.background.backgroundColor = .clear
        configuration.attributedTitle = AttributedString(title, attributes: AttributeContainer([
            .font: UIFont.gongsamoFont(.medium, size: 15),
            .foregroundColor: UIColor.Brand.primary
        ]))
        self.configuration = configuration
        contentHorizontalAlignment = .leading

        configurationUpdateHandler = { button in
            var updated = button.configuration
            updated?.image = button.isSelected ? UIImage.Icon.checkBoxChecked : UIImage.Icon.checkBoxUnchecked
            updated?.background.backgroundColor = .clear
            button.configuration = updated
        }

        addTarget(self, action: #selector(toggle), for: .touchUpInside)
    }

    @objc private func toggle() {
        isSelected.toggle()
        sendActions(for: .valueChanged)
    }
}
