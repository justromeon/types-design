module Part2.EmailAddress (
  EmailAddress,
  create,
  value,
) where

import Data.Bifunctor (bimap)
import Data.Text (Text)
import Data.Text qualified as T
import Data.Text.Encoding qualified as TE
import Text.Email.Validate qualified as Email

newtype EmailAddress = EmailAddress Text
  deriving (Show, Eq)

create :: Text -> Either Text EmailAddress
create t = bimap T.pack (const $ EmailAddress t) $ Email.validate (TE.encodeUtf8 t)

value :: EmailAddress -> Text
value (EmailAddress e) = e
