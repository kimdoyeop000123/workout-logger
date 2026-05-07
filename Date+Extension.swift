import Foundation

extension Date {
    // 해당 날짜가 속한 주의 시작일 (월요일 기준)
    var startOfWeek: Date? {
        Calendar.current.date(
            from: Calendar.current.dateComponents(
                [.yearForWeekOfYear, .weekOfYear],
                from: self
            )
        )
    }

    // 해당 날짜가 속한 주의 마지막일
    var endOfWeek: Date? {
        guard let start = startOfWeek else { return nil }
        return Calendar.current.date(byAdding: .day, value: 6, to: start)
    }

    // 저번 주 시작일
    var startOfLastWeek: Date? {
        guard let start = startOfWeek else { return nil }
        return Calendar.current.date(byAdding: .weekOfYear, value: -1, to: start)
    }

    // 날짜 포맷 문자열 반환 (예: "05/07")
    func formatted(_ format: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.string(from: self)
    }

    // 오늘 날짜인지 확인
    var isToday: Bool {
        Calendar.current.isDateInToday(self)
    }

    // 같은 날인지 확인
    func isSameDay(as other: Date) -> Bool {
        Calendar.current.isDate(self, inSameDayAs: other)
    }
}
