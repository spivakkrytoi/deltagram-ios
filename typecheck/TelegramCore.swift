// Stand-ins for the parts of TelegramCore the DeltaGram screens use; signatures copied from the real module.
import Foundation
import SwiftSignalKit
public protocol MediaResource {}
public protocol Media {}
public struct PeerIdNamespace: Equatable { }
public struct PeerId: Hashable { public struct Id: Hashable { public func _internalGetInt64Value() -> Int64 { return 0 } }; public var id: Id }
public struct PeerGroupId {}
public struct MessageId {}
public struct MediaId { public var id: Int64 }
public struct MessageTags: OptionSet { public var rawValue: UInt32; public init(rawValue: UInt32) { self.rawValue = rawValue }; public static let music = MessageTags(rawValue: 4) }
public final class Message { public let media: [Media] = [] }
public struct MessageReference { public init(_ message: Message) {} }
public enum TelegramMediaFileAttribute { case FileName(fileName: String); case Audio(isVoice: Bool, duration: Int, title: String?, performer: String?, waveform: Data?) }
public final class TelegramMediaFile: Media { public let fileId: MediaId; public let resource: MediaResource; public let attributes: [TelegramMediaFileAttribute] = []; public var fileName: String? { nil }; public var isMusic: Bool { true }; init(r: MediaResource, i: MediaId) { resource = r; fileId = i } }
public enum MediaResourceReference {}
public enum FileMediaReference { case message(message: MessageReference, media: TelegramMediaFile); public var media: TelegramMediaFile { fatalError() }; public func resourceReference(_ resource: MediaResource) -> MediaResourceReference { fatalError() } }
public enum MediaResourceUserLocation { case peer(PeerId); case other }
public enum MediaResourceUserContentType { case other; case audio }
public enum FetchResourceSourceType {}
public enum FetchResourceError: Error {}
public final class EngineMediaResource { public init(_ resource: MediaResource) {}
    public final class ResourceData { public let isComplete = true; @discardableResult public func export(to destinationPath: String) -> Bool { true } } }
public enum TelegramSearchPeersScope { case everywhere }
public enum SearchMessagesLocation { case general(scope: TelegramSearchPeersScope, groupId: PeerGroupId?, tags: MessageTags?, minDate: Int32?, maxDate: Int32?, folderId: Int32?, communityId: PeerId?) }
public struct SearchMessagesResult { public let messages: [Message] }
public struct SearchMessagesState {}
public final class Account { public let peerId: PeerId; init(p: PeerId) { peerId = p } }
public final class TelegramEngine {
    public final class Messages { public func searchMessages(location: SearchMessagesLocation, query: String, state: SearchMessagesState?, centerId: MessageId? = nil, limit: Int32 = 100) -> Signal<(SearchMessagesResult, SearchMessagesState), NoError> { fatalError() } }
    public final class Resources {
        public func fetch(reference: MediaResourceReference, userLocation: MediaResourceUserLocation, userContentType: MediaResourceUserContentType, range: (Range<Int64>, Int)? = nil) -> Signal<FetchResourceSourceType, FetchResourceError> { fatalError() }
        public func fetch(reference: MediaResourceReference, userLocation: MediaResourceUserLocation, userContentType: MediaResourceUserContentType, ranges: [(Range<Int64>, Int)]?) -> Signal<FetchResourceSourceType, FetchResourceError> { fatalError() }
        public func data(resource: EngineMediaResource, pathExtension: String? = nil, waitUntilFetchStatus: Bool = false, incremental: Bool = false, attemptSynchronously: Bool = false) -> Signal<EngineMediaResource.ResourceData, NoError> { fatalError() } }
    public final class Wallet { public func getNfts(offset: String, limit: Int32 = 20) -> Signal<WalletNfts, WalletGetNftsError> { fatalError() } }
    public final class Payments { public func displayStarGift(peerId: PeerId?, slug: String) -> Signal<Never, DisplayStarGiftError> { fatalError() } }
    public var wallet: Wallet { fatalError() }
    public var payments: Payments { fatalError() }
    public var messages: Messages { fatalError() }
    public var resources: Resources { fatalError() }
}
public func deltaGramAuthorizationHeader(account: Account, method: String, path: String, body: Data?) -> String? { return nil }
public enum DeltaGramKeepDeleted { public static let defaultsKey = "k"; public static var isEnabled: Bool { true } }
public enum StarGift { public struct UniqueGift { public enum Owner: Equatable { case peerId(PeerId); case name(String); case address(String) }
    public let title: String; public let number: Int32; public let slug: String; public let owner: Owner; public let hostPeerId: PeerId? } }
public struct WalletNftItem { public let address: String; public let gift: StarGift.UniqueGift? }
public struct WalletNfts { public let items: [WalletNftItem]; public let nextOffset: String? }
public enum WalletGetNftsError: Error { case generic }
public enum DisplayStarGiftError: Error { case generic }
public let deltaGramWalletGiftsOffset = "wallet"
public func deltaGramMoveGift(account: Account, slug: String, toWallet: Bool, completion: @escaping (String?) -> Void) {}
public struct WallpaperSettings { public init() {} }
public enum TelegramWallpaper: Equatable { case color(UInt32) }
public struct ValueBoxKey: Hashable { public init() {} }
public struct PreferencesEntry { public func get<T: Decodable>(_ type: T.Type) -> T? { nil } }
public struct AccountSharedDataView<Types> { public let entries: [ValueBoxKey: PreferencesEntry] }
public struct TelegramAccountManagerTypes {}
public final class AccountManager<Types> { public func sharedData(keys: Set<ValueBoxKey>) -> Signal<AccountSharedDataView<Types>, NoError> { fatalError() } }
public func deltaGramSendGift(account: Account, slug: String, toAddress: String, userId: Int64, completion: @escaping (String?) -> Void) {}
