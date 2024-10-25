module HW_Section where

import qualified Data.Text as Text
import qualified Data.Vector as Vector
import qualified HW_Question as Question
import qualified Numeric.Natural as Natural

data Section = Section
  { index :: Natural.Natural
  , title :: Text.Text
  , questions :: Vector.Vector Question.Question
  } deriving (Eq, Show)

anchor :: Section -> Text.Text
anchor section = Text.pack $ "s" <> show (index section)
