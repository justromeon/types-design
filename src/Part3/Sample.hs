module Part3.Sample where

import Data.Text (Text)
import Part3.Contact
import Part3.StateCode qualified as StateCode
import Part3.ZipCode qualified as ZipCode

-- If any of the validations fail (bad email, bad state code, or bad ZIP code),
-- example cleanly returns Left <error message>. If all succeed, it returns
-- Right <updated Contact>—no partial functions or unsafe unwrapping needed.
example :: Either Text Contact
example = do
  let personName = PersonalName "A" Nothing "Smith"
  contact <- contactFromEmail personName "abc@example.com"
  st <- StateCode.create "CA"
  zipC <- ZipCode.create "97210"
  let newPostalAddress =
        PostalContactInfo
          { address =
              PostalAddress
                { address1 = "123 Main"
                , address2 = ""
                , city = "Beverly Hills"
                , state = st
                , zipCode = zipC
                }
          , isAddressValid = False
          }
  pure (updatePostalAddress contact newPostalAddress)

-- Rule changes become compile errors. If the business rule changes later,
-- updating the type immediately flags every place in the codebase that needs to be updated.
