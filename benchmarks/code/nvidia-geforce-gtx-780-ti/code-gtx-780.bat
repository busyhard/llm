@echo off

koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/code-GTX-780-Ti.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-1.5B-Instruct-GGUF/qwen2.5-coder-1.5b-instruct-q8_0.gguf" --contextsize 2048 --gpulayers 29 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/code-GTX-780-Ti.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-1.5B-Instruct-GGUF/qwen2.5-coder-1.5b-instruct-q8_0.gguf" --contextsize 4096 --gpulayers 29 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/code-GTX-780-Ti.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-1.5B-Instruct-GGUF/qwen2.5-coder-1.5b-instruct-q8_0.gguf" --contextsize 8192 --gpulayers 29 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/code-GTX-780-Ti.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-1.5B-Instruct-GGUF/qwen2.5-coder-1.5b-instruct-q8_0.gguf" --contextsize 16384 --gpulayers 29 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/code-GTX-780-Ti.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-1.5B-Instruct-GGUF/qwen2.5-coder-1.5b-instruct-q8_0.gguf" --contextsize 32768 --gpulayers 25 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/code-GTX-780-Ti.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-1.5B-Instruct-GGUF/qwen2.5-coder-1.5b-instruct-q8_0.gguf" --contextsize 65536 --gpulayers 18 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/code-GTX-780-Ti.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-3B-Instruct-GGUF/qwen2.5-coder-3b-instruct-q4_k_m.gguf" --contextsize 2048 --gpulayers 37 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/code-GTX-780-Ti.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-3B-Instruct-GGUF/qwen2.5-coder-3b-instruct-q4_k_m.gguf" --contextsize 4096 --gpulayers 37 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/code-GTX-780-Ti.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-3B-Instruct-GGUF/qwen2.5-coder-3b-instruct-q4_k_m.gguf" --contextsize 8192 --gpulayers 37 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/code-GTX-780-Ti.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-3B-Instruct-GGUF/qwen2.5-coder-3b-instruct-q4_k_m.gguf" --contextsize 16384 --gpulayers 32 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/code-GTX-780-Ti.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-3B-Instruct-GGUF/qwen2.5-coder-3b-instruct-q4_k_m.gguf" --contextsize 32768 --gpulayers 25 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/code-GTX-780-Ti.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-Coder-7B-Instruct-GGUF/qwen2.5-coder-7b-instruct-q4_k_m.gguf" --contextsize 2048 --gpulayers 11 || exit /b