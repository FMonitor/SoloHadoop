FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

RUN sed -i 's@//.*archive.ubuntu.com@//mirrors.tuna.tsinghua.edu.cn@g' /etc/apt/sources.list && \
    sed -i 's@//.*security.ubuntu.com@//mirrors.tuna.tsinghua.edu.cn@g' /etc/apt/sources.list

# 只安装必要的基础包
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        ssh python3 python3-pip curl sshpass && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# 使用 pip 安装 Ansible（避免 PPA 和 dbus 问题）
RUN pip3 install -i https://pypi.tuna.tsinghua.edu.cn/simple ansible

RUN curl -L https://files.pythonhosted.org/packages/source/m/mitogen/mitogen-0.3.27.tar.gz \
    -o /tmp/mitogen-0.3.27.tar.gz && \
    mkdir -p /opt/mitogen && \
    tar -zxf /tmp/mitogen-0.3.27.tar.gz -C /opt/mitogen --strip-components=1 && \
    rm /tmp/mitogen-0.3.27.tar.gz

RUN export ANSIBLE_LOG_PATH=/ansible/logs/ansible.log

WORKDIR /ansible

CMD ["/bin/bash"]