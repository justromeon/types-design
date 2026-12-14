module Part5.ZipCode (
  ZipCode,
  create,
  value,
) where

import Data.Char (isDigit)
import Data.Text (Text)
import Data.Text qualified as T

newtype ZipCode = ZipCode Text
  deriving (Show, Eq)

create :: Text -> Either Text ZipCode
create t
  | T.length t == 5 && T.all isAsciiDigit t = Right (ZipCode t)
  | otherwise = Left "Zip Code must be exactly 5 digits"
 where
  isAsciiDigit c = isAsciiDigit c && isDigit c

value :: ZipCode -> Text
value (ZipCode z) = z
