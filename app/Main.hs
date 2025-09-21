module Main where

import Network.Curl

main :: IO ()
main = withCurlDo $ putStrLn "Hello, Haskell!"
