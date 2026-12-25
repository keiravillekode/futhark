# The extra cases target corner cases of common date algorithms.
# Each "comment" is written above the test in test.fut.
def extra_cases():
    return [
        {
            "comment": "two hours later can be in the next day, month and year, "
            "and keeps the minutes and seconds",
            "description": "NOW late on the last day of the year translates to next year",
            "property": "deliveryDate",
            "input": {"meetingStart": "2012-12-31T23:15:30", "description": "NOW"},
            "expected": "2013-01-01T01:15:30",
        },
        {
            "comment": "2100 is not a leap year, so there is no 29 February",
            "description": "NOW late on 28 February in a century that is not a leap year",
            "property": "deliveryDate",
            "input": {"meetingStart": "2100-02-28T22:45:00", "description": "NOW"},
            "expected": "2100-03-01T00:45:00",
        },
        {
            "comment": "2000 is a leap year, unlike most century years",
            "description": "ASAP on 28 February in a century that is a leap year",
            "property": "deliveryDate",
            "input": {"meetingStart": "2000-02-28T13:00:00", "description": "ASAP"},
            "expected": "2000-02-29T13:00:00",
        },
        {
            "comment": "Sunday can be in the next year",
            "description": "EOW on Thursday the last day of the year translates to next year",
            "property": "deliveryDate",
            "input": {"meetingStart": "2020-12-31T12:00:00", "description": "EOW"},
            "expected": "2021-01-03T20:00:00",
        },
        {
            "comment": "days before 1970 have a negative Unix time, "
            "where a remainder that rounds towards zero gives the wrong weekday",
            "description": "EOW on a Wednesday before 1970",
            "property": "deliveryDate",
            "input": {"meetingStart": "1969-07-16T09:32:00", "description": "EOW"},
            "expected": "1969-07-18T17:00:00",
        },
        {
            "comment": "the month starts on a Sunday, where the canonical tests "
            "only skip a Saturday and a Sunday together",
            "description": "12M in the eleventh month translates to the first workday of the twelfth month of this year",
            "property": "deliveryDate",
            "input": {"meetingStart": "2024-11-30T10:00:00", "description": "12M"},
            "expected": "2024-12-02T08:00:00",
        },
        {
            "comment": "the delivery is in January, which algorithms that count "
            "years from March treat as part of the previous year",
            "description": "1M in the twelfth month translates to the first workday of the first month of next year",
            "property": "deliveryDate",
            "input": {"meetingStart": "2021-12-31T16:00:00", "description": "1M"},
            "expected": "2022-01-03T08:00:00",
        },
        {
            "comment": "the first quarter is a day longer in a leap year",
            "description": "Q1 on a leap day translates to the last workday of the first quarter of this year",
            "property": "deliveryDate",
            "input": {"meetingStart": "2024-02-29T10:00:00", "description": "Q1"},
            "expected": "2024-03-29T08:00:00",
        },
    ]


def comment(description):
    for case in extra_cases():
        if case["description"] == description:
            return case["comment"]
    return None


def gen_test_case(prop, description, inp, expected, f):
    note = comment(description)
    if note:
        f.write(f"-- {note}\n")
    f.write(f"-- {description}\n")
    f.write("-- ==\n")
    f.write(f'-- input  {{ "{inp["meetingStart"]}" "{inp["description"]}" }}\n')
    f.write(f'-- output {{ "{expected}" }}\n\n')


def gen_main(f):
    f.write("def main (meeting_start: []u8) (description: []u8): []u8 =\n")
    f.write("  delivery_date meeting_start description\n")
