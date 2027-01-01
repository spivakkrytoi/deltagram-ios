import Postbox
public struct Namespaces { public struct Peer { public static let CloudUser = PeerId.Namespace() } }
public enum TelegramChannelInfo { case broadcast(Int), group(Int) }
public final class TelegramChannel: Peer { public let id = PeerId(); public let info: TelegramChannelInfo = .group(0) }
public final class TelegramGroup: Peer { public let id = PeerId() }
