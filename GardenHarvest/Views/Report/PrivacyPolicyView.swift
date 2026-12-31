import SwiftUI

/// The privacy policy, shown in-app so it is readable offline (App Review
/// guideline 5.1.1). Keep the wording in step with PRIVACY.md.
struct PrivacyPolicyView: View {
    @Environment(\.dismiss) private var dismiss

    private static let sections: [(title: String, body: String)] = [
        ("Your harvests stay with you",
         "Your crops, weights, dates, notes and icons are stored on your device. The app has no account, no server, no ads and no analytics, and the developer never receives your data."),
        ("Photos",
         "If you choose a photo as a crop icon, the app sees only the photo you pick and keeps a copy on your device. Saving a harvest card adds that image to your photo library."),
        ("Imported notes",
         "The app reads your clipboard or a text file only when you ask it to import a note."),
        ("Season stories",
         "On supported devices, the story of the season is written by Apple's on-device model. Your harvests and notes are not sent to the developer to create it."),
        ("Backups and sharing",
         "Your device backup, such as iCloud Backup, may include the app's data under your own Apple account. A harvest card you share goes only where you send it."),
        ("Deleting your data",
         "You can delete entries and crops in the app. Deleting the app removes everything it stored on your device.")
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    ForEach(Self.sections, id: \.title) { section in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(section.title)
                                .font(Theme.Font.heading(18, weight: .bold))
                                .foregroundStyle(Theme.ink)
                                .accessibilityAddTraits(.isHeader)
                            Text(section.body)
                                .font(Theme.Font.body(15))
                                .foregroundStyle(Theme.ink)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
            }
            .background(Theme.panelBackground.ignoresSafeArea())
            .navigationTitle("Privacy policy")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}
