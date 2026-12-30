module Main (main) where

import Math.Matrix (dimensions)

main :: IO ()
main = do
    print (dimensions [[1, 2, 3], [4, 5, 6]])
    print (dimensions [[1, 2], [3]])
    print (dimensions [])
