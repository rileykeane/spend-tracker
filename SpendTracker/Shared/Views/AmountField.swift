//
//  AmountField.swift
//  SpendTracker
//
//  A whole-dollar amount input. SwiftUI's TextField can't control caret
//  placement or give a comfortable tap target for a 1–2 digit number, so
//  this wraps a native UITextField to get the behavior the design needs:
//    • caret jumps to the end of the number when the field gains focus
//    • an empty field resolves to 0 when editing ends
//    • a minimum width + padding so it's easy to tap
//    • digits only, numeric keypad, with its own "Done" accessory
//

import SwiftUI
import UIKit

struct AmountField: UIViewRepresentable {
    @Binding var value: Int
    var size: CGFloat
    var weight: UIFont.Weight = .bold
    var monospacedDigits: Bool = false
    var minWidth: CGFloat = 40

    private var uiFont: UIFont {
        monospacedDigits
            ? .monospacedDigitSystemFont(ofSize: size, weight: weight)
            : .systemFont(ofSize: size, weight: weight)
    }

    func makeUIView(context: Context) -> PaddedTextField {
        let field = PaddedTextField()
        field.minWidth = minWidth
        field.delegate = context.coordinator
        field.keyboardType = .numberPad
        field.textColor = UIColor(AppTheme.label)
        field.tintColor = UIColor(AppTheme.green)
        field.placeholder = "0"
        field.text = String(value)
        field.font = uiFont
        field.setContentHuggingPriority(.required, for: .horizontal)
        field.setContentCompressionResistancePriority(.required, for: .horizontal)
        field.addTarget(context.coordinator,
                        action: #selector(Coordinator.editingChanged(_:)),
                        for: .editingChanged)
        field.inputAccessoryView = context.coordinator.makeAccessory()
        return field
    }

    func updateUIView(_ field: PaddedTextField, context: Context) {
        context.coordinator.parent = self
        field.font = uiFont
        field.minWidth = minWidth
        // Reflect external changes only while not editing, to avoid caret jumps.
        if !field.isFirstResponder {
            let external = String(value)
            if field.text != external { field.text = external }
        }
    }

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    final class Coordinator: NSObject, UITextFieldDelegate {
        var parent: AmountField
        init(_ parent: AmountField) { self.parent = parent }

        func makeAccessory() -> UIToolbar {
            let bar = UIToolbar()
            bar.sizeToFit()
            let done = UIBarButtonItem(title: "Done", style: .plain,
                                       target: self, action: #selector(doneTapped))
            done.tintColor = UIColor(AppTheme.green)
            bar.items = [UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil), done]
            return bar
        }

        @objc func doneTapped() {
            UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder),
                                            to: nil, from: nil, for: nil)
        }

        @objc func editingChanged(_ field: UITextField) {
            let value = Int(field.text ?? "") ?? 0
            parent.value = value
            // Strip leading zeros live ("05" -> "5"); keep an empty field empty.
            if let text = field.text, !text.isEmpty, text != String(value) {
                field.text = String(value)
            }
        }

        // Caret to the end when focus begins.
        func textFieldDidBeginEditing(_ field: UITextField) {
            DispatchQueue.main.async {
                let end = field.endOfDocument
                field.selectedTextRange = field.textRange(from: end, to: end)
            }
        }

        // Digits only.
        func textField(_ field: UITextField,
                       shouldChangeCharactersIn range: NSRange,
                       replacementString string: String) -> Bool {
            string.isEmpty || string.allSatisfy(\.isNumber)
        }

        // Empty resolves to 0 on blur.
        func textFieldDidEndEditing(_ field: UITextField) {
            let value = Int(field.text ?? "") ?? 0
            parent.value = value
            field.text = String(value)
        }
    }
}

/// UITextField with a minimum width and light padding, for a comfortable
/// tap target on short numeric values.
final class PaddedTextField: UITextField {
    var minWidth: CGFloat = 34
    private let insets = UIEdgeInsets(top: 4, left: 1, bottom: 4, right: 1)

    override var intrinsicContentSize: CGSize {
        var size = super.intrinsicContentSize
        size.width = max(size.width + insets.left + insets.right, minWidth)
        size.height += insets.top + insets.bottom
        return size
    }

    override func textRect(forBounds bounds: CGRect) -> CGRect {
        super.textRect(forBounds: bounds.inset(by: insets))
    }
    override func editingRect(forBounds bounds: CGRect) -> CGRect {
        super.editingRect(forBounds: bounds.inset(by: insets))
    }
    override func placeholderRect(forBounds bounds: CGRect) -> CGRect {
        super.placeholderRect(forBounds: bounds.inset(by: insets))
    }
}
