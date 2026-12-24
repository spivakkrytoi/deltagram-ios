import Foundation
import TelegramCore
import TelegramAudio
public protocol MediaManager: AnyObject { var audioSession: ManagedAudioSession { get } }
public protocol SharedAccountContext: AnyObject { var mediaManager: MediaManager { get }; var accountManager: AccountManager<TelegramAccountManagerTypes> { get } }
public protocol AccountContext: AnyObject { var sharedContext: SharedAccountContext { get }; var account: Account { get }; var engine: TelegramEngine { get } }
