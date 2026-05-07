//
//  TextfieldStyle.swift
//  SharedPackage
//
//  Created by Sambath Rattanakoudom on 7/5/26.
//

import SwiftUI

// MARK: - Outlined TextField
public struct OutlinedTextFieldStyle: TextFieldStyle {

    public let icon: Image?

    public init(icon: Image? = nil) {
        self.icon = icon
    }

    public func _body(configuration: TextField<_Label>) -> some View {
        HStack(spacing: 12) {

            if let icon {
                icon
                    .foregroundColor(Color(UIColor.systemGray4))
            }

            configuration
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(
                    Color(.primaryApp).opacity(0.8),
                    lineWidth: 1
                )
        )
    }
}

// MARK: - Rounded TextField
public struct RoundedTextFieldStyle: TextFieldStyle {

    public let icon: Image?

    public init(icon: Image? = nil) {
        self.icon = icon
    }

    public func _body(configuration: TextField<_Label>) -> some View {

        HStack(spacing: 12) {

            if let icon {
                icon
                    .foregroundColor(Color(UIColor.systemGray4))
            }

            configuration
        }
        .padding(.vertical, 14)
        .padding(.horizontal, 20)
        .background(Color(UIColor.systemGray6))
        .clipShape(Capsule(style: .continuous))
    }
}

// MARK: - Underlined TextField
public struct UnderlinedTextFieldStyle: TextFieldStyle {

    public let icon: Image?

    public init(icon: Image? = nil) {
        self.icon = icon
    }

    public func _body(configuration: TextField<_Label>) -> some View {

        HStack(spacing: 12) {

            if let icon {
                icon
                    .foregroundColor(Color(UIColor.systemGray4))
            }

            configuration
        }
        .padding(.vertical, 8)
        .background(
            VStack(spacing: 0) {
                Spacer()

                Color(UIColor.systemGray4)
                    .frame(height: 1.5)
            }
        )
    }
}

// MARK: - Secondary Outlined Style
public struct OutlinedGrayTextFieldStyle: TextFieldStyle {

    public let icon: Image?

    public init(icon: Image? = nil) {
        self.icon = icon
    }

    public func _body(configuration: TextField<_Label>) -> some View {

        HStack(spacing: 12) {

            if let icon {
                icon
                    .foregroundColor(Color(UIColor.systemGray4))
            }

            configuration
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .stroke(
                    Color(UIColor.systemGray4),
                    lineWidth: 2
                )
        )
    }
}
/*
#Preview(traits: .sizeThatFitsLayout) {
    VStack(spacing: 24) {
        TextField("Place Holder", text: .constant(""))
            .textFieldStyle(OutlinedTextFieldStyle())
        
        TextField("Place Holder", text: .constant(""))
            .textFieldStyle(RoundedTextFieldStyle(icon: Image(systemName: "clock")))

        TextField("Place Holder", text: .constant(""))
            .textFieldStyle(UnderlinedTextFieldStyle())

        TextField("Place Holder", text: .constant(""))
            .textFieldStyle(OutlinedTextFieldStyleIcon(icon: Image(systemName: "clock")))

    }
    .padding()
}
*/
