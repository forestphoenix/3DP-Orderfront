{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE TypeOperators #-}

module Api.Orders where

import Data.Aeson (ToJSON, FromJSON)
import Data.Text (Text)
import Data.UUID.Types (UUID)
import Network.HTTP.Types (status200, status201, status202, status204)
import Orders.Commands (CancelOrder (..), CommentOnOrder (..), CreateOrder (..), UpdateOrder (..))
import Relude
import Servant

-- API response for command acceptance
data CommandResponse = CommandResponse
  { message :: Text,
    status  :: Int
  }
  deriving (Generic, Show)

instance ToJSON CommandResponse

type OrdersAPI = "orders"
  :> ReqBody '[JSON] CreateOrder
     :> Post '[JSON] CommandResponse
  :<|> "orders"
  :> Capture "orderId" UUID
  :> "comment"
  :> ReqBody '[JSON] CommentOnOrder
     :> Post '[JSON] CommandResponse
  :<|> "orders"
  :> Capture "orderId" UUID
  :> ReqBody '[JSON] UpdateOrder
     :> Post '[JSON] CommandResponse
  :<|> "orders"
  :> Capture "orderId" UUID
  :> ReqBody '[JSON] CancelOrder
     :> Post '[JSON] CommandResponse

-- Stub server implementation
orderServer :: Server OrdersAPI
orderServer = createHandler
  :<|> commentHandler
  :<|> updateHandler
  :<|> cancelHandler
  where
    createHandler :: CreateOrder -> Handler CommandResponse
    createHandler _ = Handler (pure (CommandResponse "Order creation queued" 201))

    commentHandler :: UUID -> CommentOnOrder -> Handler CommandResponse
    commentHandler _ _ = Handler (pure (CommandResponse "Comment queued" 201))

    updateHandler :: UUID -> UpdateOrder -> Handler CommandResponse
    updateHandler _ _ = Handler (pure (CommandResponse "Order update queued" 201))

    cancelHandler :: UUID -> CancelOrder -> Handler CommandResponse
    cancelHandler _ _ = Handler (pure (CommandResponse "Order cancellation queued" 201))
