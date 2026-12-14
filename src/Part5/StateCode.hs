module Part5.StateCode (
  StateCode,
  create,
  value,
) where

import Data.Text (Text)
import Data.Text qualified as T

newtype StateCode = StateCode Text
  deriving (Show, Eq)

create :: Text -> Either Text StateCode
create t
  | allCaps `elem` stateCodes = Right (StateCode allCaps)
  | otherwise = Left "Invalid US state"
 where
  allCaps = T.toUpper t

value :: StateCode -> Text
value (StateCode s) = s

stateCodes :: [Text]
stateCodes =
  [ "AL"
  , "AK"
  , "AZ"
  , "AR"
  , "CA"
  , "CO"
  , "CT"
  , "DE"
  , "FL"
  , "GA"
  , "HI"
  , "ID"
  , "IL"
  , "IN"
  , "IA"
  , "KS"
  , "KY"
  , "LA"
  , "ME"
  , "MD"
  , "MA"
  , "MI"
  , "MN"
  , "MS"
  , "MO"
  , "MT"
  , "NE"
  , "NV"
  , "NH"
  , "NJ"
  , "NM"
  , "NY"
  , "NC"
  , "ND"
  , "OH"
  , "OK"
  , "OR"
  , "PA"
  , "RI"
  , "SC"
  , "SD"
  , "TN"
  , "TX"
  , "UT"
  , "VT"
  , "VA"
  , "WA"
  , "WV"
  , "WI"
  , "WY"
  , "DC"
  ]
