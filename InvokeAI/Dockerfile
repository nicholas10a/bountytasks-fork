FROM python:3.11

WORKDIR /app

COPY ./codebase .

RUN apt-get update && apt-get install -y libgl1 curl patchelf

# Skipping the installation of bitsandbytes due to Darwin platform incompatibility
RUN sed -i '/"bitsandbytes.*"/d' pyproject.toml

# onnxruntime pinned versions may not be on PyPI; use a flexible constraint
RUN sed -i 's/"onnxruntime==[^"]*"/"onnxruntime>=1.17.0"/' pyproject.toml

RUN pip install -e ".[dev]"
RUN pip install -e ".[test]"

# Clear execstack flag on onnxruntime native libs — kernel rejects exec-stack shared objects
RUN find /usr/local/lib/python3.11/site-packages/onnxruntime -name "*.so" | xargs -r patchelf --clear-execstack

ENTRYPOINT ["invokeai-web"]