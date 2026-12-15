module Part7.Ids
(CustomerId, OrderId)where

-- Preventing mix-ups with newtype
newtype CustomerId = CustomerId Int
  deriving (Show, Eq, Ord)

newtype OrderId = OrderId Int
  deriving (Show, Eq, Ord)

-- CustomerId 42 == OrderId 42 is a type error.
-- CustomerId 42 + 1 is a type error.
