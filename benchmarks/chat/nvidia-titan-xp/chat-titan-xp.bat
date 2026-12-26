@echo off

koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-7B-Instruct-GGUF/qwen2.5-7b-instruct-q4_k_m-00001-of-00002.gguf" --contextsize 4096 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-7B-Instruct-GGUF/qwen2.5-7b-instruct-q4_k_m-00001-of-00002.gguf" --contextsize 8192 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-7B-Instruct-GGUF/qwen2.5-7b-instruct-q4_k_m-00001-of-00002.gguf" --contextsize 16384 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-7B-Instruct-GGUF/qwen2.5-7b-instruct-q4_k_m-00001-of-00002.gguf" --contextsize 32768 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-7B-Instruct-GGUF/qwen2.5-7b-instruct-q4_k_m-00001-of-00002.gguf" --contextsize 65536 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen2.5-7B-Instruct-GGUF/qwen2.5-7b-instruct-q4_k_m-00001-of-00002.gguf" --contextsize 131072 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen3-VL-8B-Instruct-GGUF/Qwen3VL-8B-Instruct-Q4_K_M.gguf" --contextsize 4096 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen3-VL-8B-Instruct-GGUF/Qwen3VL-8B-Instruct-Q4_K_M.gguf" --contextsize 8192 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen3-VL-8B-Instruct-GGUF/Qwen3VL-8B-Instruct-Q4_K_M.gguf" --contextsize 16384 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen3-VL-8B-Instruct-GGUF/Qwen3VL-8B-Instruct-Q4_K_M.gguf" --contextsize 32768 --gpulayers 37 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/Qwen/Qwen3-VL-8B-Instruct-GGUF/Qwen3VL-8B-Instruct-Q4_K_M.gguf" --contextsize 65536 --gpulayers 30 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/Meta-Llama-3.1-8B-Instruct-GGUF/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf" --contextsize 4096 --gpulayers 33 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/Meta-Llama-3.1-8B-Instruct-GGUF/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf" --contextsize 8192 --gpulayers 33 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/Meta-Llama-3.1-8B-Instruct-GGUF/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf" --contextsize 16384 --gpulayers 33 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/Meta-Llama-3.1-8B-Instruct-GGUF/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf" --contextsize 32768 --gpulayers 33 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/Meta-Llama-3.1-8B-Instruct-GGUF/Meta-Llama-3.1-8B-Instruct-Q4_K_M.gguf" --contextsize 65536 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/bartowski/DeepSeek-R1-Distill-Qwen-7B-GGUF/DeepSeek-R1-Distill-Qwen-7B-Q4_K_M.gguf" --contextsize 4096 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/bartowski/DeepSeek-R1-Distill-Qwen-7B-GGUF/DeepSeek-R1-Distill-Qwen-7B-Q4_K_M.gguf" --contextsize 8192 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/bartowski/DeepSeek-R1-Distill-Qwen-7B-GGUF/DeepSeek-R1-Distill-Qwen-7B-Q4_K_M.gguf" --contextsize 16384 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/bartowski/DeepSeek-R1-Distill-Qwen-7B-GGUF/DeepSeek-R1-Distill-Qwen-7B-Q4_K_M.gguf" --contextsize 32768 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/bartowski/DeepSeek-R1-Distill-Qwen-7B-GGUF/DeepSeek-R1-Distill-Qwen-7B-Q4_K_M.gguf" --contextsize 65536 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/bartowski/DeepSeek-R1-Distill-Qwen-7B-GGUF/DeepSeek-R1-Distill-Qwen-7B-Q4_K_M.gguf" --contextsize 131072 --gpulayers 29 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/Qwen3.5-9B-GGUF/Qwen3.5-9B-Q4_K_M.gguf" --contextsize 4096 --gpulayers 33 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/Qwen3.5-9B-GGUF/Qwen3.5-9B-Q4_K_M.gguf" --contextsize 8192 --gpulayers 33 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/Qwen3.5-9B-GGUF/Qwen3.5-9B-Q4_K_M.gguf" --contextsize 16384 --gpulayers 33 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/Qwen3.5-9B-GGUF/Qwen3.5-9B-Q4_K_M.gguf" --contextsize 32768 --gpulayers 33 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/Qwen3.5-9B-GGUF/Qwen3.5-9B-Q4_K_M.gguf" --contextsize 65536 --gpulayers 33 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/Qwen3.5-9B-GGUF/Qwen3.5-9B-Q4_K_M.gguf" --contextsize 131072 --gpulayers 33 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/gemma-4-12B-it-GGUF/gemma-4-12B-it-Q4_K_M.gguf" --contextsize 4096 --gpulayers 49 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/gemma-4-12B-it-GGUF/gemma-4-12B-it-Q4_K_M.gguf" --contextsize 8192 --gpulayers 49 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/gemma-4-12B-it-GGUF/gemma-4-12B-it-Q4_K_M.gguf" --contextsize 16384 --gpulayers 49 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/gemma-4-12B-it-GGUF/gemma-4-12B-it-Q4_K_M.gguf" --contextsize 32768 --gpulayers 49 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/gemma-4-12B-it-GGUF/gemma-4-12B-it-Q4_K_M.gguf" --contextsize 65536 --gpulayers 49 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/gemma-4-12B-it-GGUF/gemma-4-12B-it-Q4_K_M.gguf" --contextsize 131072 --gpulayers 49 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/unsloth/Qwen3-30B-A3B-Instruct-2507-GGUF/Qwen3-30B-A3B-Instruct-2507-Q4_K_M.gguf" --contextsize 4096 --autofit --autofitpadding 0 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/unsloth/Qwen3-30B-A3B-Instruct-2507-GGUF/Qwen3-30B-A3B-Instruct-2507-Q4_K_M.gguf" --contextsize 8192 --autofit --autofitpadding 0 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/unsloth/Qwen3-30B-A3B-Instruct-2507-GGUF/Qwen3-30B-A3B-Instruct-2507-Q4_K_M.gguf" --contextsize 16384 --autofit --autofitpadding 0 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/unsloth/Qwen3-30B-A3B-Instruct-2507-GGUF/Qwen3-30B-A3B-Instruct-2507-Q4_K_M.gguf" --contextsize 32768 --autofit --autofitpadding 0 || exit /b
timeout /t 7
koboldcpp --benchmark "C:/Users/user/Desktop/chat-TITAN Xp.csv" --usecuda --threads 4 --model "C:/model/unsloth/Qwen3-30B-A3B-Instruct-2507-GGUF/Qwen3-30B-A3B-Instruct-2507-Q4_K_M.gguf" --contextsize 65536 --autofit --autofitpadding 0 || exit /b