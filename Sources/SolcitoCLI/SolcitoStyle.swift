import CLIKit
import HIDPP

/// solcito's domain-specific tones, layered over CLIKit's generic palette.
/// `receiver` reads as a link-colored name; `device` as a value.
extension Tone {
    static func receiver(_ s: String) -> String { link(s) }
    static func device(_ s: String) -> String { value(s) }
}

/// Plain monochrome marker for a paired device. The kind is already
/// surfaced by the device label, so we don't differentiate per kind.
func icon(for kind: PairedDeviceKind?) -> String {
    return Icons.device
}

enum Icons {
    static let receiver = Style.wrap("●", Style.cyan)
    static let device = Style.wrap("✓", Style.green)
}
