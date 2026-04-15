#!/bin/bash

# Get Kirkland weather summary
weather=$(curl -s 'https://wttr.in/Kirkland?format=3')

echo "$weather"