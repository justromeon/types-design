module Part6.PersonalName where

import Data.Text (Text)
import Part6.WrappedText (Text100, Text50)
import Part6.WrappedText qualified as WT

-- Constrained strings
-- Adding more semantic information to a primitive type

data PersonalName = PersonalName
  { firstName :: Text50
  , lastName :: Text100
  }
  deriving (Show, Eq)

create :: Text -> Text -> Either Text PersonalName
create fname lname = PersonalName <$> WT.text50 fname <*> WT.text100 lname

fullNameRaw :: PersonalName -> Text
fullNameRaw pn = WT.value (firstName pn) <> " " <> WT.value (lastName pn)

fullNameTruncated :: PersonalName -> Text100
fullNameTruncated = WT.truncateTo100 . fullNameRaw
