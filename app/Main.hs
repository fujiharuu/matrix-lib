module Main (main) where

import Math.Matrix (dims, generate, scale, transpose)

main :: IO ()
main = do
    print (dims [[1, 2, 3], [4, 5, 6]])
    print (dims [[1, 2], [3]])
    print (dims [])
    print (scale 10 [[1, 2], [3, 4]])
    mx <- generate (2, 3) (-5, 5)
    mapM_ print mx

    putStrLn "Transposed matrix:"
    case transpose mx of
        Nothing -> putStrLn "Matrix rows have different lengths."
        Just transposed -> mapM_ print transposed
