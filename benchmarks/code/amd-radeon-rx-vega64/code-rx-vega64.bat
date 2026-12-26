@echo off

koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-3B-Instruct-GGUF/qwen2.5-coder-3b-instruct-q4_k_m.gguf" --contextsize 2048 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-3B-Instruct-GGUF/qwen2.5-coder-3b-instruct-q4_k_m.gguf" --contextsize 4096 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-3B-Instruct-GGUF/qwen2.5-coder-3b-instruct-q4_k_m.gguf" --contextsize 8192 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-3B-Instruct-GGUF/qwen2.5-coder-3b-instruct-q4_k_m.gguf" --contextsize 16384 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-3B-Instruct-GGUF/qwen2.5-coder-3b-instruct-q4_k_m.gguf" --contextsize 32768 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-3B-Instruct-GGUF/qwen2.5-coder-3b-instruct-q4_k_m.gguf" --contextsize 65536 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-3B-Instruct-GGUF/qwen2.5-coder-3b-instruct-q4_k_m.gguf" --contextsize 131072 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-7B-Instruct-GGUF/qwen2.5-coder-7b-instruct-q4_k_m.gguf" --contextsize 2048 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-7B-Instruct-GGUF/qwen2.5-coder-7b-instruct-q4_k_m.gguf" --contextsize 4096 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-7B-Instruct-GGUF/qwen2.5-coder-7b-instruct-q4_k_m.gguf" --contextsize 8192 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-7B-Instruct-GGUF/qwen2.5-coder-7b-instruct-q4_k_m.gguf" --contextsize 16384 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-7B-Instruct-GGUF/qwen2.5-coder-7b-instruct-q4_k_m.gguf" --contextsize 32768 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/code-RX-Vega64.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-7B-Instruct-GGUF/qwen2.5-coder-7b-instruct-q4_k_m.gguf" --contextsize 65536 --gpulayers 29 || exit /b