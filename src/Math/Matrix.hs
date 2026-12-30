module Math.Matrix where

rows :: [[Int]] -> Int
rows matrix = length matrix

cols :: [[Int]] -> Int
cols [] = 0
cols (row : _) = length row
