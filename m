Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577898;
	b=OJsZ7jVvq9qPoJpqt/4SRgw5FZDmEa6wNvuIpIIVlFM9qpYBFcisnDyK9cOWebf54bTX
	 QwXNo7mgDfP3RbqBwX3PYiINTzu05UjVPgaedOEOCMCrReT1eqRxuiLLl5lUQnLuMmk6N
	 etgPmAhPVXbMUGUTyFfApgeqCDME5Q4zU4ZRYw21SJiCMvCQjZBs4nVxXV+8i/ufqSOAp
	 l1KCJfup4OWKIr5/f/qHFONS6n5+GADRcYkz970i0AHPPYSlJJF4znoQQskmIZMwkRkoY
	 6C9tNgrZUliP2pS5QTVrlGEE2XBRJxOFI5HCP6M/ALW+1jwybben6EXScGTgFoLpZzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BUDla0fvDqGT+5M3UZ4ga2LRyVGE/g3qHGIauW5QTD8=;
	b=anBybnPN/MlFCqbn7SOvIMGl0JUiLZgxSzpSjTLmSphIrR7Z5BkohNi72qzYYOU6DbYx
	 /hfsHO7luneBCQEF6hqpQz+IGszvsS9HcQkJpT+vkFHEapERZfgk7m6uPAWd3LhmWoHHz
	 WenWfSGpv4Zxg5sQUi09Q/jEuQ14bFnsTLRwsa6Of9QW3NA7CXkU+uQio9fQgaVVoXj/3
	 6KIdEcjtFfvxSiXh4aQaNlyFh9X4JVBhTMmxoq7KZEuTd8TKeRCLSg8j0R7SwsWbfR2H9
	 JLjZNlzrajlzlhuNElID1z8/DK3AqWYMGUxSI4c73omnNE2w59MngoiBl2Wk9HB5aug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=i2VXgzZq;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=NClNGxbJ;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5AE0606A32D;
	Fri, 18 Dec 2026 07:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5AE0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=i2VXgzZq;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=NClNGxbJ
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3dV253308843;
	Thu, 17 Dec 2026 23:11:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pfptdkimsnps; bh=BUDla0fvDqGT+5M3UZ4ga2LRyVGE/g3q
	HGIauW5QTD8=; b=i2VXgzZq+vPmLDlwuEoFhyq+k45fYiSTOGqTjXPxjeWkCVr0
	31HXNERkItLLuT3HVmL/3FwzPDsK3wbGomhJ31Q6wo0SePR88PpHdKlKYffFS8CK
	y8wSFoBOtKGgrJ+uG0B5ZYjBm5p9DbcDgQrtW9j+9BtwN8exHIabTIDrxxRyLmTc
	noyQyRkKp9m7JyKbU+mzgFkB75VJhAfvF7VVcCRK/QYE+XRLi11MSirpPG8p3+4M
	K6m7ZfZKwu21srPDY5QYVgfAKlk+qgLuZvDy2DrBGG8XWhD3SjXr7eA5LcKvA9Ja
	2ssU2BEyELeyAVP9Rzmnj7TZOY1V0ykM2jPpyQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jmp2mb0dd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 23:11:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797577889; bh=Ro5mSnCumcMpaIVkzV0U6NwqOxlv5ooT1oMoaT1vtXg=;
	h=From:To:Cc:Subject:Date:From;
	b=NClNGxbJYOYUd9l7uOCS66HsqGhbxHHt463dPe9316s0nS0CsZtXlWA9Ukd/+bQTA
	 Em+8VWXRuAmJbSNYiwNTdh1M90iktUgeQXn+mugdsOlV8gKwTNh29CwOshDkdtc2uJ
	 6+0aNfrf0L1j7wGy3ajboyLdQk0CSENbvW+g9eg7UZhPtQWaWfNMKf3qQRrZeHhaRE
	 PrcwWKocGfWL3XnoP+VbO8XmXNchueuCI9A/bKo4HPOQRI5XNkBv7g4hgugyw9Y0sf
	 erEa9qwZPoZwN4nAT+n1NFXc5fYm4mBWhCYi0jjE/T/50RGdAy1PKAWtbvtMpIKywf
	 ph7oBTskSCvzw==
Received: from mailhost.synopsys.com (eudc-mailhost1.synopsys.com [10.213.161.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id CB51F401AC;
	Fri, 18 Dec 2026 07:11:28 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id C8B7DC0270;
	Fri, 18 Dec 2026 07:11:24 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: Mark Brown <broonie@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Siddhant Kumar <Siddhant.Kumar@synopsys.com>,
        Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com,
        Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Subject: [PATCH v4 0/5] spi: dw-g2: add Synopsys DWC SSI v2.02a controller support
Date: Fri, 18 Dec 2026 12:40:42 +0530
Message-ID: <20261218071053.127477-1-prakriti@synopsys.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 7AI99Swn648h44rW43IjP4LIFTzHbsi-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX4wooByDEFUvN
 pj1IZTF8aa1kwtNyLIMgFcN5RoePfZinP82SNt5QbsIB32r7UMVMKE+pyDSKVVrfJoHBLbXO9hM
 RVcl/MthnRtT8e34Na1tsBnhQkfdPl83wUniksXUjlfdZ+YQXSzq7m7WQColdVno17Pga3vzffx
 tI1iOICrU9FR1b75dCBWP8VFrJbB8IJYHe9MQSasp03pDLnMlPv1/f485Lg3LlgecPxxfCYzUBR
 EZOfej0HLc5Hs34ACsxeQgU8s2tVZBQ5ayFGHbpToHaC72PgRh2N+ltEAdTHEkEOGVo5LP2ZF6/
 BOGw2VrP3suzw85AGP3YdjZwm5ax6dNz/tFGkN/hazT2Sq9elX2aexLdLXsBrQsnYJaY76vdjwT
 4dNoGHaUb3lkA79MM2zzTYrFC7I2FndeAs3PgCcrME4LXe3tPSxiWsq4RWSzIp9osQunPJ3FfRM
 Z81ir5p+wFP3cT063qQ==
X-Proofpoint-GUID: 7AI99Swn648h44rW43IjP4LIFTzHbsi-
X-Authority-Analysis: v=2.4 cv=dPIzC+Zb c=1 sm=1 tr=0 ts=6b24dca2 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22 a=VwQbUJbxAAAA:8
 a=jIQo8A4GAAAA:8 a=bv0_JjVWfP97mRej9cAA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX2OlAN/Ffb2XY
 VDpAthAtzwOlEMx+UhQhG7lAb6lNahcV9yQ5euw/6Scb+hEbrnH5dYvmVJHB0mxQdfMfIJf7cRr
 K6GwVcfWxzwFV4jXATddQXZOxz5R3xI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 suspectscore=0 adultscore=0 spamscore=0 clxscore=1015
 phishscore=0 bulkscore=0 impostorscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180028

Add a driver and Device Tree binding for the Synopsys DesignWare SSI Gen2
(DWC_ssi v2.02a) controller.

The controller uses a per-chip-select register map. This posting covers the
MMIO glue, IRQ-driven transfer_one() for regular SPI (spi-mem stays polled),
spi-mem command-only and short register ops, FIFO indirect reads/writes,
SPI-NAND operation checks, and memory-mapped XIP through spi-mem direct
mapping.

The series was exercised with SPI-NOR and Winbond W25N01JW SPI-NAND.

Changes in v4:

Build:
- Fix the m68k allmodconfig and sparc64 clang builds (missing
  <linux/interrupt.h>) reported by the kernel test robot; every file
  now includes what it uses.
- SPI_DW_SSI_G2 depends on SPI_MEM and no longer sits under
  SPI_DESIGNWARE.

Binding:
- compatible: plain items list (fpga string + IP fallback).
- clock-names "ssi" and "bus"; both clocks required, the register
  interface can be APB or AHB.
- interrupt-names: "combined", or rxf/txe/txaf/wsf; names required.
- reg-names, clock-names, interrupt-names required; dma-names required
  with dmas; num-cs default and documented as the native line count;
  example without a flash child; drop the MAINTAINERS list entry.

Chip select:
- The native chip select is only asserted by the controller for the
  duration of one transfer, so set_cs() is gone. The slave enable bit
  is written last, after the per-CS block is enabled, and cleared when
  the transfer ends. Messages that need chip select held between
  transfers or after the message are rejected in prepare_message().
- cs-gpios is supported for such devices, using a spare native line to
  start transfers. spi-mem ops on a GPIO chip select are limited to
  1-1-1 SDR and have no direct mapping.
- transfer_one() rejects dual/quad transfers.

Driver:
- Request the IRQ lines and register windows by name; require both
  clocks; reject a zero clock rate; fail probe if xip_mem cannot be
  mapped.
- ICR_ALL only covers defined bits; clear stale status before each
  transfer; return IRQ_HANDLED for a cleared shared ISR on per-source
  lines.
- transfer_one(): prime the FIFO under the IRQ lock, cond_resched() in
  the FIFO loop.
- CPOL/CPHA are programmed on every path. BAUDR: >= 2 for standard
  frames, SDR reads and SPI modes other than 0, multiple of 4 for DDR.
- DTR: accept only 1S-xD-xD reads with a DTR dummy phase and an even
  cycle count, only in SPI modes 0 and 3; use the data strobe only when
  the device reports DQS and in mode 0.
- rx-sample-delay-ns comes from the SPI core and is converted with the
  ssi_clk rate.
- Cache the SPI-NAND flag per chip select in setup(); give SPI-NAND the
  extra chip select high time before a register op instead of a delay
  after chip select is asserted.
- XIP: clear the XIP engine before FIFO transfers, split reads and
  accesses beyond the XIP window, fix the write teardown order, use a
  driver lock for XIP state and sysfs, only use the XIP write engine
  for SPI-NAND, drop the controller rx-sample-delay-ns read.
- Drop the exec_op() checks spi-mem already does through supports_op().
- Make internal helpers static.

Sashiko points not changed, with the reason now in the code:
- Mixed STR/DTR protocols: writes and command-only ops always use the
  standard frame format, so full-DTR flashes are not offered DTR.
- Dummy cycles folded into the address on the FIFO read path: the
  folded bytes go out as zeros while the flash is still receiving.
- XIP sysfs stays per controller: there is one XIP window shared by
  all chip selects.
- Poll loops keep a 1 us sleep; a FIFO fill drains in microseconds.

v3: https://lore.kernel.org/all/20261207085728.190151-1-prakriti@synopsys.com/
v2: https://lore.kernel.org/all/cover.1795683279.git.prakriti@synopsys.com/
v1: https://lore.kernel.org/linux-spi/20261119100513.433044-1-prakriti@synopsys.com/


Prakriti Sharma (4):
  spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller
  spi: dw-g2: Add support for indirect read and write for spi-mem
    transfers
  spi: dw-g2: Add support for SPI-NAND devices
  spi: dw-g2: Add support for memory-mapped XIP

Siddhant Kumar (1):
  spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller

 .../ABI/testing/sysfs-driver-spi-dw-g2        |   31 +
 .../bindings/spi/snps,dwc-ssi-2.02a.yaml      |  134 +
 MAINTAINERS                                   |    8 +
 drivers/spi/Kconfig                           |   22 +
 drivers/spi/Makefile                          |    3 +
 drivers/spi/spi-dw-g2-core.c                  | 2224 +++++++++++++++++
 drivers/spi/spi-dw-g2-mmio.c                  |  360 +++
 drivers/spi/spi-dw-g2.h                       |  455 ++++
 8 files changed, 3237 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-spi-dw-g2
 create mode 100644 Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
 create mode 100644 drivers/spi/spi-dw-g2-core.c
 create mode 100644 drivers/spi/spi-dw-g2-mmio.c
 create mode 100644 drivers/spi/spi-dw-g2.h


base-commit: 6ac2371c7e3134613584b34e439fd3e8f6185a6f
