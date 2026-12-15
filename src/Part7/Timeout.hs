module Part7.Timeout (
  Seconds (..),
  Milliseconds (..),
  toMilliseconds,
  toSeconds,
  sleepMs,
) where

import Control.Concurrent (threadDelay)

newtype Seconds = Seconds Int deriving (Show, Eq, Ord)
newtype Milliseconds = Milliseconds Int deriving (Show, Eq, Ord)

toMilliseconds :: Seconds -> Milliseconds
toMilliseconds (Seconds s) = Milliseconds (s * 1000)

toSeconds :: Milliseconds -> Seconds
toSeconds (Milliseconds ms) = Seconds (ms `div` 1000)

sleepMs :: Milliseconds -> IO ()
sleepMs (Milliseconds ms) = threadDelay (ms * 1000)

-- Because newtype is erased at runtime, Seconds and Milliseconds
-- have zero performance cost compared to raw Ints
