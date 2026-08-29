import Testing
@testable import romm

struct RetroAchievementsProgressionTests {
    @Test func findsAnEarnedAchievementByIdentifier() {
        let achievement = EarnedRetroAchievement(
            id: "42",
            earnedAt: "2026-08-29T10:00:00Z",
            earnedHardcoreAt: nil
        )
        let progression = RetroAchievementsProgression(
            gameId: 7,
            awardedCount: 1,
            maximumCount: 10,
            earnedAchievements: [achievement]
        )

        #expect(progression.earnedAchievement(id: "42") == achievement)
        #expect(progression.earnedAchievement(id: "99") == nil)
        #expect(achievement.earnedDate != nil)
    }

    @Test func findsProgressionForARomGameIdentifier() {
        let progression = RetroAchievementsProgression(
            gameId: 7,
            awardedCount: 2,
            maximumCount: 10,
            earnedAchievements: []
        )
        let user = User(id: 1, username: "player", role: .viewer, retroAchievementsProgression: [progression])

        #expect(user.retroAchievementsProgression(for: 7) == progression)
        #expect(user.retroAchievementsProgression(for: 8) == nil)
        #expect(user.retroAchievementsProgression(for: nil) == nil)
    }
}
