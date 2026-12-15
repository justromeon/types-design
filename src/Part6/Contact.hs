module Part6.Contact where

import Data.Text (Text)
import Part6.EmailContactInfo (EmailContactInfo)
import Part6.PersonalName (PersonalName)
import Part6.StateCode (StateCode)
import Part6.ZipCode (ZipCode)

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

newtype PhoneContactInfo = PhoneContactInfo Text -- placeholder for now
  deriving (Show, Eq)

data ContactMethod
  = Email EmailContactInfo
  | Postal PostalContactInfo
  | HomePhone PhoneContactInfo
  | WorkPhone PhoneContactInfo
  deriving (Show, Eq)

data Contact = Contact
  { name :: PersonalName
  , primaryContactMethod :: ContactMethod
  , secondaryContactMethods :: [ContactMethod]
  }
  deriving (Show, Eq)
