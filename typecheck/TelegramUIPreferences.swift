import Foundation
import SwiftSignalKit
import TelegramCore
public enum ApplicationSpecificSharedDataKeys { public static let presentationThemeSettings = ValueBoxKey() }
public enum PresentationBuiltinThemeReference: Int32 { case dayClassic = 0; case night = 1; case day = 2; case nightAccent = 3 }
public enum PresentationThemeReference: Equatable { case builtin(PresentationBuiltinThemeReference); public var index: Int64 { 0 } }
public enum PresentationThemeBaseColor: Int32 { case blue; case custom; case theme }
public struct PresentationThemeAccentColor: Equatable { public init(index: Int32, baseColor: PresentationThemeBaseColor, accentColor: UInt32? = nil, bubbleColors: [UInt32] = [], wallpaper: TelegramWallpaper? = nil) {} }
public enum AutomaticThemeSwitchTrigger: Equatable { case system; case explicitNone }
public struct AutomaticThemeSwitchSetting: Equatable { public init(force: Bool, trigger: AutomaticThemeSwitchTrigger, theme: PresentationThemeReference) {} }
public struct PresentationChatBubbleSettings: Equatable { public var mainRadius: Int32 = 0; public var auxiliaryRadius: Int32 = 0; public static var `default` = PresentationChatBubbleSettings() }
public struct PresentationThemeSettings: Codable { public init(from decoder: Decoder) throws { fatalError() }; public func encode(to encoder: Encoder) throws {}
    public var theme: PresentationThemeReference; public var themeSpecificAccentColors: [Int64: PresentationThemeAccentColor]; public var themeSpecificChatWallpapers: [Int64: TelegramWallpaper]; public var automaticThemeSwitchSetting: AutomaticThemeSwitchSetting; public var chatBubbleSettings: PresentationChatBubbleSettings
    public static var defaultSettings: PresentationThemeSettings { fatalError() } }
public func coloredThemeIndex(reference: PresentationThemeReference, accentColor: PresentationThemeAccentColor?) -> Int64 { 0 }
public func updatePresentationThemeSettingsInteractively(accountManager: AccountManager<TelegramAccountManagerTypes>, _ f: @escaping (PresentationThemeSettings) -> PresentationThemeSettings) -> Signal<Void, NoError> { fatalError() }
