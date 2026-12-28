import UIKit
import Display
import WalletGiftStickerMediaComponent
enum DeltaGramCardStyle { static let names: [String] = []; static func previewColor(_ colorId: Int) -> UIColor { .red } }
final class DeltaGramDisplayLinkTarget: NSObject { init(_ action: @escaping () -> Void) { super.init() }; @objc func fire() {} }
final class DeltaGramButton: UIButton { init(title: String, color: UIColor, textColor: UIColor = .white) { super.init(frame: CGRect()) }; required init?(coder: NSCoder) { nil }; func setTitle(_ title: String, color: UIColor, textColor: UIColor) {}; var isLoading = false }
enum DeltaGramSendController { static let gramColor = UIColor.red }
final class DeltaGramCardGiftCell: UICollectionViewCell { func set(media: WalletGiftStickerMedia, isOnCard: Bool) {} }
