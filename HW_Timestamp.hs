module HW_Timestamp where

import qualified Data.Aeson as Aeson
import qualified Data.Csv as Csv
import qualified Data.Time as Time

newtype Timestamp = Timestamp
  { unwrap :: Time.UTCTime
  } deriving (Eq, Show)

instance Aeson.FromJSON Timestamp where
  parseJSON = fmap Timestamp . Aeson.parseJSON

instance Aeson.ToJSON Timestamp where
  toJSON = Aeson.toJSON . unwrap

instance Csv.ToField Timestamp where
  toField = Csv.toField . Time.formatTime Time.defaultTimeLocale "%Y-%m-%dT%H:%M:%SZ" . unwrap
