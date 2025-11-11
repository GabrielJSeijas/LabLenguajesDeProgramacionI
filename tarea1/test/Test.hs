-------------------------------------------------------------------------------
-- Tests.hs - Pruebas Unitarias para Tarea 1
-- Usa el framework HUnit. Para compilar y correr:
-- 1. Asegúrate de tener la librería HUnit instalada (e.g., usando cabal o stack).
-- 2. Compila: ghc --make Tests.hs
-- 3. Ejecuta: ./Tests
-------------------------------------------------------------------------------

import Tarea1
import Test.HUnit
import Data.Char (toUpper) -- Necesario para Problema 3 si la implementación usa toUpper

-------------------------------------------------------------------------------
-- 1. Pruebas para esPalindromo
-------------------------------------------------------------------------------

testPalindromo :: Test
testPalindromo = TestList
    [ "Palíndromo simple" ~: esPalindromo "oso" ~?= True
    , "Palíndromo con mayúsculas" ~: esPalindromo "AnitaLavaLaTina" ~?= True
    , "Palíndromo con espacios" ~: esPalindromo "Aman a plan a canal Panama" ~?= False
    , "Palíndromo con espacios" ~: esPalindromo "A a  " ~?= False
    , "No palíndromo" ~: esPalindromo "hola" ~?= False
    , "Cadena vacía" ~: esPalindromo "" ~?= True
    ]

-------------------------------------------------------------------------------
-- 2. Pruebas para productoParesRec
-------------------------------------------------------------------------------

testProductoParesRec :: Test
testProductoParesRec = TestList
    [ "Solo pares" ~: productoParesRec [2, 4, 6] ~?= 48
    , "Mezcla de pares e impares" ~: productoParesRec [1, 2, 3, 4, 5] ~?= 8
    , "Lista vacía" ~: productoParesRec [] ~?= 1
    , "Solo impares" ~: productoParesRec [1, 3, 5, 7] ~?= 1
    ]

-------------------------------------------------------------------------------
-- 3. Pruebas para parsearCondicional
-------------------------------------------------------------------------------

-- Nota: Para que estas pruebas funcionen correctamente, la implementación
-- del alumno debe usar funciones estándar de Haskell para toUpper y para
-- intentar parsear a Int (e.g., readMaybe).

testParsearCondicional :: Test
testParsearCondicional = TestList
    [ "Solo números válidos" ~: parsearCondicional ["42"] ~?= [Right 42]
    , "Mezcla de válidos e inválidos" ~: parsearCondicional ["123", "abc", "456"] 
        ~?= [Right 123, Left "ABC", Right 456]
    , "Todos inválidos" ~: parsearCondicional ["hello", "world"] 
        ~?= [Left "HELLO", Left "WORLD"]
    , "Número negativo" ~: parsearCondicional ["-42", "test"] 
        ~?= [Right (-42), Left "TEST"]
    ]

-------------------------------------------------------------------------------
-- 4. Pruebas para sumaAcumuladaCondicional
-------------------------------------------------------------------------------

testSumaCondicional :: Test
testSumaCondicional = TestList
    [ "Umbral 5.0, todos mayores" ~: sumaAcumuladaCondicional 5.0 [6.0, 7.0, 8.0] ~?= 21.0
    , "Mezcla de mayores y menores" ~: sumaAcumuladaCondicional 3.0 [1.0, 4.0, 2.0, 5.0] ~?= 9.0
    , "Todos menores al umbral" ~: sumaAcumuladaCondicional 10.0 [1.0, 2.0, 3.0] ~?= 0.0
    , "Lista vacía" ~: sumaAcumuladaCondicional 5.0 [] ~?= 0.0
    ]

-------------------------------------------------------------------------------
-- 5. Pruebas para coordenadasImpares
-------------------------------------------------------------------------------

testCoordenadasImpares :: Test
testCoordenadasImpares = TestList
    [ "N=2" ~: coordenadasImpares 2 ~?= [(1, 2), (2, 1)]
    , "N=3" ~: coordenadasImpares 3 ~?= [(1, 2), (2, 1), (2, 3), (3, 2)]
    , "N=1" ~: coordenadasImpares 1 ~?= []
    , "N=4" ~: length (coordenadasImpares 4) ~?= 8
    ]

-------------------------------------------------------------------------------
-- 6. Pruebas para descomponerListaSegura
-------------------------------------------------------------------------------

testDescomponerListaSegura :: Test
testDescomponerListaSegura = TestList
    [ "Un elemento" ~: descomponerListaSegura ([1] :: [Int]) ~?= Just (1, [])
    , "Varios elementos" ~: descomponerListaSegura ([1, 2, 3] :: [Int]) ~?= Just (1, [2, 3])
    , "Lista vacía" ~: descomponerListaSegura ([] :: [Int]) ~?= Nothing
    , "Lista de strings" ~: descomponerListaSegura (["a", "b", "c"] :: [String]) ~?= Just ("a", ["b", "c"])
    ]

-------------------------------------------------------------------------------
-- Ejecución Principal
-------------------------------------------------------------------------------

-- Lista principal de todos los tests
allTests :: Test
allTests = TestList
    [ TestLabel "Problema 1: esPalindromo" testPalindromo
    , TestLabel "Problema 2: productoParesRec" testProductoParesRec
    , TestLabel "Problema 3: parsearCondicional" testParsearCondicional
    , TestLabel "Problema 4: sumaAcumuladaCondicional" testSumaCondicional
    , TestLabel "Problema 5: coordenadasImpares" testCoordenadasImpares
    , TestLabel "Problema 6: descomponerListaSegura" testDescomponerListaSegura
    ]

main :: IO Counts
main = runTestTT allTests
