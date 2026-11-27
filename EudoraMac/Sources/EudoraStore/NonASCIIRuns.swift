import Foundation

/// A header value cut into ASCII and non-ASCII stretches, so the display can
/// mark the second kind.
///
/// **Why:** a homograph sender. The USPTO scam of 2026nov24 came from
/// `teas@uspto.gọv` — the "ọ" is U+1ECD, a Vietnamese o with a dot under it,
/// invisible at caption size. Nothing in the address looked wrong; only the
/// bytes did. Showing every non-ASCII character in red makes that kind of trick
/// visible at a glance, and is easy to ignore when the character is innocent
/// (an accented name, a curly quote).
///
/// Deliberately blunt: no judgment about which scripts are "suspicious". That
/// is `LinkSafety`'s job for URLs, where a wrong call costs a click; here the
/// point is only to show what is there.
///
/// Cut by `Character`, not by scalar, so a letter built from a plain `o` and a
/// combining dot (U+006F U+0323) is marked whole — it looks like the precomposed
/// one and is the same trick.
public enum NonASCIIRuns {

    public struct Run: Equatable, Sendable {
        public let text: String
        public let isNonASCII: Bool
        public init(_ text: String, nonASCII: Bool) {
            self.text = text
            self.isNonASCII = nonASCII
        }
    }

    /// `s` as alternating runs, in order; concatenated they give `s` back.
    /// Empty for an empty string.
    public static func split(_ s: String) -> [Run] {
        var runs: [Run] = []
        var current = ""
        var currentIsNonASCII = false
        for ch in s {
            let non = !ch.unicodeScalars.allSatisfy(\.isASCII)
            if !current.isEmpty && non != currentIsNonASCII {
                runs.append(Run(current, nonASCII: currentIsNonASCII))
                current = ""
            }
            currentIsNonASCII = non
            current.append(ch)
        }
        if !current.isEmpty { runs.append(Run(current, nonASCII: currentIsNonASCII)) }
        return runs
    }

    /// Whether `s` has anything to mark.
    public static func containsNonASCII(_ s: String) -> Bool {
        !s.unicodeScalars.allSatisfy(\.isASCII)
    }
}
