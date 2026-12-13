module Part4.Sample where

import Data.Foldable (traverse_)
import Part4.Contact

{-
Doesn't catch all cases

data ContactInformation = ContactInformation
  { emailAddresses :: [EmailContactInfo]
  , postalAddresses :: [PostalContactInfo]
  , homePhones :: [PhoneContactInfo]
  , workPhones :: [PhoneContactInfo]
  } deriving (Show, Eq)

printReport :: ContactInformation -> IO ()
printReport info = do
  traverse_ printEmail (emailAddresses info)
  traverse_ printPostalAddress (postalAddresses info)
  !!! Home phone and work phone missing but no compilation error
-}

printContactMethod :: ContactMethod -> IO ()
printContactMethod = \case
  Email email -> putStrLn ("Email address is " <> show email)
  Postal address -> putStrLn ("Postal Address is " <> show address)
  HomePhone phone -> putStrLn ("Home Phone is " <> show phone)
  WorkPhone phone -> putStrLn ("Work Phone is " <> show phone)

printReport :: [ContactMethod] -> IO ()
printReport = traverse_ printContactMethod
