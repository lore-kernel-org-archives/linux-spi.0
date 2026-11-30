Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006427;
	b=gLUXgp6DBhHhFr4qISt47/LQdnv6wEfO3zEwBexM6x8FjieKmt7ztIDQZlY8ggAI8A3V
	 e5FWvsaW7KeumvXXpTVAk390lq1VupLnGuLjh6Kprc6SMi+nfGGIvyuImrIThMZOmxL7e
	 ylelD6fV9fxzhHXH3R+en11mdSDA+7fTOV1NzQL1lrQykMUtMPIIF5txoqdY4skmfLfc1
	 fCeT4g4WVmm4px38I6uySAWBbHuOJ4iAdhjnoj7hx8/z3kZk0D7rGE01aJfhzRS4plyem
	 cK5n67ekuBu82y08HuB6u5KkwtWmE09N0tpH/qTYdvGMm8+ya4aupKBWOCQw0CG5xVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006427;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N8YdXurfEoEjA3RDcYpV6xz5eOodvun1z2R1mIiKd2c=;
	b=wy6j1SGEotAUkkJN4+9sxnesKwpdrpEqwSn2CylPqZA8cWeOcytXdVVq+svwCU0J13Jw
	 IyA6n2poWtsxgTxuz2ofWqxXpg55xBE6JCCAHt05+GcwSKrCXeDIMObzExJHXzT1kPVO3
	 AGZhLhFXRHyd4AAqsB7nbOUtGCBFzvVlTLDVHjsTjodCspunmZistuAE/Z60thWh3CF34
	 l49pgVkhrOMEKtAZ+/WmsHrW8SIZuqWd3u/HTMPIuOT7LyDwQe0o4UhCa8Q2P8j8LPelr
	 VaAJVf4CJiXsekBGP7/LPMfdZlsgxAAGZPGyiZoGQyelCyxTJMtFJOPKgBnX3/YCrMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Jw7BIfbn;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=aSF1mXJ7;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0854C606A31C;
	Mon, 30 Nov 2026 02:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0854C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=Jw7BIfbn;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=aSF1mXJ7
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU0iQMZ2461065;
	Sun, 29 Nov 2026 18:39:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pfptdkimsnps; bh=N8YdXurfEoEjA3RDcYpV6xz5eOodvun1
	z2R1mIiKd2c=; b=Jw7BIfbnFUa/QAsD4NGDHXW3/9iqnElGhdRb9oiKCJ9pO5zQ
	xhIo8S2/R6BGnOJ22kSxCJkxJyV5x6zxaj5CR1ZjHgCytMThzCfezw56fusPd6yO
	siuF9vR5HWMJ+qZlqvuJRYDPdaUZp8o0O8eNp07AVIY38FMvOza1Rtf2J7VmXLIX
	66+LhzBLUvxyDOEWhXQg7ISsbKziOK9XvYTDBgwHt4JG9QA1ntpeIqYTm2u2g15d
	+rNeUVcn0Ttl4d4aRySF9NFEuGuP3UMGFx59KabbULt1GF9jfvogVYNGc5OV3L44
	jJaav/lcIqPoI8rqi+goB0j3rtVE+1gwkTpqfQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4j7xfkuk8y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 18:39:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796006395; bh=8df+8i8jqZoKtlXi9qRfLJps8R7JaDlYBWc31MEiLWw=;
	h=From:To:Cc:Subject:Date:From;
	b=aSF1mXJ7GX1De1FLqp8M98kcXVfKHSreX/EULTYUqT/ZGnH/L2ZuMM7BWGt5ixHrd
	 ium+QpRjVWAd0Pgf2PfOUpz+R6VL4+g+7z7rNUvJQxQfHjcH4bgzCqSrIfHz45p4oC
	 QCsIIdWI//6HNUqeUfi2KZycNGHiQSnY0nbSsWSzDIL9bkNOKeNXYB70HSwl1ljFGx
	 vcGrhAfDu9aLTj1koVyOqIQcXBOAWFZ4TgCVyp5X59PABr4ztNiRLcTljNK8s7sDz2
	 PJ/LKI5DhxZ9e/9URcp6SqTZDK3/YXbGHXGPY5p/UJkrSIzPn2w4AJqT9hE7j6/4dg
	 TUKpV5Cy9gU/g==
Received: from mailhost.synopsys.com (eudc-mailhost2.synopsys.com [10.213.161.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id E92B84024D;
	Mon, 30 Nov 2026 02:39:54 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.11.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 9EEFFC13EA;
	Mon, 30 Nov 2026 02:39:49 +0000 (UTC)
X-SNPS-Relay: synopsys.com
From: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org,
        Siddhant Kumar <Siddhant.Kumar@synopsys.com>,
        Jose Abreu <Jose.Abreu@synopsys.com>,
        Nelson Costa <Nelson.Costa@synopsys.com>,
        Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Subject: [PATCH v2 0/5] spi: dw-g2: add Synopsys DWC SSI v2.02a controller support
Date: Mon, 30 Nov 2026 08:09:34 +0530
Message-Id: <cover.1795683279.git.prakriti@synopsys.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAxMCBTYWx0ZWRfX0hIHQ6PW75CR
 eQrNrlhvD0dxD0attFl4a3Ihh/67zfmYrHzGmWGFwpoHnFfn2KwocGwLu/lSg4yDsmL/k8hb3Km
 /dZRceFHBX4KeAz+Zhx5bUORt0079+1Sm6MVpibGUcAg4eV1N9q5JlnIPBq03E5mTtT1cxRAIds
 ZeISYxUb8lC3eRfrBOQ3RMr+cKTT20LzNo+wgMBkuj0wE/7U3hbI4pKVGjFRnZ10I1sUpvdX+/a
 ksk0ppCgP9F/WKne3nAjCHFTpxc1JpfT1c1GZ3Yit/0nehy+GbMrsoBAYo8WEZEwsJOafcqAgAv
 UGHx4T/ikFoP6nlVI85731+jQAxTmko0VqEbcMLNCGVYFv23TjBj4DSEcY/HsKPGw9x5V6USK/j
 wqJg6lP0l+iqlAOwZ61j2rSA8v4Y+J50h4IOu1vHi2umKPyd5e/I9v6eKQUibeSjpx0oY4dDm2p
 iBzCQfOqdaM6WmUyx8w==
X-Proofpoint-GUID: Y01Cm9x_FNa5F-g4oqpOzrnHfv3HivMn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAxMCBTYWx0ZWRfX+VWv9oeGBUO/
 Sa5+z3xIaovV8V8MUg8B2ERNl4bY8G/iIDS4e7GE+V/yG6oTwMKMJGfsiiferpuvskrGtcqZ1Fy
 hPOXl1Ev/gnQLqGLGUnVrXp7obunFD4=
X-Proofpoint-ORIG-GUID: Y01Cm9x_FNa5F-g4oqpOzrnHfv3HivMn
X-Authority-Analysis: v=2.4 cv=GtvXaU1C c=1 sm=1 tr=0 ts=6b0ce1fc cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=zJRp6_cAMcgA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22 a=VwQbUJbxAAAA:8
 a=jIQo8A4GAAAA:8 a=7tXny1CENDexQAHsk1QA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_01,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 adultscore=0 priorityscore=1501
 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015 spamscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2611300010

Add a driver and Device Tree binding for the Synopsys DesignWare SSI Gen2
(DWC_ssi v2.02a) controller.

The controller uses a per-chip-select register map. This posting covers the
MMIO glue, IRQ-driven transfer_one() for regular SPI (spi-mem stays polled),
spi-mem command-only and short register ops, FIFO indirect reads/writes,
SPI-NAND handling, and memory-mapped XIP through spi-mem direct mapping.

The series was exercised with SPI-NOR and Winbond W25N01JW SPI-NAND.

Changes in v2 (addressing v1 review on linux-spi):
- One complete binding in patch 1/5: spi: dt-bindings: subject prefix,
  interrupts required, num-cs 1..4, XIP/reg properties.
- (base driver): MAINTAINERS spi-dw-g2*; drop debugfs;
  dev_warn_once; scaled FIFO timeouts; IRQ full-duplex transfer_one/set_cs;
  selective ICR; mandatory named IRQs; num-cs validation; devm probe.
- (XIP): sysfs-only knobs (no debugfs); normal conditionals; no
  module_param; reject illegal continuous-mode toggles with -EINVAL.
- bitfield.h, kernel-doc section banners, unused tx_entries dropped.

Prakriti Sharma (4):
  spi: dw-g2: Add support for Synopsys DWC SSI v2.02a controller
  spi: dw-g2: Add support for indirect read and write for spi-mem
    transfers
  spi: dw-g2: Add support for SPI-NAND devices
  spi: dw-g2: Add support for memory-mapped XIP

Siddhant Kumar (1):
  spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller
    binding

 .../bindings/spi/snps,dwc-ssi-2.02a.yaml      |  191 ++
 MAINTAINERS                                   |    8 +
 drivers/spi/Kconfig                           |   21 +
 drivers/spi/Makefile                          |    3 +
 drivers/spi/spi-dw-g2-core.c                  | 2154 +++++++++++++++++
 drivers/spi/spi-dw-g2-mmio.c                  |  403 +++
 drivers/spi/spi-dw-g2.h                       |  489 ++++
 7 files changed, 3269 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
 create mode 100644 drivers/spi/spi-dw-g2-core.c
 create mode 100644 drivers/spi/spi-dw-g2-mmio.c
 create mode 100644 drivers/spi/spi-dw-g2.h


base-commit: 6ac2371c7e3134613584b34e439fd3e8f6185a6f
v1: https://lore.kernel.org/linux-spi/20261119100513.433044-1-prakriti@synopsys.com/

-- 
2.34.1

