//
//  Fonts+Custom.swift
//  ServiceNowFonts
//
//  Created by Dustin Nielson on 2/9/26.
//

import SwiftUI

public enum ServiceNowFonts: String, CaseIterable {
    case regular = "ServiceNowSans-Regular"
    case regularItalic = "ServiceNowSans-RegularItalic"
    case book = "ServiceNowSans-Book"
    case bookItalic = "ServiceNowSans-BookItalic"
    case medium = "ServiceNowSans-Medium"
    case mediumItalic = "ServiceNowSans-MediumItalic"
    case bold = "ServiceNowSans-Bold"
    case boldItalic = "ServiceNowSans-BoldItalic"
    case light = "ServiceNowSans-Light"
    case lightItalic = "ServiceNowSans-LightItalic"
    case thin = "ServiceNowSans-Thin"
    case thinItalic = "ServiceNowSans-ThinItalic"
    case displayMedium = "ServiceNowSans-DisplayMedium"
    case displayBold = "ServiceNowSans-DisplayBold"
    case monoRegular = "ServiceNowSansMono-Regular"
}

// Private size helper — avoids extending Font.TextStyle which may conflict
// with other font packages (e.g. SalesforceFonts) in the same app target.
private func textStyleSize(_ style: Font.TextStyle) -> CGFloat {
    switch style {
    case .largeTitle: return 60
    case .title: return 48
    case .title2: return 34
    case .title3: return 24
    case .headline, .body: return 18
    case .subheadline, .callout: return 16
    case .footnote: return 14
    case .caption, .caption2: return 12
    @unknown default:
        return 8
    }
}

public extension Font {
    private static func customServiceNowFont(_ font: ServiceNowFonts, relativeTo style: Font.TextStyle) -> Font {
        custom(font.rawValue, size: textStyleSize(style), relativeTo: style)
    }

    static let serviceNowSans = customServiceNowFont(.regular, relativeTo: .body)
    static let serviceNowSansLargeTitle = customServiceNowFont(.bold, relativeTo: .largeTitle)
    static let serviceNowSansTitle1 = customServiceNowFont(.bold, relativeTo: .title)
    static let serviceNowSansTitle2 = customServiceNowFont(.medium, relativeTo: .title2)
    static let serviceNowSansTitle3 = customServiceNowFont(.medium, relativeTo: .title3)
    static let serviceNowSansHeadline = customServiceNowFont(.medium, relativeTo: .headline)
    static let serviceNowSansSubHeadline = customServiceNowFont(.regular, relativeTo: .subheadline)
    static let serviceNowSansSubHeadlineItalic = customServiceNowFont(.regularItalic, relativeTo: .subheadline)
    static let serviceNowSansSubHeadlineMedium = customServiceNowFont(.medium, relativeTo: .subheadline)
    static let serviceNowSansFootnote = customServiceNowFont(.regular, relativeTo: .footnote)
    static let serviceNowSansFootnoteMedium = customServiceNowFont(.medium, relativeTo: .footnote)
    static let serviceNowSansCaption = customServiceNowFont(.regular, relativeTo: .caption2)
    static let serviceNowSansMono = customServiceNowFont(.monoRegular, relativeTo: .body)
}
