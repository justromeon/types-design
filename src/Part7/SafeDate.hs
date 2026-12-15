module Part7.SafeDate (
  SafeDate, -- opaque!
  create,
  value,
) where

import Data.Time (Day, fromGregorian)

-- Some legacy systems or databases can only store dates within a fixed window (e.g., 1980-01-01 through 2038-01-01).
-- You can enforce that window at construction time using Data.Time.Day:

newtype SafeDate = SafeDate Day
  deriving (Show, Eq, Ord)

value :: SafeDate -> Day
value (SafeDate d) = d

minDate, maxDate :: Day
minDate = fromGregorian 1980 1 1
maxDate = fromGregorian 2038 1 1

create :: Day -> Either String SafeDate
create d
  | d < minDate = Left "Date is before 1980-01-01"
  | d > maxDate = Left "Date is after 2038-01-01"
  | otherwise = Right (SafeDate d)
