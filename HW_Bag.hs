module HW_Bag where

import qualified Data.Aeson as Aeson
import qualified Data.ByteString.Lazy as LazyByteString
import qualified Data.Csv as Csv
import qualified Data.Set as Set

newtype Bag a = Bag
  { unwrap :: Set.Set a
  } deriving (Eq, Show)

instance (Aeson.FromJSON a, Ord a) => Aeson.FromJSON (Bag a) where
  parseJSON = fmap Bag . Aeson.parseJSON

instance Aeson.ToJSON a => Aeson.ToJSON (Bag a) where
  toJSON = Aeson.toJSON . unwrap

instance Csv.ToField a => Csv.ToField (Bag a) where
  toField = LazyByteString.toStrict . Csv.encode . pure . Csv.toRecord . Set.toList . unwrap

empty :: Bag a
empty = Bag Set.empty
