module Part2.Contact where

import Data.Text (Text)
import Part2.EmailAddress (EmailAddress)
import Part2.StateCode (StateCode)
import Part2.ZipCode (ZipCode)

-- newtype wrappers + smart constructors: Adding meaning to primitive types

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

data Contact = Contact
  { name :: PersonalName
  , emailContactInfo :: EmailContactInfo
  , postalContactInfo :: PostalContactInfo
  }
  deriving (Show, Eq)
