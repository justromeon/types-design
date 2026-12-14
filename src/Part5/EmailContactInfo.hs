module Part5.EmailContactInfo (
  EmailContactInfo,
  create,
  verify,
  sendVerificationEmail,
  sendPasswordReset,
) where

import Data.Text.IO qualified as TIO
import Data.Time (UTCTime)
import Part5.EmailAddress (EmailAddress)
import Part5.EmailAddress qualified as EmailAddress

-- Making state explicit
-- Using state machines to ensure correctness
data VerifiedData = VerifiedData
  { verifiedEmail :: EmailAddress
  , verifiedAt :: UTCTime
  }
  deriving (Show, Eq)

data EmailContactInfo
  = Unverified EmailAddress
  | Verified VerifiedData
  deriving (Show, Eq)

create :: EmailAddress -> EmailContactInfo
create = Unverified

verify :: EmailContactInfo -> UTCTime -> EmailContactInfo
verify info timestamp = case info of
  Unverified email -> Verified (VerifiedData email timestamp)
  Verified _ -> info

sendVerificationEmail :: EmailContactInfo -> IO ()
sendVerificationEmail = \case
  Unverified email -> TIO.putStrLn ("Sending verification email to " <> EmailAddress.value email)
  Verified _ -> pure ()

sendPasswordReset :: EmailContactInfo -> IO ()
sendPasswordReset = \case
  Unverified _ -> pure ()
  Verified info -> TIO.putStrLn ("Sending password reset to " <> EmailAddress.value info.verifiedEmail)

-- Now it is impossible to have a verifiedAt timestamp on an unverified email, and impossible to accidentally
-- send a password reset to an unverified address without explicitly violating the pattern match.
