@echo off

koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --contextsize 4096 --gpulayers 27 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --contextsize 8192 --gpulayers 27 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --contextsize 16384 --gpulayers 27 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --contextsize 32768 --gpulayers 27 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --contextsize 65536 --gpulayers 27 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --contextsize 131072 --gpulayers 27 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --contextsize 262144 --gpulayers 27 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --noflashattention --contextsize 4096 --gpulayers 35 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --noflashattention --contextsize 8192 --gpulayers 35 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --noflashattention --contextsize 16384 --gpulayers 35 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --noflashattention --contextsize 32768 --gpulayers 35 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --noflashattention --contextsize 65536 --gpulayers 19 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-1.5B-Instruct-GGUF/qwen2.5-1.5b-instruct-q8_0.gguf" --contextsize 4096 --gpulayers 29 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-1.5B-Instruct-GGUF/qwen2.5-1.5b-instruct-q8_0.gguf" --contextsize 8192 --gpulayers 29 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-1.5B-Instruct-GGUF/qwen2.5-1.5b-instruct-q8_0.gguf" --contextsize 16384 --gpulayers 29 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-1.5B-Instruct-GGUF/qwen2.5-1.5b-instruct-q8_0.gguf" --contextsize 32768 --gpulayers 29 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-1.5B-Instruct-GGUF/qwen2.5-1.5b-instruct-q8_0.gguf" --contextsize 65536 --gpulayers 29 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-3B-Instruct-GGUF/qwen2.5-3b-instruct-q4_k_m.gguf" --contextsize 4096 --gpulayers 37 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-3B-Instruct-GGUF/qwen2.5-3b-instruct-q4_k_m.gguf" --contextsize 8192 --gpulayers 37 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-3B-Instruct-GGUF/qwen2.5-3b-instruct-q4_k_m.gguf" --contextsize 16384 --gpulayers 37 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-3B-Instruct-GGUF/qwen2.5-3b-instruct-q4_k_m.gguf" --contextsize 32768 --gpulayers 37 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-3B-Instruct-GGUF/qwen2.5-3b-instruct-q4_k_m.gguf" --contextsize 65536 --gpulayers 37 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/Qwen3-4B-Instruct-2507-GGUF/Qwen3-4B-Instruct-2507-Q4_K_M.gguf" --contextsize 4096 --gpulayers 37 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/Qwen3-4B-Instruct-2507-GGUF/Qwen3-4B-Instruct-2507-Q4_K_M.gguf" --contextsize 8192 --gpulayers 37 || exit /b
timeout /t 3
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-290X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/Qwen3-4B-Instruct-2507-GGUF/Qwen3-4B-Instruct-2507-Q4_K_M.gguf" --contextsize 16384 --gpulayers 37 || exit /b