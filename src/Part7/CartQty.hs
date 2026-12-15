module Part7.CartQty (
  CartQty, -- opaque!
  CartQtyError (..),
  initial,
  create,
  value,
  increment,
  decrement,
) where

newtype CartQty = CartQty Int
  deriving (Show, Eq, Ord)

data CartQtyError
  = TooSmall
  | TooLarge
  deriving (Show, Eq)

initial :: CartQty
initial = CartQty 1

value :: CartQty -> Int
value (CartQty n) = n

create :: Int -> Either CartQtyError CartQty
create n
  | n < 1 = Left TooSmall
  | n > 99 = Left TooLarge
  | otherwise = Right (CartQty n)

increment :: CartQty -> Either CartQtyError CartQty
increment (CartQty n) = create (n + 1)

decrement :: CartQty -> Either CartQtyError CartQty
decrement (CartQty n) = create (n - 1)
