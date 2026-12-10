module Original where

import Data.Text (Text)

data Contact = Contact
  { firstName :: Text
  , middleInitial :: Text
  , lastName :: Text
  , emailAddress :: Text
  , -- True if ownership of email address is confirmed
    isEmailVerified :: Bool
  , address1 :: Text
  , address2 :: Text
  , city :: Text
  , state :: Text
  , zipCode :: Text
  , -- True if validated against address service
    isAddressValid :: Bool
  }
  deriving (Show, Eq)
