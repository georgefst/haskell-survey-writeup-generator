module HW_Question where

import qualified Data.Text as Text
import qualified HW_Answer as Answer
import qualified Numeric.Natural as Natural

data Question = Question
  { index :: Natural.Natural
  , prompt :: Text.Text
  , answer :: Answer.Answer
  } deriving (Eq, Show)

anchor :: Question -> Text.Text
anchor question = Text.pack $ "q" <> show (index question)
