extension Stat {
    final class Provider: BaseProvider, StatProvider {
        func basalProfile() async -> [BasalProfileEntry] {
            await storage.retrieveAsync(OpenAPS.Settings.basalProfile, as: [BasalProfileEntry].self) ?? []
        }

        var pumpName: String {
            deviceManager.pumpName.value
        }

        func therapySettings() async -> TrioTherapySettingsFiles {
            TrioTherapySettingsFiles(
                sensitivities: await storage.retrieveAsync(OpenAPS.Settings.insulinSensitivities, as: InsulinSensitivities.self),
                carbRatios: await storage.retrieveAsync(OpenAPS.Settings.carbRatios, as: CarbRatios.self),
                targets: await storage.retrieveAsync(OpenAPS.Settings.bgTargets, as: BGTargets.self),
                pump: await storage.retrieveAsync(OpenAPS.Settings.settings, as: PumpSettings.self)
            )
        }
    }
}
