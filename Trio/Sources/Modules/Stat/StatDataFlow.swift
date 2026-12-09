enum Stat {
    enum Config {}
}

protocol StatProvider: Provider {
    /// The basal profile in force now; empty when none is stored.
    func basalProfile() async -> [BasalProfileEntry]
    /// Name of the paired pump; empty when there is none.
    var pumpName: String { get }
    /// ISF, carb ratios, glucose targets and pump limits as stored now.
    func therapySettings() async -> TrioTherapySettingsFiles
}
