module Part5.Contact where

import Data.Text (Text)
import Part5.EmailContactInfo (EmailContactInfo)
import Part5.StateCode (StateCode)
import Part5.ZipCode (ZipCode)

data PersonalName = PersonalName
  { firstName :: Text
  , middleInitial :: Maybe Text
  , lastName :: Text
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
