{-
  This module defines the main API types and server for the 3DP Orderfront application.
  It uses the Servant library to create a RESTful API.
-}
{-# LANGUAGE DataKinds #-}
{-# LANGUAGE DeriveGeneric #-}
{-# LANGUAGE OverloadedStrings #-}
{-# LANGUAGE TypeOperators #-}

module Lib
  ( startApp,
    app,
  )
where

import Api.Orders (OrdersAPI (..), orderServer)
import Data.Aeson
import Network.Wai.Handler.Warp
import Relude
import Servant

-- Define the API types

-- A simple data type for our API response
data ApiResponse = ApiResponse
  { message :: Text
  }
  deriving (Generic)

instance ToJSON ApiResponse

-- Root API combines hello endpoint with orders endpoints
type API = "api" :> "hello" :> Get '[JSON] ApiResponse
  :<|> OrdersAPI

-- Server implementation combining all endpoints
server :: Server API
server = return (ApiResponse "Hello from 3DP Orderfront Server!")
  :<|> orderServer

-- Combine the API and server into a WAI Application
app :: Application
app = serve api server
  where
    api = Proxy :: Proxy API

-- Function to start the application
startApp :: IO ()
startApp = run 8080 app
