@echo off

koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-gemma-3-1b.csv" --usecuda --contextsize 4096 --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --gpulayers 27
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-gemma-3-1b.csv" --usecuda --contextsize 8192 --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --gpulayers 27
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-gemma-3-1b.csv" --usecuda --contextsize 16384 --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --gpulayers 27
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-gemma-3-1b.csv" --usecuda --contextsize 32768 --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --gpulayers 27
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-gemma-3-1b.csv" --usecuda --contextsize 65536 --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --gpulayers 27
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-gemma-3-1b.csv" --usecuda --contextsize 131072 --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --gpulayers 27
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-gemma-3-1b.csv" --usecuda --contextsize 262144 --threads 4 --model "C:/model/ggml-org/gemma-3-1b-it-GGUF/gemma-3-1b-it-Q8_0.gguf" --gpulayers 24
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-gemma-3-4b.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --contextsize 4096 --gpulayers 22
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-gemma-3-4b.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --contextsize 8192 --gpulayers 21
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-gemma-3-4b.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --contextsize 16384 --gpulayers 20
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-gemma-3-4b.csv" --usecuda --threads 4 --model "C:/model/lmstudio-community/gemma-3-4b-it-GGUF/gemma-3-4b-it-Q4_K_M.gguf" --contextsize 34768 --gpulayers 17
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-qwen2.5-1.5b.csv" --usecuda --contextsize 4096 --threads 4 --model "C:/model/Qwen/Qwen2.5-1.5B-Instruct-GGUF/qwen2.5-1.5b-instruct-q8_0.gguf" --gpulayers 29 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-qwen2.5-1.5b.csv" --usecuda --contextsize 8192 --threads 4 --model "C:/model/Qwen/Qwen2.5-1.5B-Instruct-GGUF/qwen2.5-1.5b-instruct-q8_0.gguf" --gpulayers 29 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-qwen2.5-1.5b.csv" --usecuda --contextsize 16384 --threads 4 --model "C:/model/Qwen/Qwen2.5-1.5B-Instruct-GGUF/qwen2.5-1.5b-instruct-q8_0.gguf" --gpulayers 29 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-qwen2.5-1.5b.csv" --usecuda --contextsize 32768 --threads 4 --model "C:/model/Qwen/Qwen2.5-1.5B-Instruct-GGUF/qwen2.5-1.5b-instruct-q8_0.gguf" --gpulayers 25 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-qwen2.5-1.5b.csv" --usecuda --contextsize 65536 --threads 4 --model "C:/model/Qwen/Qwen2.5-1.5B-Instruct-GGUF/qwen2.5-1.5b-instruct-q8_0.gguf" --gpulayers 18 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-qwen2.5-3b.csv" --usecuda --contextsize 4096 --threads 4 --model "C:/model/Qwen/Qwen2.5-3B-Instruct-GGUF/qwen2.5-3b-instruct-q4_k_m.gguf" --gpulayers 37 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-qwen2.5-3b.csv" --usecuda --contextsize 8192 --threads 4 --model "C:/model/Qwen/Qwen2.5-3B-Instruct-GGUF/qwen2.5-3b-instruct-q4_k_m.gguf" --gpulayers 37 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-qwen2.5-3b.csv" --usecuda --contextsize 16384 --threads 4 --model "C:/model/Qwen/Qwen2.5-3B-Instruct-GGUF/qwen2.5-3b-instruct-q4_k_m.gguf" --gpulayers 32 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-qwen2.5-3b.csv" --usecuda --contextsize 32768 --threads 4 --model "C:/model/Qwen/Qwen2.5-3B-Instruct-GGUF/qwen2.5-3b-instruct-q4_k_m.gguf" --gpulayers 25 || exit /b
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-qwen3-4b.csv" --usecuda --contextsize 4096 --threads 4 --model "C:/model/lmstudio-community/Qwen3-4B-Instruct-2507-GGUF/Qwen3-4B-Instruct-2507-Q4_K_M.gguf" --gpulayers 25
timeout /t 3
koboldcpp-oldpc --benchmark "C:/Users/user/Desktop/GTX-780-Ti-qwen3-4b.csv" --usecuda --contextsize 8192 --threads 4 --model "C:/model/lmstudio-community/Qwen3-4B-Instruct-2507-GGUF/Qwen3-4B-Instruct-2507-Q4_K_M.gguf" --gpulayers 21