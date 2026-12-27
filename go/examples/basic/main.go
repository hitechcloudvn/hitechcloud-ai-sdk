// Example: credentials come from HITECHCLOUD_AI_KEY.
package main

import (
	"context"
	"fmt"
	"log"

	ai "github.com/hitechcloudvn/hitechcloud-ai-sdk/go"
)

func main() {
	client, err := ai.NewClient(ai.Options{})
	if err != nil {
		log.Fatal(err)
	}
	result, err := client.Models.ListModels(context.Background(), nil)
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println(result)
}
