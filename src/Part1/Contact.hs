module Part1.Contact where

import Data.Text (Text)

-- Atomic Types

data PersonalName = PersonalName
  { firstName :: Text
  , middleInitial :: Maybe Text
  , lastName :: Text
  }
  deriving (Show, Eq)

data EmailContactInfo = EmailContactInfo
  { emailAddress :: Text
  , isEmailVerified :: Bool
  }
  deriving (Show, Eq)

data PostalAddress = PostalAddress
  { address1 :: Text
  , address2 :: Text
  , city :: Text
  , state :: Text
  , zipCode :: Text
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
