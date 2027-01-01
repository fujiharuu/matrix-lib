module Main (main) where

import Math.Matrix (dims, scale)

main :: IO ()
main = do
    print (dims [[1, 2, 3], [4, 5, 6]])
    print (dims [[1, 2], [3]])
    print (dims [])
    print (scale 10 [[1, 2], [3, 4]])
