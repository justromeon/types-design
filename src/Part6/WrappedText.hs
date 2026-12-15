module Part6.WrappedText (
  value,
  create,
  Text50,
  text50,
  convertTo50,
  truncateTo50,
  Text100,
  text100,
  convertTo100,
  truncateTo100,
  Text1000,
  freeText1000,
  equals,
  compareTo,
  mapMember,
  mapInsert,
  mapLookup,
) where

import Data.Map (Map)
import Data.Map qualified as Map
import Data.Text (Text)
import Data.Text qualified as T

trim :: Text -> Text
trim = T.unwords . T.words

create ::
  (WrappedText a) =>
  (Text -> Text) ->
  Int ->
  (Text -> a) ->
  Text ->
  Either Text a
create canonicalize maxLen constructor t
  | T.length (canonicalize t) <= maxLen = Right (constructor t)
  | otherwise = Left (t <> " longer than " <> T.pack (show maxLen))

class WrappedText a where
  value :: a -> Text

newtype Text50 = Text50 Text
  deriving (Show, Eq, Ord)

instance WrappedText Text50 where
  value (Text50 t) = t

text50 :: Text -> Either Text Text50
text50 = create trim 50 Text50

convertTo50 :: (WrappedText a) => a -> Either Text Text50
convertTo50 = text50 . value

truncateTo50 :: Text -> Text50
truncateTo50 = Text50 . T.take 50 . trim

newtype Text100 = Text100 Text
  deriving (Show, Eq, Ord)

instance WrappedText Text100 where
  value (Text100 t) = t

text100 :: Text -> Either Text Text100
text100 = create trim 50 Text100

convertTo100 :: (WrappedText a) => a -> Either Text Text100
convertTo100 = text100 . value

truncateTo100 :: Text -> Text100
truncateTo100 = Text100 . T.take 100 . trim

newtype Text1000 = Text1000 Text
  deriving (Show, Eq, Ord)

instance WrappedText Text1000 where
  value (Text1000 t) = t

-- Multiline text no trimming
freeText1000 :: Text -> Either Text Text1000
freeText1000 = create id 1000 Text1000

-- Cross-type comparisons
equals :: (WrappedText a, WrappedText b) => a -> b -> Bool
equals left right = value left == value right

compareTo :: (WrappedText a, WrappedText b) => a -> b -> Ordering
compareTo left right = compare (value left) (value right)

mapInsert :: (WrappedText k) => k -> v -> Map Text v -> Map Text v
mapInsert k = Map.insert (value k)

mapMember :: (WrappedText k) => k -> Map Text v -> Bool
mapMember k = Map.member (value k)

mapLookup :: (WrappedText k) => k -> Map Text v -> Maybe v
mapLookup k = Map.lookup (value k)
