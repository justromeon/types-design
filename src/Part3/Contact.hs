module Part3.Contact where

import Data.Text (Text)
import Part3.EmailAddress (EmailAddress)
import Part3.EmailAddress qualified as Email
import Part3.StateCode (StateCode)
import Part3.ZipCode (ZipCode)

-- Making illegal states unrepresentable
-- Encoding business logic in types

data PersonalName = PersonalName
  { firstName :: Text
  , middleInitial :: Maybe Text
  , lastName :: Text
  }
  deriving (Show, Eq)

data EmailContactInfo = EmailContactInfo
  { emailAddress :: EmailAddress
  , isEmailVerified :: Bool
  }
  deriving (Show, Eq)

data PostalAddress = PostalAddress
  { address1 :: Text
  , address2 :: Text
  , city :: Text
  , state :: StateCode
  , zipCode :: ZipCode
  }
  deriving (Show, Eq)

data PostalContactInfo = PostalContactInfo
  { address :: PostalAddress
  , isAddressValid :: Bool
  }
  deriving (Show, Eq)

data ContactInfo
  = EmailOnly EmailContactInfo
  | PostOnly PostalContactInfo
  | EmailAndPost EmailContactInfo PostalContactInfo
  deriving (Show, Eq)

data Contact = Contact
  { name :: PersonalName
  , contactInfo :: ContactInfo
  }
  deriving (Show, Eq)

contactFromEmail :: PersonalName -> Text -> Either Text Contact
contactFromEmail personName emailText =
  (Contact personName . EmailOnly . flip EmailContactInfo False) <$> Email.create emailText

updatePostalAddress :: Contact -> PostalContactInfo -> Contact
updatePostalAddress contact newPostal = contact{contactInfo = newContactInfo}
 where
  newContactInfo = case contact.contactInfo of
    EmailOnly email -> EmailAndPost email newPostal
    PostOnly _ -> PostOnly newPostal
    EmailAndPost email _ -> EmailAndPost email newPostal
