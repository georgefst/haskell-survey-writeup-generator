module HW_Singleton where

import qualified Data.Aeson as Aeson
import qualified Data.Csv as Csv
import qualified Data.Vector as Vector

newtype Singleton a = Singleton
  { unwrap :: a
  } deriving (Eq, Show)

instance Aeson.FromJSON a => Aeson.FromJSON (Singleton a) where
  parseJSON = Aeson.withArray "Singleton" $ \ xs -> case Vector.uncons xs of
    Just (x, ys) | Vector.null ys -> Singleton <$> Aeson.parseJSON x
    _ -> fail $ "expected singleton array but got " <> show xs

instance Aeson.ToJSON a => Aeson.ToJSON (Singleton a) where
  toJSON = Aeson.toJSON . (: []) . unwrap

instance Csv.ToField a => Csv.ToField (Singleton a) where
  toField = Csv.toField . unwrap
