module HW_Choice where

import qualified Data.Aeson as Aeson
import qualified Data.Bool as Bool
import qualified Data.Csv as Csv
import qualified Data.Text as Text

newtype Choice = Choice
  { unwrap :: Bool
  } deriving (Eq, Show)

instance Aeson.FromJSON Choice where
  parseJSON = Aeson.withText "Choice" $ \ x -> case Text.unpack x of
    "no" -> pure $ Choice False
    "yes" -> pure $ Choice True
    _ -> fail "invalid choice"

instance Aeson.ToJSON Choice where
  toJSON = Aeson.toJSON . unwrap

instance Csv.ToField Choice where
  toField = Csv.toField . Bool.bool "false" "true" . unwrap
