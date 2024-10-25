module HW_Answer where

import qualified Data.Text as Text
import qualified Data.Vector as Vector
import qualified HW_Other as Other

data Answer
  = Single (Vector.Vector Text.Text)
  | Multi Other.Other (Vector.Vector Text.Text)
  | Extension (Vector.Vector Text.Text)
  | Free
  deriving (Eq, Show)
