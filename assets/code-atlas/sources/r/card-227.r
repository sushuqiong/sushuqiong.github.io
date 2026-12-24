library(lubridate)
d <- ymd("2026-11-08")
year(d); month(d); wday(d, label = TRUE); week(d)
d + days(30)                     # 30 天后
d - ymd("2026-01-01")            # 时间差（天数）
as.numeric(difftime(d, ymd("2026-01-01"), units = "weeks"))
# 解析混乱格式
parse_date_time(c("2026/11/08", "08-11-2026", "20261108"),
                orders = c("ymd", "dmy"))
