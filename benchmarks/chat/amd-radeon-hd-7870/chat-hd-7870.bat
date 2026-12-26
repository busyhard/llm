@echo off

koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-HD-7870.csv" --usevulkan --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --contextsize 4096 --gpulayers 27 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-HD-7870.csv" --usevulkan --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --contextsize 8192 --gpulayers 27 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-HD-7870.csv" --usevulkan --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --contextsize 16384 --gpulayers 27 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-HD-7870.csv" --usevulkan --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --contextsize 32768 --gpulayers 27 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-HD-7870.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-1.5B-Instruct-GGUF/qwen2.5-1.5b-instruct-q8_0.gguf" --contextsize 4096 --gpulayers 25 || exit /b