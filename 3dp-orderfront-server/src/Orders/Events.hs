{-# LANGUAGE DeriveGeneric #-}

module Orders.Events
  ( OrderCreated (..),
    OrderUpdated (..),
    OrderCommented (..),
    OrderStartedManufacturing (..),
    OrderCompleted (..),
    ModelFile (..),
    Base64ByteString (..),
  )
where

import           Data.Aeson
import qualified Data.ByteString.Base64 as Base64
import qualified Data.Text.Encoding as TE
import           Data.UUID.Types
import           Relude

newtype Base64ByteString = Base64ByteString ByteString
  deriving (Show, Generic)

instance ToJSON Base64ByteString where
  toJSON (Base64ByteString bs) = String (TE.decodeUtf8 (Base64.encode bs))

instance FromJSON Base64ByteString where
  parseJSON = withText "Base64ByteString" $ \t ->
    pure (Base64ByteString (Base64.decodeLenient (TE.encodeUtf8 t)))

data ModelFile = ModelFile
  { modelName :: Text,
    modelData :: Base64ByteString
  }
  deriving (Show, Generic)

instance ToJSON ModelFile
instance FromJSON ModelFile

data OrderCreated = OrderCreated
  { orderId     :: UUID,
    modelFiles  :: [ModelFile],
    description :: Text
  }
  deriving (Show, Generic)

instance ToJSON OrderCreated
instance FromJSON OrderCreated

data OrderUpdated = OrderUpdated
  { orderId     :: UUID,
    modelFiles  :: [ModelFile],
    description :: Text
  }
  deriving (Show, Generic)

instance ToJSON OrderUpdated
instance FromJSON OrderUpdated

data OrderCommented = OrderCommented
  { orderId :: UUID,
    comment :: Text
  }
  deriving (Show, Generic)

instance ToJSON OrderCommented
instance FromJSON OrderCommented

data OrderStartedManufacturing = OrderStartedManufacturing
  { orderId          :: UUID,
    manufactureFiles :: [ModelFile]
  }
  deriving (Show, Generic)

instance ToJSON OrderStartedManufacturing
instance FromJSON OrderStartedManufacturing

data OrderReadyForPickup = OrderReadyForPickup
  { orderId       :: UUID
  }
  deriving (Show, Generic)

instance ToJSON OrderReadyForPickup
instance FromJSON OrderReadyForPickup

newtype OrderCompleted = OrderCompleted
  { orderId :: UUID
    -- TODO: resolution (fulfilled, cancelled, ...)
  }
  deriving (Show, Generic)

instance ToJSON OrderCompleted
instance FromJSON OrderCompleted
