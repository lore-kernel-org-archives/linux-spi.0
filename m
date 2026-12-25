Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174822;
	b=iveEtcjN6zTrw69i2J4CPUW+VP8MPkGCvLFqLQjZ/YP7InbPKWxtQvSZZJnsX4x73tko
	 glVPVCd+BVThcuWvNxlmpoSNlaRWtldRtB+EUt0vOmQdphakve/3FvW80Z3/tINtrH+Fd
	 TCeHSSVzBrgFa2oveRpkfzRkSY+wQsWX/E+9HMI1dK6MVcsxwuq0HvKhQ1zSbLF2aCzeS
	 Koc86FLBZ0DnpakrKRR4jjtAWfLVOkkgVD57IoeIzrf9/aRkXOY0g38tVa/Gzp42B0HoR
	 pSxxjSkQXOHsd62dXyDBaT3jz2iFRYynQEjUuXVp6+Y6gN4CxRqzqrpJ6ZuDhlgMz5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174822;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sdAcKsEN4kq21VGmbeo+VGg1/rcLpfUnl1WLskUWPO0=;
	b=LrHLe38xD7mB7R4xy6iQJRavGKe0/vRV6gBte0be/XvLdnmaGKtNywxUWb2Nxn+MLWEg
	 6FJXXQGIqU/Dm+nQvw7YmUAT+3KpMvxu4pzFujwkWwEXWwOPlkUgrphOxnTD7I54Z2vm8
	 A97L+/typjzVzwoR/wC73+AjcbVy0HW+RblxxpmKm9iLGJPrF8Ir75qXDmkg2VvUdJMsC
	 IILYSiQYPlcioVcjlORIW4hB9o8cX494D2pC+cjV3LuHHPEpr+LyegnRCqPulPr7Bnuze
	 VGLSI4WRkj8nz7guewMrazkMBW3NCiysIICE6Or5WKK4xu12cDVMeyUpuiOORaFHEcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Wh30RrwM;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=JVmaohPj;
	arc=none smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F124606A324;
	Fri, 25 Dec 2026 05:00:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F124606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Wh30RrwM;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=JVmaohPj
Received: from pps.filterd (m0098571.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP4091f040073;
	Thu, 24 Dec 2026 20:59:54 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pfptdkimsnps; bh=sdAcKsEN4kq21VGmbeo+VGg1/rcLpfUn
	l1WLskUWPO0=; b=Wh30RrwM6RxdkPoWl6UjSny3/SE9pHIp6pMshl76qBpxsm8s
	JGVhpVmfpkN581brn/AuA/DTDQmA16TWvgoXjjIXYRzzkUkrfXsyNj/ac4cHNrJz
	1RlCPUEz1jm0vmhhpu9v2CUAEMNnOhWp0xmEb8EQh79q18LtBzEGwK0kgc7seSZd
	Z1Cq5hi+fo1y8sFn0GVeMpRWEsLZ8Lh2PI4NSuQOohizQj4bYbYjZWwY9lYVD6bo
	Z0KmRuulmgktHfFDXbwBnxdYE7c9GGZykkTbtPagGbp4wPxdzgKZ4CblnJAK/lPs
	jimaviBq/D9it3vDWU6LGnLdo4fw8unJIjk+3A==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jrwpamwc2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 20:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1798174793; bh=l0V0JuW2NNNpPF1uP1nEkN2MXOYQ2QSGB4fyF3amHhs=;
	h=From:To:Cc:Subject:Date:From;
	b=JVmaohPjjhEI9eLrkYakCozGvTfhpLGiyyjmzAMJFOJXal73c7Jm0TE5SjMr8IxLP
	 tIDxY8HLuvX0KMpI4bwgoqyVOtjB0IFgorycP+vdKB/RveDDuQy9u/K0oP1MooCo8k
	 R67wtiQhpWTFkOv1tf2YwYZc1BK3AeZHwsJEhCqBAMUIkQAGADiU/B92LFGkKzZs36
	 0NCVWP+PEgh47fEt0tZXlJSyrj87nlv7Xd4TP4v6bJQ+ScxByQ8DwxxhEYRRGgTPd0
	 mgEwSIgoda6v5T8caDT0bxNjbqQ/djFSqmc2TVlciHfOS4aaWjWi+Hjb/sZU6YSwRN
	 D+Z5R+BTzfDKQ==
Received: from mailhost.synopsys.com (eudc-mailhost2.synopsys.com [10.213.161.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id ABFA2401A0;
	Fri, 25 Dec 2026 04:59:52 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 8D060C014F;
	Fri, 25 Dec 2026 04:59:48 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: Mark Brown <broonie@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
        linux-spi@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Siddhant Kumar <Siddhant.Kumar@synopsys.com>,
        Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com,
        Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Subject: [PATCH v5 0/5] spi: dw-g2: add Synopsys DWC SSI v2.02a controller support
Date: Fri, 25 Dec 2026 10:29:10 +0530
Message-ID: <20261225045916.410247-1-prakriti@synopsys.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOSBTYWx0ZWRfX6K/gSpp7uIl0
 Z0OwtWyijSlh+3qy86koWDCgK4CI7ms+o58o32KanvXfPp62hAEt13H0X7uYtaep7/3dRrfmQLK
 OlY13feTyqynqFZ5WLj7eZ/Y/itHJoo=
X-Authority-Analysis: v=2.4 cv=SZBi5fRu c=1 sm=1 tr=0 ts=6b2df849 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=xKlp24NoqlmsZ8y70KjX:22 a=VwQbUJbxAAAA:8
 a=jIQo8A4GAAAA:8 a=z7of2O-MYQdxyqtR4hsA:9
X-Proofpoint-GUID: EUJW9FpOZ4OLdD4Z6iJ0RugnIMUolIjt
X-Proofpoint-ORIG-GUID: EUJW9FpOZ4OLdD4Z6iJ0RugnIMUolIjt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOSBTYWx0ZWRfX5eoexb9Dgiyo
 l1t/0XqIRrMrT+s6cG8aqwDn/bG2xqT1V4ND66v3P3mq9zyB2B5Nvjl8xndrIR8TeRlMZutBnST
 NPoWvUBUTnWO70hrMlzRCRCydt1reTAvGiAaLiaPiWPw7rkDat3cq4RiaTVY6mzw7wYL6kKwnKh
 XG2N8mepmCCYxTmmf0c6iWe6eUL39qyYvIVrhD/qR7xppTpRyDorOQhvUEfmoIFotR/B8uo6bKM
 6YKVa6U9eQUbiWC5Y42iurent6Kqyzwzpg4WMcQ8d06ZUkzsvoTwhqBDLJEu85PfYO0AR/Mbqrn
 SVarrmL9maUm4RMST185Q227uKdLe3bKYgby9T+/d1BOQJ5cuai8qx8XZEQiqcxfPcJVnRq4FU6
 eebkMHpX4QWaRgIbillRxugGdZCDceU55C1Eb30w7MohQAsIIQtkDrx9vAmPnWnHfiFPDRpFDij
 MYf8lmeFDzkRakBOCNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 adultscore=0 malwarescore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0
 bulkscore=0 clxscore=1011 priorityscore=1501 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612250019

Add a driver and Device Tree binding for the Synopsys DesignWare SSI Gen2
(DWC_ssi v2.02a) controller.

The controller uses a per-chip-select register map. This posting covers the
MMIO glue, IRQ-driven transfer_one() for regular SPI (spi-mem stays polled),
spi-mem command-only and short register ops, FIFO indirect reads/writes,
SPI-NAND operation checks, and memory-mapped XIP reads through spi-mem
direct mapping.

The series was exercised with SPI-NOR and Winbond W25N01JW SPI-NAND.

Changes in v5:

Binding:
- Put the author's Signed-off-by first and add Conor's Acked-by.

Driver:
- Drop <linux/mod_devicetable.h>; <linux/platform_device.h> already
  provides of_device_id (Uwe).
- GPIO chip select: program CPOL/CPHA and enable the controller in
  prepare_message(), before the SPI core asserts the GPIO, so SCLK
  idles at the right level. spi-mem ops on a GPIO chip select are no
  longer clamped to one FIFO fill, as they go through transfer_one().
- transfer_one(): wait for the shifter to go idle before disabling the
  controller at the end of a transfer.
- Idle wait: spin for up to 20 us, then poll every 20 us, instead of a
  1 us sleeping poll.
- FIFO loop: always cpu_relax(); the deadline also covers the bytes
  queued before chip select is asserted (command, address, dummy).
- DTR reads: require a single-byte, single-line SDR instruction.
- XIP: drop the dummy-to-address folding on the
  FIFO read path, so it matches exec_op(). A read crossing the end of
  the XIP window now uses XIP up to the end of the window. Read back
  the enable before the first XIP access and complete the XIP loads
  before touching the registers again. Drop the unused xip_phys.
- Document that the XIP continuous and prefetch settings apply to every
  chip select.

Sashiko points not changed:
- Binding compatible, interrupt items and example: kept as acked. The
  fpga compatible names the FPGA-based platform, with the IP compatible
  as fallback; the combined and per-source interrupt layouts are
  described through interrupt-names and the allOf branches.
- SPI-NAND chip select high time: the extra time is only needed before
  register ops on W25N01JW, so it stays there and keyed on the cached
  spi-nand compatible. 10-20 us is the usleep_range() range and only
  SPI-NAND register ops pay it.
- XIP sysfs stays per controller: there is one XIP window and engine
  setup shared by all chip selects; the ABI now says so.
- XIP write engine kept for SPI-NAND program-load: it moves a whole
  page in one transaction, while the FIFO path is limited to one FIFO
  fill per transaction. NOR page programs already use the FIFO path,
  as the XIP write engine cannot issue Write Enable.

v4: https://lore.kernel.org/all/20261218071053.127477-1-prakriti@synopsys.com/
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

 .../ABI/testing/sysfs-driver-spi-dw-g2        |   34 +
 .../bindings/spi/snps,dwc-ssi-2.02a.yaml      |  134 +
 MAINTAINERS                                   |    8 +
 drivers/spi/Kconfig                           |   22 +
 drivers/spi/Makefile                          |    3 +
 drivers/spi/spi-dw-g2-core.c                  | 2257 +++++++++++++++++
 drivers/spi/spi-dw-g2-mmio.c                  |  358 +++
 drivers/spi/spi-dw-g2.h                       |  458 ++++
 8 files changed, 3274 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-spi-dw-g2
 create mode 100644 Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
 create mode 100644 drivers/spi/spi-dw-g2-core.c
 create mode 100644 drivers/spi/spi-dw-g2-mmio.c
 create mode 100644 drivers/spi/spi-dw-g2.h


base-commit: 6ac2371c7e3134613584b34e439fd3e8f6185a6f
