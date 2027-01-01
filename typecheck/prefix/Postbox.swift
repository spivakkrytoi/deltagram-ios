// Stand-ins for the few Postbox types DeltaGramNamePrefix.swift uses.
public struct PeerId: Hashable {
    public struct Namespace: Hashable { public init() {} }
    public struct Id: Hashable {
        public init() {}
        public func _internalGetInt64Value() -> Int64 { return 0 }
    }
    public let namespace: Namespace
    public let id: Id
    public init() { self.namespace = Namespace(); self.id = Id() }
}
public protocol Peer: AnyObject { var id: PeerId { get } }
public struct MessageId { public let peerId: PeerId }
public struct SimpleDictionary<K: Hashable, V> { public subscript(key: K) -> V? { return nil } }
public final class Message {
    public let id: MessageId
    public let author: Peer?
    public let peers: SimpleDictionary<PeerId, Peer>
    init(id: MessageId) { self.id = id; self.author = nil; self.peers = SimpleDictionary() }
}
