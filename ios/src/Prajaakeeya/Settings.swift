import WebKit

struct Cookie {
    var name: String
    var value: String
}

let gcmMessageIDKey = "720647216537" // update this with actual ID if using Firebase 

// URL for first launch
let rootUrl = URL(string: "https://www.prajaakeeya.org")!

// allowed origin is for what we are sticking to pwa domain
// This should also appear in Info.plist
let allowedOrigins: [String] = ["prajaakeeya.org", "api.prajaakeeya.org", "apisite.prajaakeeya.org", "appleid.apple.com", "accounts.google.com","accounts.google.in", "accounts.youtube.com","prajaakeeya-46169.firebasestorage.app","prajaakeeya-46169.firebasestorage.com", "prajaakeeya-46169.firebaseapp.com", "prajaakeeya-46169.web.app", "identitytoolkit.googleapis.com", "securetoken.googleapis.com"]

// auth origins will open in modal and show toolbar for back into the main origin.
// These should also appear in Info.plist
let authOrigins: [String] = ["appleid.apple.com", "accounts.google.com", "accounts.google.in", "accounts.youtube.com", "oauth2.googleapis.com","prajaakeeya-46169.firebasestorage.app","prajaakeeya-46169.firebasestorage.com", "prajaakeeya-46169.firebaseapp.com", "prajaakeeya-46169.web.app", "identitytoolkit.googleapis.com", "securetoken.googleapis.com"]
// allowedOrigins + authOrigins <= 10

let platformCookie = Cookie(name: "app-platform", value: "iOS App Store")

// UI options
let displayMode = "standalone" // standalone / fullscreen.
let adaptiveUIStyle = true     // iOS 15+ only. Change app theme on the fly to dark/light related to WebView background color.
let overrideStatusBar = false   // iOS 13-14 only. if you don't support dark/light system theme.
let statusBarTheme = "dark"    // dark / light, related to override option.
let pullToRefresh = true    // Enable/disable pull down to refresh page
