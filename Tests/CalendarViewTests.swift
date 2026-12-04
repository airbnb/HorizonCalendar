// Created by jfd02 on 12/4/26.
// Copyright © 2026 Airbnb Inc. All rights reserved.

// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
// http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import XCTest
@testable import HorizonCalendar

// MARK: - CalendarViewTests

@MainActor
final class CalendarViewTests: XCTestCase {

  // MARK: Internal

  func testChangingVisibleRangeAndSizeTogetherShowsNewRange() {
    let january = Month(era: 1, year: 2027, month: 01, isInGregorianCalendar: true)
    let december = Month(era: 1, year: 2026, month: 12, isInGregorianCalendar: true)

    let calendarView = CalendarView(initialContent: content(showing: january))
    calendarView.directionalLayoutMargins = .zero
    calendarView.frame = CGRect(x: 0, y: 0, width: 320, height: 480)
    calendarView.layoutIfNeeded()

    calendarView.setContent(content(showing: december))
    calendarView.frame.size.height = 400
    calendarView.layoutIfNeeded()

    XCTAssertEqual(calendarView.visibleMonthRange, december...december)
  }

  // MARK: Private

  private let calendar = Calendar(identifier: .gregorian)

  private func content(showing month: Month) -> CalendarViewContent {
    CalendarViewContent(
      calendar: calendar,
      visibleDateRange: calendar.firstDate(of: month)...calendar.lastDate(of: month),
      monthsLayout: .vertical
    )
  }

}
