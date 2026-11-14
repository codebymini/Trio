extension Stat {
    final class Provider: BaseProvider, StatProvider {
        func basalProfile() async -> [BasalProfileEntry] {
            await storage.retrieveAsync(OpenAPS.Settings.basalProfile, as: [BasalProfileEntry].self) ?? []
        }

        var pumpName: String {
            deviceManager.pumpName.value
        }
    }
}
