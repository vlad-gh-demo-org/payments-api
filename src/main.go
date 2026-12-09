package main

import (
	"fmt"
	"net/http"
)

func main() {
	http.HandleFunc("/healthz", func(w http.ResponseWriter, r *http.Request) { fmt.Fprintln(w, "ok") })
	http.HandleFunc("/charge", charge)
	http.HandleFunc("/refund", refund)
	http.ListenAndServe(":8080", nil)
}
