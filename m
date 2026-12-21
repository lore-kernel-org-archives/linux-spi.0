Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797878646;
	b=pIs8LM4KB++Oc0PXEKXmG8Zyh0tI7P8FJzUGhspDZRCLZxr0OPH/l09GJvZ/VByNwc5B
	 PIa/VmS4TBoqJBmjFt9cQnrz5xx7MFsNvx129t/7p7gewR+84BRx2C4kIiQt0mjgKAqjU
	 29WKYCPViMaz9vTHW9sYfdjMuh9QrI5m07wnr2cnLmqoiVEKaaNrnPvURr/po7veqlZ7p
	 UVQNZw40215kaNfckrG2bF1dmPjsGm0t63G4Qw5y2bRAb6ARpauKxNrcQoV1XuAvIixpN
	 OmUbbThgKHkmNaWpyaO6a6IHLNSjF9LwhXYDASVBArtutbisvQhqIZxsFN4t4TlUpaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797878646;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=HcyCHPk6S5BFO4QKaKrOiyKXccfy81hum0tK6oiDZSQ=;
	b=qI7WAIto/VF2M+3/DH6CEDFdW+E3aNIglmJFtWj6HXx2/Tl9GG57K6Ry9QAm45aI35/m
	 JRmAQcfFRUbvdqo77l6cZIpGY7qqCCTVA5hPzYNk6SJ37ss2PBT7uk+udSsHzgfg0Q1Yi
	 wpO/TlRhgsGQTP1yUzXE7pD2Wdoqvuy02GgsLYgD5VkeZ7iAs1Cy+jm/FZkvgGuJTSkP+
	 0R1OjuQgAjMA8MdjdCA2ru4n+FfQ8U601Uzey6d7dojkTY7xudlqH8DvoVIp4/cQTqGUl
	 umN3C0DcrlWNAjWci5ETzspuMpJp7prBei8ojVarayNJo5UJEn84P9qMeHJmkd8UQ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDWtyngH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50373606B9A0;
	Mon, 21 Dec 2026 18:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gDWtyngH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13BB61F000DB;
	Mon, 21 Dec 2026 18:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797878646;
	bh=HcyCHPk6S5BFO4QKaKrOiyKXccfy81hum0tK6oiDZSQ=;
	h=From:To:Cc:Subject:Date;
	b=gDWtyngHrQpvs0k0Jb15te8WRx0NC3wgneGAequqMRJuP7K0qTt2bOCblXJ6tn9ir
	 /j7gbX/yb8T9+ON+RRWcq89f6kO/GLgkE+fnDQZau5ta/6/SLiXm8x+d/CZgPyECMy
	 mihIEbu2SnhPP/kb9pCIy1Cf5Ekxkao5+l59ACSZPCdiwvgwCCiUJqr/2bhcCJ8gQ6
	 xYxN6i2LdNf+gTRmfvOIPyuP03TaLYlRFkYDrIrGzUeXE+UV5f1n0d4Xr/U1aTMzZv
	 LTxZodpsIpOcjNCACB4WD56ZZAeQF3MxMA5qFgFrjCiCV1t4N+bCW7mecEpb2ibiEQ
	 f9jcwmEENtMiA==
From: Mark Brown <broonie@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-spi@vger.kernel.org
Subject: [GIT PULL] spi: Updates for v7.5
Message-Id: <179787839883.827219.15788104693173761031.b4-pr@b4>
Date: Mon, 21 Dec 2026 18:39:58 +0000
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=23864; i=broonie@kernel.org;
 h=from:subject:message-id; bh=x7+WslrNdKxoR+bendCTrgfk8wyFXuENKVRoXza/LFM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLI1i4sl1px6q/3S38z/Lnc254/F8hvE7sapCr9PEPK7u
 2BjgmFxRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACay4icjw7Oc935aLztFjUvD
 gldIHWCyza94khRgey3MIcFeM/D8bIZ/JibxsjXW+ezvnZa56WSZTdd+VMfU5uKXzH0h+ER/5ho
 +AA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

The following changes since commit d59338d3f934033afa4c1ef9c28041eedae7aceb:

  spi: virtio: fix DMA alignment (2026-12-11 17:46:01 +0000)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git tags/spi-v7.5

for you to fetch changes up to 42f59c83800974d389e333da97c3254ccedef4f2:

  spi: Do not take board_lock under add_lock in spi_unregister_controller() (2026-12-17 13:00:36 +0000)

----------------------------------------------------------------
spi: Updates for v7.5

We have a few new framework features here, the biggest one being support
for using spi-mem devices to dump data to during a panic, and several
drivers got some substantial development work.  There's also a
collection of new devices supported, and of course the now standard pile
of minor bugfixes and cleanups.

 - Support for writing to spi-mem devices during panic, for crash dumps,
   along with enablement for the CAdence and Rockchip drivers.
 - Support for DTR transfers via spidev.
 - Support for DQS mode in spi-mem.
 - Support for DDR mode on DesignWare devices.
 - Substantial performance work on the Tegra driver.
 - Support for Airoha AN7589, Ambarella CV75, Loongson LS2K0300,
   MediaTek MT8189 and MT6983, Qualcomm SA8787P, Sigmastar SSD20xD QuadSPI.

----------------------------------------------------------------

The diffstat below is actually since v7.4-rc5 which is the last commit
from mainline I merged up.

Amit Kumar Mahapatra (2):
      spi: spi-zynqmp-gqspi: Use IO mode if RX buffer is not cache-line aligned
      spi: dt-bindings: cdns,qspi-nor: Update minItems/maxItems of resets for Cadence OSPI controller

Angelo Compagnucci (2):
      spi: dt-bindings: Add SigmaStar SSD20xD QSPI
      spi: Add MStar/SigmaStar SPI flash controller driver

Anh Nguyen Hoang (1):
      spi: spi-pci1xxxx: Fix out-of-bounds spi_int[] access in PIO ISR

Arina Kharlamova (1):
      spi: stm32-ospi: Fix runtime PM leak on resume error

Artem Novak (1):
      spi: bcm2835: clarify native chip-select fallback

Arun Iyengar (2):
      spi: dt-bindings: sun6i: Allow Dual SPI and Quad SPI for the H616
      spi: sun6i: Add dual read support for the H616

Aryan Sinha (1):
      spi: dt-bindings: mediatek,spi-mt65xx: Add MT8189

Baek Kyu, Kim (1):
      spi: imx: Avoid PIO replay after a completed DMA package

Binbin Zhou (12):
      spi: loongson: Fix incorrect SPI mode caching logic
      spi: loongson: Drop redundant CS deassert in setup()
      spi: loongson: Make suspend/resume registers PM-specific
      spi: loongson: Fix clock rate retrieval on ACPI platforms
      spi: loongson: Fix clock divider calculation with explicit table
      spi: loongson: Use bitfield helpers for register access
      spi: loongson: Add interrupt mode support
      spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi compatible
      spi: dt-bindings: loongson,ls2k-spi: Document loongson,ls2k0300-spi-io compatible
      spi: loongson: Add spi-io interrupt-driven driver
      spi: loongson: Add DMA support to SPI-IO driver
      MAINTAINERS: Add myself as Loongson SPI maintainer

Brian Norris (1):
      spi: ti-qspi: Discard pm_runtime_put_autosuspend() return value

Changhuang Liang (2):
      spi: dw: Detect DDR support in enhanced SPI mode
      spi: dw: Add DDR (Dual Data-Rate) support for enhanced SPI mode

Cheng Ming Lin (3):
      spi: spidev: Allow userspace to request DTR transfers
      spi: spidev_test: Add an option to request DTR transfers
      spi: spidev: Document SPI_IOC_MESSAGE_FLAGS

ChunYuZhiQiang (1):
      spi: fsl-lpspi: add atomic transfer support

Dmitry Torokhov (1):
      spi: Only use software node name when explicitly provided

Fabricio Akio (1):
      spi: qup: Decide HS mode from the rate set

Felix Gu (9):
      spi: xlp: reinitialize completion before each transfer block
      spi: ti-qspi: Remove unbalanced runtime PM put on removal
      spi: ti-qspi: Abort probe when clock lookup fails
      spi: ti-qspi: Correct runtime PM error message
      spi: sunplus-sp7021: Fix target transfer completion
      spi: sunplus-sp7021: use devm_reset_control_get_exclusive_deasserted()
      spi: spi-qpic-snand: fix DMA unmapping on probe failure
      spi: synquacer: drop redundant IRQ zero checks
      spi: sun6i: Release TX DMA channel when RX is unavailable

Francesco Valla (12):
      spi: dt-bindings: add spi-virtio
      MAINTAINERS: replace spi-virtio maintainer
      spi: virtio: move freeze/restore callbacks to virtio_driver
      spi: virtio: rework transfer setup
      spi: virtio: mark virtio_device_id array as const
      spi: virtio: cleanup includes
      spi: virtio: drop redundant buffer pointers
      spi: virtio: convert to cread_le accessors
      spi: virtio: simplify transfer_one return path
      spi: virtio: use variable instead of type for sizeof()
      spi: virtio: harmonize freeze/restore error messages
      spi: virtio: rework private data management

Frank Li (3):
      spi: use dmaengine_desc_set_callback()
      spi: replace chan->device->dev with dmaengine_get_provider_device()
      spi: nxp-xspi: use dmaengine_get_copy_align() API

Gabor Juhos (1):
      spi: amlogic: spifc-a4: fix typo in a constant name

Gowtham S Bhushan (1):
      spi: core: do not WARN on OOM spi_controller_id_alloc

Hao Jiang (1):
      spi: stm32: disable the IRQ before releasing the DMA channels

Heiko Stuebner (6):
      spi: Allow spi_toggle_csgpiod() to get called from atomic contexts
      spi: Allow spi_delay_exec() to be used from atomic contexts
      spi: Export spi_set_cs() function
      spi: Add infrastructure for atomic sync transfers
      spi: rockchip: Fix runtime resume error handling
      spi: rockchip: Add an atomic transfer function

Igor Velkov (1):
      spi: meson-spifc: round the clock divider up

Jens Emil Schulz Østergaard (1):
      spi: atmel: poll short PIO transfers

Jiale Yao (2):
      spi: stm32-ospi: handle runtime resume failure in remove
      spi: ti-qspi: handle setup clock runtime resume failure

Jiawen Liu (3):
      spi: rzv2m-csi: Handle reset deassertion failure in probe
      spi: cadence: Fail probe when reset deassertion fails
      spi: cadence-quadspi: Fail probe on reference reset deassertion error

Jisheng Zhang (3):
      spi: dt-bindings: cdns,xspi: Add DMA properties
      spi: cadence-xspi: Support dmaengine for sdma io copy
      spi: cadence-xspi: Use writel_relaxed() for cmd regs

John Crispin (3):
      spi: dt-bindings: airoha: add AN7589
      spi: airoha: add support for AN7589
      spi: airoha: rename the upper DMA address register

Jonas Karlman (1):
      spi: rockchip-sfc: Only use x2 clock rate on version 10 and later

Joseph CT Chan (4):
      spi: unoptimize message when queuing it fails
      spi: add KUnit tests for message optimize state on queue errors
      spi: spi-ti-qspi: finalize message on transfer error
      spi: spi-ti-qspi: add a KUnit test for transfer error finalization

Joshua Crofts (11):
      spi: axiado: remove redundant pm_runtime_dont_use_autosuspend() calls
      spi: cadence-quadspi: remove redundant pm_runtime_dont_use_autosuspend() calls
      spi: cadence: remove redundant pm_runtime_dont_use_autosuspend() calls
      spi: stm32: remove redundant pm_runtime_dont_use_autosuspend() calls
      spi: stm32-qspi: remove redundant pm_runtime_dont_use_autosuspend() calls
      spi: zynqmp-gqspi: remove redundant pm_runtime_dont_use_autosuspend() calls
      spi: mtk-nor: remove redundant pm_runtime_dont_use_autosuspend() calls
      spi: orion: remove redundant pm_runtime_dont_use_autosuspend() calls
      spi: rockchip-sfc: remove redundant pm_runtime_dont_use_autosuspend() calls
      spi: rtk-nor: remove redundant pm_runtime_dont_use_autosuspend() calls
      spi: tegra210-quad: remove redundant pm_runtime_dont_use_autosuspend() calls

Karp Arabachyan (1):
      spi: gpio: Move SCK to its idle level before chip select

Kian Kasad (1):
      spi: bcm2835aux: Support LSB-first transfer mode

Krishna Yarlagadda (1):
      spi: tegra114: Allow PIO fallback when DMA is unavailable

Kryštof Černý (1):
      spi: dt-bindings: brcm,bcm2835-spi: Add dmas and dma-names

Krzysztof Kozlowski (1):
      spi: MAINTAINERS: Drop redundant spi list from drivers

Lee Jones (10):
      spi: fsl-cpm: Map the zero page's address, not its struct page
      spi: bcm2835: Store native chip-select GPIO descriptor per device
      spi: ch341: Limit transfers to the hardware packet size
      spi: sprd-adi: Do not copy uninitialised data to rx_buf on read failure
      spi: topcliff-pch: Advance tx_buf between DMA chunks
      spi: cadence-quadspi: Validate num-cs against CQSPI_MAX_CHIPSELECT
      spi: cadence-xspi: Zero the tail word in m_iowriteq()
      spi: fsl-qspi: Propagate clock errors from fsl_qspi_select_mem()
      spi: cadence-xspi: Advance tx pointer between Marvell b0 chunks
      spi: cadence-xspi: Skip tail read for qword-aligned Marvell b0 receives

Long Zhao (3):
      spi: dt-bindings: add ambarella,cv75-spi
      spi: dw: mask the whole IMR on reset
      spi: dw: add Ambarella CV75 quirks

Luo Yifan (2):
      spi: orion: handle clock failures on runtime resume
      spi: dw-mmio: handle clock and reset failures on resume

Ma Ke (1):
      spi: Fix controller reference leak in acpi_spi_device_alloc()

Mark Brown (28):
      spi: handle runtime resume failures
      spi: Add devicetree bindings and maintainer for spi-virtio
      spi: tegra114: chip-select fixes and PIO-only probe
      spi: Add DDR (Dual Data-Rate) support for DW SPI controller
      spi: ti-qspi: three cleanups
      spi: remove redundant pm_runtime_dont_use_autosuspend() calls
      spi: loongson: Fixes, cleanup and IRQ support
      spi: fix division by zero with a zero transfer speed
      spi: unoptimize message when queuing it fails
      spi: cadence-xspi: add DMA support
      spi: Merge up fixes
      spi: spi-zynqmp-gqspi: Fix remove and IO-mode reads
      spi: sun6i: Add dual read support for the H616
      spi-mem: Enable DQS control
      spi: Implement a atomic transfer as a last resort
      spi: spi-ti-qspi: finalize message on transfer error
      spi: cadence-xspi: Fixes and ACPI changes
      spi: Merge up v7.4-rc5
      spi: spidev: Allow userspace to request DTR transfers
      spi: Fix DMA, bounds, clock, and chip-select bugs
      spi: Misc fixes around the dummy buswidth handling
      spi: loongson: SPI-IO driver for Loongson-2K0300
      spi: airoha: add AN7589 support
      spi: cadence-xspi: Add support for panic mem writes
      spi: dw: add Ambarella CV75 quirks
      spi: Add MStar/SigmaStar SPI flash controller
      spi: Merge up fixes
      spi: virtio: cleanup and small reworks

Markus Klotzbuecher (1):
      spi: omap2-mcspi: skip the TX drain wait in duplex

Michael Drobot (1):
      spi: dw: configure CPOL/CPHA for each message before sending

Miquel Raynal (18):
      spi: spi-mem: Rename the DQS setter and pin field
      spi: spi-mem: Clarify the conditions upon which DQS is usable
      spi: dt-bindings: Document the spi-dqs-not-wired property
      spi: spi-mem: Take the DQS wiring into account
      spi: spi-mem: Take the controller DQS support into account
      spi: cadence-quadspi: Advertise DQS support
      spi: amd: Validate the dummy buswidth
      spi: amlogic-spifc-a1: Fix a typo in a macro
      spi: atcspi200: Validate the dummy buswidth
      spi: ath79: Validate the dummy buswidth
      spi: atmel-quadspi: Drop redundant address buswidth check
      spi: atmel-quadspi: Reject SDR address with DDR data
      spi: atmel-quadspi: Advertise DTR for the octal controller
      spi: hisi-sfc-v3xx: Validate the dummy buswidth
      spi: mtk-nor: Validate the dummy buswidth
      spi: sg2044-nor: Validate the dummy buswidth
      spi: ti-qspi: Validate the dummy buswidth
      spi: zynq-qspi: Validate the dummy buswidth

Mohammad Zeeshan (5):
      spi: spi-zynqmp-gqspi: Factor out zynqmp_qspi_disable_hw()
      spi: spi-zynqmp-gqspi: Mask the interrupt before gating clocks on remove
      spi: spi-zynqmp-gqspi: Stop the controller fully on remove
      spi: spi-zynqmp-gqspi: Drain RX FIFO on RXNEMPTY in IO mode
      spi: cadence-quadspi: Stop controller on shutdown

Myeonghun Pak (1):
      spi: amlogic-spisg: Balance runtime PM and clock cleanup

Ninad Naik (1):
      spi: mtk-snfi: use min() in mtk_snand_read_page_cache()

Peng Fan (1):
      spi: Convert to subsys_platform_driver()

Pengpeng Hou (6):
      spi: stm32: select GENERIC_ALLOCATOR
      spi: npcm-fiu: select REGMAP_MMIO
      spi: realtek-snand: select the MMIO regmap backend
      spi: ingenic: select REGMAP_MMIO
      spi: atcspi200: select REGMAP_MMIO
      spi: amlogic-spisg: select REGMAP_MMIO

Rosen Penev (1):
      spi: intel: only check locked opmenu for SW sequencer operations

Rui Cao (1):
      spi: mt65xx: Remove the CPU latency QoS request when probe fails

Sai Krishna Potthuri (1):
      spi: cadence-quadspi: Bypass STIG for Versal and Versal Gen 2 OSPI data

Sasha Levin (2):
      spi: spidev_fdx: Remove the unused verbose counter
      spi: Do not take board_lock under add_lock in spi_unregister_controller()

Shao Mingyin (5):
      spi: sifive: clamp the clock divider to the register range
      spi: bcm63xx-hsspi: fix division by zero for devices without a max speed
      spi: bcmbca-hsspi: fix division by zero for devices without a max speed
      spi: apple: fix division by zero in clock divisor calculation
      spi: atmel: use the maximum divider for an unspecified speed

Tanmay Jagdale (14):
      spi: spi-mem: Add support for panic mem writes
      spi: cadence-xspi: Properly handle errors in .transfer_one_message
      spi: cadence-xspi: Reconfigure to STIG mode before SPI message
      spi: cadence-xspi: Inform SPI core about size transferred
      spi: cadence-xspi: Clear "SDMA ready" IRQ flag after polling
      spi: cadence-xspi: Drop useless cdns_xspi->cur_cs
      spi: cadence-xspi: Add workaround for old Marvell firmwares
      spi: cadence-xspi: Rework resource discovery
      spi: cadence-xspi: Clear IRQ status flags before each transfer
      spi: cadence-xspi: Switch back to cdns_xspi_set_interrupts()
      spi: cadence-xspi: Handle SDMA errors in cdns_xspi_is_sdma_ready()
      spi: cadence-xspi: Set bus width flags on device setup
      spi: cadence-xspi: Add irq-less support
      spi: cadence-xspi: Add support for panic writes

Tomasz Unger (1):
      spi: bcm2835: Add missing kernel-doc Return sections

Venkat Yadlapati (1):
      spi: dt-bindings: mediatek,spi-mt65xx: Add MT6983

Vishwaroop A (4):
      spi: tegra114: Run per-transfer delay before ending the transfer
      spi: tegra114: Assert CS between transfers when cs_change is set
      spi: tegra114: Decide the chip-select mode once per message
      spi: tegra114: Keep software CS across bus-locked messages

Weibin Liu (3):
      spi: topcliff-pch: clamp DMA bpw_len by bytes not words
      spi: tegra20-slink: size words with spi_bpw_to_bytes()
      spi: sprd-adi: enforce the exact transfer length

Yadu M G (2):
      spi: dt-bindings: Add compatible for Qualcomm Seca SoC
      spi: dt-bindings: qcom,sa8255p-geni-spi: Rename Seca compatible to SA8787P

Yiwei Lin (1):
      spi: nxp-fspi: Fix runtime PM usage counter leak in exec_op

Yuanfu Xie (2):
      spi: bcm-qspi: initialize completions and dev_ids before requesting IRQs
      spi: mpc52xx-psc: configure PSC before requesting the IRQ

Zhao Feng (1):
      spi: sunplus-sp7021: fix clock prepare leak in system sleep suspend

Zhiqi Zhang (1):
      spi: dln2: validate frame sizes reported by device

Zhu Jun (1):
      spi: tools: Return failure from spidev_fdx on I/O errors

 .../bindings/spi/airoha,en7581-snand.yaml          |    1 +
 .../bindings/spi/allwinner,sun6i-a31-spi.yaml      |    1 +
 .../devicetree/bindings/spi/brcm,bcm2835-spi.yaml  |   12 +
 .../devicetree/bindings/spi/cdns,qspi-nor.yaml     |   35 +-
 .../devicetree/bindings/spi/cdns,xspi.yaml         |   13 +
 .../devicetree/bindings/spi/loongson,ls2k-spi.yaml |   45 +
 .../bindings/spi/mediatek,spi-mt65xx.yaml          |    2 +
 .../bindings/spi/qcom,sa8255p-geni-spi.yaml        |    4 +-
 .../devicetree/bindings/spi/snps,dw-apb-ssi.yaml   |    2 +
 .../bindings/spi/spi-peripheral-props.yaml         |   10 +
 .../devicetree/bindings/spi/spi-virtio.yaml        |   46 +
 .../bindings/spi/sstar,ssd20xd-qspi.yaml           |   70 ++
 Documentation/spi/spidev.rst                       |   10 +-
 MAINTAINERS                                        |   27 +-
 drivers/spi/.kunitconfig                           |    1 +
 drivers/spi/Kconfig                                |   59 +-
 drivers/spi/Makefile                               |    4 +-
 drivers/spi/atmel-quadspi.c                        |    9 +-
 drivers/spi/spi-airoha-snfi.c                      |   56 +-
 drivers/spi/spi-amd.c                              |    3 +
 drivers/spi/spi-amlogic-spifc-a1.c                 |    6 +-
 drivers/spi/spi-amlogic-spifc-a4.c                 |    4 +-
 drivers/spi/spi-amlogic-spisg.c                    |   55 +-
 drivers/spi/spi-apple.c                            |    6 +-
 drivers/spi/spi-at91-usart.c                       |    3 +-
 drivers/spi/spi-atcspi200.c                        |   16 +-
 drivers/spi/spi-ath79.c                            |    3 +-
 drivers/spi/spi-atmel.c                            |   93 +-
 drivers/spi/spi-axiado.c                           |    2 -
 drivers/spi/spi-bcm-qspi.c                         |   10 +-
 drivers/spi/spi-bcm2835.c                          |   46 +-
 drivers/spi/spi-bcm2835aux.c                       |   25 +-
 drivers/spi/spi-bcm63xx-hsspi.c                    |    3 +
 drivers/spi/spi-bcmbca-hsspi.c                     |    3 +
 drivers/spi/spi-cadence-quadspi.c                  |   90 +-
 drivers/spi/spi-cadence-xspi.c                     |  492 +++++---
 drivers/spi/spi-cadence.c                          |    7 +-
 drivers/spi/spi-ch341.c                            |    6 +
 drivers/spi/spi-davinci.c                          |    6 +-
 drivers/spi/spi-dln2.c                             |   12 +-
 drivers/spi/spi-dw-core.c                          |  124 +-
 drivers/spi/spi-dw-dma.c                           |    8 +-
 drivers/spi/spi-dw-mmio.c                          |   49 +-
 drivers/spi/spi-dw.h                               |    8 +-
 drivers/spi/spi-ep93xx.c                           |    3 +-
 drivers/spi/spi-fsl-cpm.c                          |    3 +-
 drivers/spi/spi-fsl-dspi.c                         |    6 +-
 drivers/spi/spi-fsl-lpspi.c                        |  212 +++-
 drivers/spi/spi-fsl-qspi.c                         |   26 +-
 drivers/spi/spi-geni-qcom.c                        |    3 +-
 drivers/spi/spi-gpio.c                             |   18 +
 drivers/spi/spi-hisi-sfc-v3xx.c                    |    3 +
 drivers/spi/spi-img-spfi.c                         |    6 +-
 drivers/spi/spi-imx.c                              |    9 +-
 drivers/spi/spi-ingenic.c                          |    3 +-
 drivers/spi/spi-intel.c                            |   28 +-
 drivers/spi/spi-loongson-core.c                    |  519 +++++++--
 drivers/spi/spi-loongson-io.c                      | 1206 ++++++++++++++++++++
 drivers/spi/spi-loongson-pci.c                     |   28 +-
 drivers/spi/spi-loongson-plat.c                    |   17 +-
 drivers/spi/spi-loongson.h                         |  129 ++-
 drivers/spi/spi-mem.c                              |   71 +-
 drivers/spi/spi-meson-spifc.c                      |    6 +-
 drivers/spi/spi-mpc52xx-psc.c                      |   10 +-
 drivers/spi/spi-msc313-qspi.c                      |  391 +++++++
 drivers/spi/spi-mt65xx.c                           |    4 +-
 drivers/spi/spi-mtk-nor.c                          |    5 +-
 drivers/spi/spi-mtk-snfi.c                         |    3 +-
 drivers/spi/spi-mxs.c                              |    3 +-
 drivers/spi/spi-nxp-fspi.c                         |    2 +-
 drivers/spi/spi-nxp-xspi.c                         |    5 +-
 drivers/spi/spi-omap-uwire.c                       |   13 +-
 drivers/spi/spi-omap2-mcspi.c                      |   49 +-
 drivers/spi/spi-orion.c                            |   16 +-
 drivers/spi/spi-pci1xxxx.c                         |    2 +-
 drivers/spi/spi-pic32.c                            |    3 +-
 drivers/spi/spi-pl022.c                            |    3 +-
 drivers/spi/spi-pxa2xx-dma.c                       |    3 +-
 drivers/spi/spi-pxa2xx-pci.c                       |    2 +-
 drivers/spi/spi-pxa2xx-platform.c                  |   17 +-
 drivers/spi/spi-qpic-snand.c                       |    2 +-
 drivers/spi/spi-qup.c                              |    6 +-
 drivers/spi/spi-rockchip-sfc.c                     |    7 +-
 drivers/spi/spi-rockchip.c                         |  131 ++-
 drivers/spi/spi-rspi.c                             |    8 +-
 drivers/spi/spi-rtk-nor.c                          |    2 -
 drivers/spi/spi-rzv2h-rspi.c                       |    3 +-
 drivers/spi/spi-rzv2m-csi.c                        |    4 +-
 drivers/spi/spi-s3c64xx.c                          |    3 +-
 drivers/spi/spi-sg2044-nor.c                       |   13 +
 drivers/spi/spi-sh-msiof.c                         |    6 +-
 drivers/spi/spi-sifive.c                           |    9 +-
 drivers/spi/spi-spacemit-k1.c                      |    3 +-
 drivers/spi/spi-sprd-adi.c                         |   17 +-
 drivers/spi/spi-stm32-ospi.c                       |   16 +-
 drivers/spi/spi-stm32-qspi.c                       |    5 +-
 drivers/spi/spi-stm32.c                            |   14 +-
 drivers/spi/spi-sun6i.c                            |   14 +-
 drivers/spi/spi-sunplus-sp7021.c                   |   39 +-
 drivers/spi/spi-synquacer.c                        |    4 +-
 drivers/spi/spi-tegra114.c                         |  132 ++-
 drivers/spi/spi-tegra20-slink.c                    |    8 +-
 drivers/spi/spi-tegra210-quad.c                    |    8 +-
 drivers/spi/spi-ti-qspi.c                          |   51 +-
 drivers/spi/spi-topcliff-pch.c                     |   20 +-
 drivers/spi/spi-uniphier.c                         |    6 +-
 drivers/spi/spi-virtio.c                           |  201 ++--
 drivers/spi/spi-xlp.c                              |    2 +
 drivers/spi/spi-zynq-qspi.c                        |    4 +
 drivers/spi/spi-zynqmp-gqspi.c                     |   91 +-
 drivers/spi/spi.c                                  |  152 ++-
 drivers/spi/spidev.c                               |   43 +-
 drivers/spi/tests/Makefile                         |    2 +
 drivers/spi/tests/spi-core-kunit.c                 |  262 +++++
 drivers/spi/tests/spi-ti-qspi-kunit.c              |  172 +++
 include/linux/spi/spi-mem.h                        |   17 +-
 include/linux/spi/spi.h                            |   13 +
 include/uapi/linux/spi/spidev.h                    |   21 +-
 tools/spi/spidev_fdx.c                             |   42 +-
 tools/spi/spidev_test.c                            |   20 +-
 120 files changed, 4960 insertions(+), 927 deletions(-)

