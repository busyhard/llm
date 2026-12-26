@echo off

koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-HD-7870.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-1.5B-Instruct-GGUF/qwen2.5-coder-1.5b-instruct-q8_0.gguf" --contextsize 2048 --gpulayers 26 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-HD-7870.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-1.5B-Instruct-GGUF/qwen2.5-coder-1.5b-instruct-q8_0.gguf" --contextsize 4096 --gpulayers 25 || exit /b
