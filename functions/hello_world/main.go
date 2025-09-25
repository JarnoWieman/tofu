package main

import (
	"context"
	"encoding/json"

	"github.com/aws/aws-lambda-go/lambda"
)

type APIGatewayProxyResponse struct {
	StatusCode int               `json:"statusCode"`
	Headers    map[string]string `json:"headers,omitempty"`
	Body       string            `json:"body"`
}

type Message struct {
	Message string `json:"message"`
}

func HandleRequest(ctx context.Context) (APIGatewayProxyResponse, error) {
	msg := Message{Message: "Hello, world!"}
	body, err := json.Marshal(msg)
	if err != nil {
		return APIGatewayProxyResponse{StatusCode: 500}, err
	}
	return APIGatewayProxyResponse{
		StatusCode: 200,
		Headers:    map[string]string{"Content-Type": "application/json"},
		Body:       string(body),
	}, nil
}

func main() {
	lambda.Start(HandleRequest)
}
