module Math.Matrix where

type Matrix = [[Int]]

rows :: Matrix -> Int
rows matrix = length matrix

cols :: Matrix -> Int
cols [] = 0
cols (row : _) = length row

dimensions :: Matrix -> Maybe (Int, Int)
dimensions matrix =
    if all sameWidth matrix
        then Just (rows matrix, columnCount)
        else Nothing
  where
    columnCount = cols matrix
    sameWidth row = length row == columnCount

scale :: Int -> Matrix -> Matrix
scale factor = map (map (* factor))
