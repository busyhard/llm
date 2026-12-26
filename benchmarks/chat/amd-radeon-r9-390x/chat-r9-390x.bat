@echo off

koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --contextsize 4096 --gpulayers 35 --noflashattention || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --contextsize 8192 --gpulayers 35 --noflashattention || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --contextsize 16384 --gpulayers 35 --noflashattention || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --contextsize 32768 --gpulayers 35 --noflashattention || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --contextsize 65536 --gpulayers 35 --noflashattention || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --contextsize 131072 --gpulayers 33 --noflashattention || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-4-E4B-it-GGUF/gemma-4-E4B-it-Q4_K_M.gguf" --contextsize 4096 --gpulayers 43 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-4-E4B-it-GGUF/gemma-4-E4B-it-Q4_K_M.gguf" --contextsize 8192 --gpulayers 43 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-4-E4B-it-GGUF/gemma-4-E4B-it-Q4_K_M.gguf" --contextsize 16384 --gpulayers 43 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/gemma-4-E4B-it-GGUF/gemma-4-E4B-it-Q4_K_M.gguf" --contextsize 32768 --batchsize 256 --gpulayers 43 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-7B-Instruct-GGUF/qwen2.5-7b-instruct-q4_k_m-00001-of-00002.gguf" --contextsize 4096 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-7B-Instruct-GGUF/qwen2.5-7b-instruct-q4_k_m-00001-of-00002.gguf" --contextsize 8192 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-7B-Instruct-GGUF/qwen2.5-7b-instruct-q4_k_m-00001-of-00002.gguf" --contextsize 16384 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-7B-Instruct-GGUF/qwen2.5-7b-instruct-q4_k_m-00001-of-00002.gguf" --contextsize 32768 --batchsize 256 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen2.5-7B-Instruct-GGUF/qwen2.5-7b-instruct-q4_k_m-00001-of-00002.gguf" --contextsize 65536 --batchsize 256 --gpulayers 26 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/Qwen3-4B-Instruct-2507-GGUF/Qwen3-4B-Instruct-2507-Q4_K_M.gguf" --contextsize 4096 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/Qwen3-4B-Instruct-2507-GGUF/Qwen3-4B-Instruct-2507-Q4_K_M.gguf" --contextsize 8192 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/Qwen3-4B-Instruct-2507-GGUF/Qwen3-4B-Instruct-2507-Q4_K_M.gguf" --contextsize 16384 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/Qwen3-4B-Instruct-2507-GGUF/Qwen3-4B-Instruct-2507-Q4_K_M.gguf" --contextsize 32768 --batchsize 256 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen3-VL-8B-Instruct-GGUF/Qwen3VL-8B-Instruct-Q4_K_M.gguf" --contextsize 4096 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen3-VL-8B-Instruct-GGUF/Qwen3VL-8B-Instruct-Q4_K_M.gguf" --contextsize 8192 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen3-VL-8B-Instruct-GGUF/Qwen3VL-8B-Instruct-Q4_K_M.gguf" --contextsize 16384 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/Qwen/Qwen3-VL-8B-Instruct-GGUF/Qwen3VL-8B-Instruct-Q4_K_M.gguf" --contextsize 32768 --batchsize 256 --gpulayers 28 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/Meta-Llama-3.1-8B-Instruct-GGUF/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf" --contextsize 4096 --gpulayers 33 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/Meta-Llama-3.1-8B-Instruct-GGUF/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf" --contextsize 8192 --gpulayers 33 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/Meta-Llama-3.1-8B-Instruct-GGUF/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf" --contextsize 16384 --gpulayers 32 || exit /b
timeout /t 7
koboldcpp-nocuda --benchmark "C:/Users/user/Desktop/chat-R9-390X.csv" --usevulkan --threads 4 --model "C:/model/lmstudio-community/Meta-Llama-3.1-8B-Instruct-GGUF/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf" --contextsize 32768 --batchsize 256 --gpulayers 28 || exit /b