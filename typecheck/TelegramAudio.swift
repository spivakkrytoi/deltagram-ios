import Foundation
import SwiftSignalKit
public enum ManagedAudioSessionType { case play(mixWithOthers: Bool) }
public enum AudioSessionActivationState { case active(isHeadsetConnected: Bool) }
public final class ManagedAudioSession { public func push(audioSessionType: ManagedAudioSessionType, once: Bool = false, recordsDuringCalls: Bool = false, activate: @escaping (AudioSessionActivationState) -> Void, deactivate: @escaping (Bool) -> Signal<Void, NoError>) -> Disposable { fatalError() } }
