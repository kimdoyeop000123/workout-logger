import Foundation
import FirebaseFirestore
import FirebaseAuth

class WorkoutViewModel: ObservableObject {
    @Published var records: [WorkoutRecord] = []
    @Published var weeklyGoal: Int = 4  // 기본 주간 목표: 4회
    @Published var isLoading: Bool = false

    private let db = Firestore.firestore()

    // MARK: - Firestore CRUD

    // 운동 기록 불러오기
    func fetchRecords() {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        isLoading = true

        db.collection("users").document(uid).collection("workouts")
            .order(by: "date", descending: true)
            .addSnapshotListener { [weak self] snapshot, error in
                self?.isLoading = false
                guard let documents = snapshot?.documents else { return }
                self?.records = documents.compactMap { doc -> WorkoutRecord? in
                    try? doc.data(as: WorkoutRecord.self)
                }
            }
    }

    // 운동 기록 저장
    func addRecord(_ record: WorkoutRecord) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        try? db.collection("users").document(uid).collection("workouts")
            .document(record.id)
            .setData(from: record)
    }

    // 운동 기록 삭제
    func deleteRecord(_ record: WorkoutRecord) {
        guard let uid = Auth.auth().currentUser?.uid else { return }
        db.collection("users").document(uid).collection("workouts")
            .document(record.id)
            .delete()
    }

    // MARK: - 주간 통계

    // 이번 주 날짜별 통계
    func dailyStatsThisWeek() -> [DailyWorkoutStat] {
        guard let startOfWeek = Date().startOfWeek else { return [] }
        return dailyStats(from: startOfWeek)
    }

    // 저번 주 날짜별 통계
    func dailyStatsLastWeek() -> [DailyWorkoutStat] {
        guard let startOfLastWeek = Date().startOfLastWeek else { return [] }
        return dailyStats(from: startOfLastWeek)
    }

    private func dailyStats(from startDate: Date) -> [DailyWorkoutStat] {
        var stats: [DailyWorkoutStat] = []
        for i in 0..<7 {
            guard let day = Calendar.current.date(byAdding: .day, value: i, to: startDate) else { continue }
            let dayRecords = records.filter { $0.date.isSameDay(as: day) }
            let totalSets = dayRecords.reduce(0) { $0 + $1.sets }
            let totalVolume = dayRecords.reduce(0) { $0 + $1.totalVolume }
            stats.append(DailyWorkoutStat(date: day, sets: totalSets, volume: totalVolume))
        }
        return stats
    }

    // 이번 주 주간 통계 요약
    var thisWeekStat: WeeklyStat {
        let stats = dailyStatsThisWeek()
        return WeeklyStat(
            sets: stats.reduce(0) { $0 + $1.sets },
            volume: stats.reduce(0) { $0 + $1.volume }
        )
    }

    // 저번 주 주간 통계 요약
    var lastWeekStat: WeeklyStat {
        let stats = dailyStatsLastWeek()
        return WeeklyStat(
            sets: stats.reduce(0) { $0 + $1.sets },
            volume: stats.reduce(0) { $0 + $1.volume }
        )
    }

    // MARK: - 목표 달성률

    // 이번 주 운동한 날 수
    var thisWeekWorkoutDays: Int {
        let stats = dailyStatsThisWeek()
        return stats.filter { $0.sets > 0 }.count
    }

    // 목표 달성률 (0.0 ~ 1.0)
    var goalAchievementRate: Double {
        guard weeklyGoal > 0 else { return 0 }
        return min(Double(thisWeekWorkoutDays) / Double(weeklyGoal), 1.0)
    }
}
