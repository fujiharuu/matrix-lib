module Main (main) where

import Math.Matrix (rows, cols)

main :: IO ()
main = do
    let matrix = [[1, 2, 3], [4, 5, 6]]
    print (rows matrix)
    print (cols matrix)
