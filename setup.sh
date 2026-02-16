#!/bin/bash
set -e

BASE_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )

# install prerequisite packages
sudo apt-get update
REQUIRED_PACKAGES=(jq chrony unzip)
for pkg in "${REQUIRED_PACKAGES[@]}"; do
    if ! command -v "$pkg" &> /dev/null; then
        sudo apt-get install -y --no-install-recommends "$pkg"
    fi
done

# query configs
INTERFACE=$(cat ${BASE_DIR}/config.json | jq -r '.linuxptp.interface')
PRIORITY=$(cat ${BASE_DIR}/config.json | jq -r '.linuxptp.priority')
ONLINE_INSTALL=$(cat ${BASE_DIR}/config.json | jq -r '.linuxptp.online')
VERSION=$(cat ${BASE_DIR}/config.json | jq -r '.linuxptp.version')

# install linuxptp
LINUXPTP_INSTALL_PATH="/opt/linuxptp"
if [ ! -e "${LINUXPTP_INSTALL_PATH}" ]; then
    if "${ONLINE_INSTALL}"; then
        sudo git clone \
            --single-branch \
            --depth 1 \
            --branch v"${VERSION}" \
            https://github.com/richardcochran/linuxptp.git \
            "${LINUXPTP_INSTALL_PATH}"
    else
        sudo rm -rf "${BASE_DIR}/linuxptp-${VERSION}"
        unzip -q "${BASE_DIR}/v${VERSION}.zip" -d "${BASE_DIR}"
        sudo mv "${BASE_DIR}/linuxptp-${VERSION}" "${LINUXPTP_INSTALL_PATH}"
        sudo rm -rf "${BASE_DIR}/linuxptp-${VERSION}"
    fi
    (sudo make -C "${LINUXPTP_INSTALL_PATH}" -j$(nproc))
fi

# register ptp4l service
sudo cp ${BASE_DIR}/override.cfg "${LINUXPTP_INSTALL_PATH}"/configs/override.cfg
sudo sed -i "s|xxx|${PRIORITY}|g" "${LINUXPTP_INSTALL_PATH}"/configs/override.cfg
sudo cp ${BASE_DIR}/ptp4l.service /etc/systemd/system
sudo sed -i "s|xxx|${INTERFACE}|g" /etc/systemd/system/ptp4l.service

# register phc2sys service
sudo cp ${BASE_DIR}/phc2sys-master.service /etc/systemd/system
sudo sed -i "s|xxx|${INTERFACE}|g" /etc/systemd/system/phc2sys-master.service
sudo cp ${BASE_DIR}/phc2sys-slave.service /etc/systemd/system
sudo sed -i "s|xxx|${INTERFACE}|g" /etc/systemd/system/phc2sys-slave.service

# register synchronizer service
sudo cp ${BASE_DIR}/synchronizer.service /etc/systemd/system
sudo cp ${BASE_DIR}/synchronizer.sh "${LINUXPTP_INSTALL_PATH}"

# register timer utility
sudo mkdir -p "${LINUXPTP_INSTALL_PATH}/bin"
sudo cp ${BASE_DIR}/timer.py "${LINUXPTP_INSTALL_PATH}/bin/timer"
sudo chmod +x "${LINUXPTP_INSTALL_PATH}/bin/timer"

# register services
sudo systemctl daemon-reload

sudo systemctl enable ptp4l.service
sudo systemctl enable phc2sys-master.service
sudo systemctl enable phc2sys-slave.service
sudo systemctl enable synchronizer.service

sudo systemctl stop phc2sys-master.service
sudo systemctl stop phc2sys-slave.service

sudo systemctl restart ptp4l.service
sudo systemctl restart synchronizer.service
