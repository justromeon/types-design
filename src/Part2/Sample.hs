module Part2.Sample where

import Data.Text (Text)
import Data.Text.IO qualified as TIO
import Part2.EmailAddress (EmailAddress)
import Part2.EmailAddress qualified as EmailAddress

-- SAMPLE USAGE
-- works: uses the smart constructor
sampleAddress1 :: Either Text EmailAddress
sampleAddress1 = EmailAddress.create "x@example.com"

sampleAddress2 :: Either Text EmailAddress
sampleAddress2 = EmailAddress.create "example.com"

-- unwrapping via the exported accessor
printAddress :: Either Text EmailAddress -> IO ()
printAddress =
  either
    (\err -> TIO.putStrLn ("invalid: " <> err))
    (\e -> TIO.putStrLn ("the value is " <> EmailAddress.value e))

-- COMPILE ERROR: Data constructor not in scope: EmailAddress
-- address3 = EmailAddress "bad email"
