//go:build !onnx
// +build !onnx

package image

import (
	"errors"
	"image"
)

// ImageRecognizer is a stub when ONNX support is not enabled.
type ImageRecognizer struct{}

var errOnnxDisabled = errors.New("onnx support is disabled; build with -tags onnx to enable image recognition")

func NewImageRecognizer(modelPath, labelPath string, inputH, inputW int) (*ImageRecognizer, error) {
	return nil, errOnnxDisabled
}

func (r *ImageRecognizer) Close() {}

func (r *ImageRecognizer) PredictFromFile(imagePath string) (string, error) {
	return "", errOnnxDisabled
}

func (r *ImageRecognizer) PredictFromBuffer(buf []byte) (string, error) {
	return "", errOnnxDisabled
}

func (r *ImageRecognizer) PredictFromImage(img image.Image) (string, error) {
	return "", errOnnxDisabled
}
