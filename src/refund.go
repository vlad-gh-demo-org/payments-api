package main

import (
	"fmt"
	"net/http"
)

func refund(w http.ResponseWriter, r *http.Request) { fmt.Fprintln(w, "refunded") }
