# Mahanth Yalla

Machine Learning Engineer · M.Tech (AI), IISc Bengaluru

[mahanthyalla.in](https://mahanthyalla.in/) · [LinkedIn](https://www.linkedin.com/in/mahanth-maha) · [GitHub](https://github.com/Mahanth-Maha) · [Hugging Face](https://huggingface.co/myalla) · [CV PDF](https://mahanthyalla.in/resume/Mahanth_Yalla_MLE_MTechAI_IISc_CV_Public.pdf)

### Experience

**Cerebras Systems**, Member of Technical Staff – I (Applied ML) | Bengaluru _Aug 2026 – Present_

- Brought up **LLM evaluation** in our **EvalScope** harness: reviewed ~50 eval papers, proposed 8 **benchmarks for LLMs**, added **agentic**, **tool-calling**, **multimodal** and **speech** benchmarks (BFCL, τ-bench, BrowseComp, Toolathlon, OmniDocBench, HLE, ScreenSpot-Pro, LibriSpeech), with **LLM-as-judge** scorers where needed and **licence checks** for every benchmark.
- Built **numerical-parity checks** (token-level **KL divergence** and regression suites) comparing Cerebras endpoints with **GPU references** served by **vLLM** and **SGLang** before launches, so that model quality on Cerebras hardware matches GPU runs.
- Made the parity checks work for **vision-language models** by fixing image-input replay across vLLM, SGLang and Cerebras endpoints, fixed a NaN bug in KL scoring, and used repeated sampling to separate benchmark noise from real quality drops.
- Moved our evaluation fork from hand-porting benchmarks to tracking upstream: merged **800+ upstream commits** (+510K, −40K lines), resolved **53 merge conflicts** and validated the merged fork with ~**3,000 GPU-hours** of regression runs.

**Nutanix Technologies**, Member of Technical Staff – Intern (AI) | Bengaluru _May 2025 – Jul 2025_

- Benchmarked, profiled and tuned **LLM inference schedulers** (**AIBrix**, **llm-d**, **NVIDIA Dynamo**) on **vLLM** with **Kubernetes** and **Docker**, measuring throughput, latency, resource utilisation and load imbalance across pods in a cluster.
- Designed a **profile-based smart routing framework** for multi-model **inference clusters**, with adaptive scorer activation, triggers driven by live metrics and automatic fallbacks, to improve throughput and **SLO adherence**; wrote an internal paper.
- Won the **Nutanix Intern Hackathon 2025** with an **agentic AI assistant** (**RAG**, **MCP** tools) for client support and on-call work.

**FactSet Systems**, Software Engineer – I _Jun 2023 – Jul 2023_

- Maintained low-latency **C++** services in the real-time **news alert pipeline**; refactored legacy modules to use **smart pointers**.

**FactSet Systems**, Software Engineer – Intern _Jan 2023 – May 2023_

- Migrated a legacy desktop research-evaluation tool to a **Vue.js** web app with asynchronous data loading and modular components.

**IIIT Hyderabad**, Data Analyst – Intern (IndicWiki project) _Mar 2022 – May 2022_

- Built and ran Python **data and NLP pipelines** that generated **12,500** Telugu Wikipedia articles on birds and **4,500** on Padma awardees (targets 10,000 and 2,500) from Wikidata, with schema checks, de-duplication and entity normalisation.

### Education

**Indian Institute of Science (IISc)**, M.Tech in Artificial Intelligence | Bengaluru — CGPA 8.6/10 (Distinction) _2024 – 2026_

**JNTUA College of Engineering**, B.Tech in Computer Science | Ananthapuramu — CGPA 8.5/10 _2019 – 2023_

**Courses:** ML | DLCV (A+) | NLP | GenAI & Agentic AI | Linear Algebra | Stochastic Models | Optimization | Game Theory

### Projects

**LLM Pre-Training from Scratch (myT-LLM)** [[Code](https://github.com/Mahanth-Maha/myt-LLM) | [Report](https://mahanthyalla.in/myt-LLM/paper/myT_LLM_Technical_Report.pdf) | [Model](https://huggingface.co/collections/myalla/myt-llm-6b1cd9826175265f252ca3e7)] — Personal Project _Jan 2025 – Dec 2026_

- Built a decoder-only Transformer **pre-training framework** from scratch in **PyTorch** and pre-trained **35+ models from 15M to 1B parameters** (**FlashAttention**, **GQA**, **RoPE**, **RMSNorm**, **SwiGLU**, KV cache), chosen with **55 ablations**.
- Trained on **AMD MI300X** GPUs in **bf16** for ~**450 GPU-hours** (10.3B tokens per 390M run at ~83K tokens/s with torch.compile and gradient accumulation) and released **8 models** on **Hugging Face** with a 6-page technical report and model cards.
- **Benchmarked** all checkpoints zero-shot with lm-evaluation-harness against 12 open models: the 392M model reached a **43.3%** 5-task average, ahead of **Cerebras-GPT-590M** (42.0%) and token-matched **Pythia-410M** (40.4%) on the same harness.
- Traced broken-looking samples and a high validation loss to **KV-cache decoding bugs** (wrong causal mask for single-token queries, missing prompt prefill) and a 2.6K-token off-domain validation split; fixed all three and **unit-tested** the fixes.

**LASER: Zero-Shot Unlearning in ViTs** [[Paper](https://mahanthyalla.in/Unlearn/laser.pdf)] (under Prof. R. Venkatesh Babu) — M.Tech Thesis _Feb 2025 – May 2026_

- Proposed **LASER** (Layer-Aware Selective Erasure via Residual editing), a **zero-shot**, **data-free** method that erases a whole class from a trained ViT with **low-rank (LoRA) residual edits**, without access to any training, forget or retain data.
- Made it **layer-aware**: scored candidate layers by forget accuracy, retain accuracy and **membership-inference (MIA)** AUC, then searched for the best set of up to 3 layers; a single-layer edit erases a class in 32 min (560× faster than retraining).
- Drove **forget accuracy to 0%** on ImageNet-1k with ViT-B/16 at only a **0.19 pp** retain-accuracy drop, in a median 2.2 h per deletion on one GPU, **136× faster** than retraining (105–171× across classes), with a mean MIA AUC of 0.30.
- Worked unchanged on 6 ViT/DeiT models (6M–307M params); matched data-dependent methods (SCRUB, SalUn) on retain accuracy while running **60–140×** faster. *(NeurIPS 2026 submission, withdrawn)*

**ReflectLM-1.5B: Tool-Calling Small LLM** [[Code](https://github.com/Mahanth-Maha/ReflectLM) | [Model](https://huggingface.co/myalla/ReflectLM-1.5B)] — Personal Project _Jul 2026 – Dec 2026_

- Fine-tuned **Qwen2.5-1.5B-Instruct** into a **tool-calling** base for **agentic AI**, using a **214K-example SFT** mix: synthetic dialogues from a Qwen2.5-14B teacher on **4 GPUs with vLLM**, APIGen calls with reasoning traces and no-tool negatives.
- **Benchmarked** it against the stock model: **BFCL** non-live AST rose from 83.9 to **87.4** (**22% fewer errors**, 26% fewer on parallel calls) and NexusRaven exact call match from 50.3 to 53.1; released the model and its benchmark results on **Hugging Face**.
- Building a **ReAct-style agent** on the fine-tuned model with an OpenAI-compatible API and real tools (weather, geocoding, Wikipedia, arXiv), one tool call per turn with private reasoning; multi-agent and RAG versions are planned next.

**LoRA Fine-Tuning of Qwen2.5-7B for Python Code Generation** [[Code](https://github.com/Mahanth-Maha/GenAI) | [Report](https://mahanthyalla.in/GenAI/notebooks/results/LoRA_Python_code_FT_Report.pdf)] — Personal Project _Sep 2025 – Oct 2025_

- Fine-tuned **Qwen2.5-7B** for Python code generation with **PEFT LoRA**, using **QLoRA (NF4)** for memory-bound runs, and swept 50+ rank and alpha configurations scored on code similarity and **execution success** of the generated programs.
- Best configuration was r=8, α=16, with **90% execution success** and 30.9 BLEU on held-out Python tasks.

**Image Captioning with Vision Transformers from Scratch** [[Code](https://github.com/Mahanth-Maha/image-captioning-ViT-GPT)] — Personal Project _Aug 2025 – Oct 2025_

- Built ViT, DeiT, Swin and PVT encoders with a GPT-style decoder from scratch (SwiGLU, FlashAttention, RMSNorm, RoPE), and trained them on MS-COCO captions with **multi-GPU PyTorch DDP**, gradient accumulation and gradient checkpointing.

**Zero-Shot Class Unlearning in CNNs** [[Code](https://github.com/Mahanth-Maha/ZeroShotUnlearning) | [Report](https://mahanthyalla.in/ZeroShotUnlearning/WhitePaper_ZeroShotUnlearning.pdf)] — Course Project _Feb 2025 – May 2025_

- Removed chosen classes from trained CNNs (LeNet-5 up to ResNet-50, MNIST up to ImageNet) without the original data, using **class impressions** and a tail-layer differential loss: 0% forget accuracy with little impact on the other classes.

### Technical Skills

- **Languages & tools:** Python, C++, C, SQL, Bash, Linux, Git, Docker, Kubernetes (K8s), WandB, LaTeX
- **Libraries:** NumPy, pandas, scikit-learn, NLTK, OpenCV, PyTorch, Hugging Face (transformers, datasets), PEFT, TRL
- **Machine learning:** Linear and logistic regression, SVM, decision trees, bagging and boosting, k-NN, naive Bayes, k-means
- **Deep learning:** CNNs, Transformers, ViT, attention variants, backpropagation and autograd, scaling laws
- **Training:** SFT, GRPO, distributed data parallel (DDP), mixed precision, optimizers (SGD, Adam, AdamW), model compression
- **Inference:** LLM inference optimization, vLLM, SGLang, batching, KV caching, throughput and latency profiling
- **Agentic AI:** Tool use, ReAct agents, MCP, RAG, LangChain, embeddings, FAISS, synthetic data generation
- **Platforms:** NVIDIA (CUDA) and AMD (ROCm) GPUs, Cerebras inference endpoints, Databricks (Delta Lake)

### Implemented From Scratch

- **Deep learning:** Autograd [[Code](https://github.com/Mahanth-Maha/DeepLearn/tree/main/auto_gradient)]; attention (causal, cross, MHA, GQA), RoPE, RMSNorm, SwiGLU, LoRA
- **Models:** MLP and CNN in NumPy [[Code](https://github.com/Mahanth-Maha/DeepLearn/tree/main/Models_for_images)]; Transformer LMs, ViT, Swin, DeiT
- **Optimisers & ML:** SGD, RMSprop, Adam, AdamW; linear and logistic regression, SVM, K-means [[Code](https://github.com/Mahanth-Maha/BasicML/tree/main/MahaML)]

### Achievements

- **All India Rank 24** in GATE CSE 2024 (99.98 percentile) and **AIR 186** in GATE CSE 2023; **AIR 724** in GATE DA 2024.
- **AMD AI Premier League 2025** [[Code](https://github.com/Mahanth-Maha/AMD-AI-Hackathon)] (team of 3): fine-tuned Qwen3-4B question and answer agents with **LoRA SFT** and **GRPO** on ~1.4K synthetic logic puzzles, with rewards for answer format and correctness, for a head-to-head arena.
- **Databricks Hackathon 2026** [[Code](https://github.com/Mahanth-Maha/DataBricks_Hackathon_2K26)]: built Nyaya Deepam, a multilingual legal assistant for Indian criminal law.
- M.Tech (AI) with **Distinction** (CGPA 8.6/10) from IISc Bengaluru and an **A+** in Deep Learning for Computer Vision (DLCV).
