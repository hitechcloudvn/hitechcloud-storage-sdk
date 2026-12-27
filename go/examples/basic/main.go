// Example: credentials come from HITECHCLOUD_TOKEN.
package main

import (
	"context"
	"fmt"
	"log"

	storage "github.com/hitechcloudvn/hitechcloud-storage-sdk/go"
)

func main() {
	client, err := storage.NewClient(storage.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Services.Service(context.Background())
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
