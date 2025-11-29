FROM ubuntu:22.04 

# Define the version of Python to install as an argument
ARG PYVER="3.11"

# prevent timezone prompt for python install
# https://en.wikipedia.org/wiki/List_of_tz_database_time_zones
ENV TZ=US/Eastern \
    DEBIAN_FRONTEND=noninteractive

# Update the apt repo
RUN apt update

# Install Python dependencies, Python and python package manager (pip)
RUN apt-get install -y software-properties-common && \
    add-apt-repository -y ppa:deadsnakes/ppa && \
    apt-get install -y python$PYVER \
    python3-pip 

#SET PYVER as default python interpereter
RUN update-alternatives --install /usr/bin/python3 python /usr/bin/python$PYVER 1
RUN update-alternatives --set python /usr/bin/python$PYVER

# Upgrade packages to the latest version
RUN apt-get -y upgrade && \
    pip install --upgrade pip


# Install AI and ML tools
RUN apt-get install -y gcc python$PYVER-dev && \
    pip install numpy \
    matplotlib \
    pandas \
    tensorflow \
    scikit-learn \
    jupyterlab \
    notebook

RUN pip3 install torch torchvision --index-url https://download.pytorch.org/whl/cpu
