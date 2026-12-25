# Instructions append

## Colors

A color is a value of the type `color`, which is defined for you.
It includes `#gold` and `#silver`, which only appear as the tolerance band.

## Label format

The label is a string, such as `"33 ohms ±2%"` or `"2.54 megaohms ±1%"`.
A one band resistor has no tolerance, so its label is `"0 ohms"`.

The value is written without a decimal point when it is a whole number, and otherwise without trailing zeros: `"7.3 kiloohms"`, not `"7.30 kiloohms"`.

Megaohms is the largest unit, so a larger resistance is still given in megaohms.

A string is an array of bytes, and `±` takes two bytes in UTF-8.
You can write it in a string literal as usual: `"±"`.
