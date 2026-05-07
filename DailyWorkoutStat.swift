import Foundation

// 날짜별 운동 데이터 모델
struct DailyWorkoutStat: Identifiable {
    var id = UUID()
    let date: Date
    let sets: Int
    let volume: Int  // 총 볼륨 (중량 x 반복 수 x 세트 수)
}

// 운동 기록 모델
struct WorkoutRecord: Identifiable, Codable {
    var id: String = UUID().uuidString
    var date: Date
    var exerciseName: String  // 운동 종류 (예: 푸쉬업, 스쿼트)
    var sets: Int             // 세트 수
    var reps: Int             // 반복 횟수
    var weight: Double        // 중량 (kg)

    // 총 볼륨 계산
    var totalVolume: Int {
        return Int(Double(sets * reps) * weight)
    }
}

// 주간 통계 모델
struct WeeklyStat {
    let sets: Int
    let volume: Int

    // 이번 주 vs 저번 주 증감 텍스트
    func diffText(selectedMetric: String, prev: WeeklyStat) -> String {
        let diff = selectedMetric == "세트" ? (self.sets - prev.sets) : (self.volume - prev.volume)
        return "\(diff >= 0 ? "+" : "")\(diff)"
    }
}
