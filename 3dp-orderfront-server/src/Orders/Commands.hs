{-# LANGUAGE DeriveGeneric #-}

module Orders.Commands
  ( CreateOrder (..),
    UpdateOrder (..),
    CommentOnOrder (..),
    CancelOrder (..),
  )
where

import Data.Aeson
import Data.Text
import Data.UUID.Types (UUID)
import Orders.Events (ModelFile (..))
import Relude

data CreateOrder = CreateOrder
  { modelFiles  :: [ModelFile],
    description :: Text
  }
  deriving (Show, Generic)

instance ToJSON CreateOrder
instance FromJSON CreateOrder

data UpdateOrder = UpdateOrder
  { orderId     :: UUID,
    modelFiles  :: [ModelFile],
    description :: Text
  }
  deriving (Show, Generic)

instance ToJSON UpdateOrder
instance FromJSON UpdateOrder

data CommentOnOrder = CommentOnOrder
  { orderId :: UUID,
    comment :: Text
  }
  deriving (Show, Generic)

instance ToJSON CommentOnOrder
instance FromJSON CommentOnOrder

data CancelOrder = CancelOrder
  { orderId :: UUID
  }
  deriving (Show, Generic)

instance ToJSON CancelOrder
instance FromJSON CancelOrder
