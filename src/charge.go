package main

import (
	"fmt"
	"net/http"
)

func charge(w http.ResponseWriter, r *http.Request) { fmt.Fprintln(w, "charged") }
