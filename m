Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633884;
	b=li3ObZbL9NZQ7l9xRw9AQT278rdviimsxJdqZzBXs0I4iNys61WmyJ2UJmEPZjnVIqII
	 9sq+NCRKr8rWFYQv1pP6Rxg9qLE9BtyEmVGspkqj1HSPTfDnkK5XDI9F26BqE/msKzRjF
	 zqKWPfT+zcX55CEbeTzYxjHpDpzNdKt2Fgvow981yrKjInVYZb98zz+FqCrcCqSYMvjQA
	 g9RX7ZOVcOowj/4yGvHswln30p5rfy7WORPq72lWZtnj2ZhOqiaYy3Xi5bSQ9Bvv68zbp
	 xAPfDkzgr04rIdAWId+VCi2MRWADURnOCKBQQHQSv0EFQC+nKBCuesmEp+btQYiNfSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lTEA1Un5bVu2wQnJnQe9+pSXIsDovj/KuJWaTLp0jxU=;
	b=XVB/pRYwLFOM0SbHv/GviKhG8Vv9yLcKbE6Ukw+V3rghcxx3CHIYyogDH9owt2Q8fVk/
	 xWeiUCkcm7R5vso4IJvhrXRHWlnIdNfMFK1eVabDO9nTCviHXmIZldEZy4e4P+othYVxr
	 bP0PLS62ZvCEKbm1YiR1nHF810RkdMnd9DC0DFC/Lr+X9t8JGhTIhcPFrj+DuwGO1kPN7
	 S8zjzJixXosCPQ/UslZINNKtPGpLd1IHZeUtugzP9JwyGaGFuubKklVC5WA0doKTUNfTY
	 nh4McRtB9AS2PDXx+1jQHgXt0k+yu9L4B5tKv9RxUz/kyk2rm0NcpC7S+0paP9nGxiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=rvLCe9ga;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=baEx+pUK;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45136606A31D;
	Mon,  7 Dec 2026 08:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45136606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=rvLCe9ga;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=baEx+pUK
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76iIt92401064;
	Mon, 7 Dec 2026 00:57:44 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pfptdkimsnps; bh=lTEA1Un5bVu2wQnJnQe9+pSXIsDovj/K
	uJWaTLp0jxU=; b=rvLCe9gaXi+67LP1rHpYlJXJKXGb1/bUprK7nwrWl3H/T15M
	hv2WgrCc6LgQVc3J8ekWHREMq6nnTE0syoqgYIvzS45rIlz0H2SCP3hZF/Sr1oFG
	MN7mid1kXWIAU0Z4DN1vHjXKgDg0MIjDjWJsq9Jav57DeMr2WEZxOuAwAwhY+k7Z
	tgPO96Pa5S0Cf+Ux0/BnskhCH5iDfDOcpFQeTJQv6U5JfJnIfSzmjQeOfP+1RqAW
	itXXkmjrmWQlqPdCaUEYHd0K8huTUtyyckYyaqtImBQGwccU7zPkPEsPvFeYeLQ6
	GS3bL3Hm8GuMEHW3cPxpYYua6NTpjmsWS9V/cQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.73.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jcjdyqwyf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 00:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796633863; bh=zwo/rPM8TICXJiBVrbO8dAD4NhM8cD9oCEK76xN27JU=;
	h=From:To:Cc:Subject:Date:From;
	b=baEx+pUKjvVpS+Nnq0LOQWBIRhJxm2yX8ayftjrU/3Fk5dm5nvbLTAzqN/2DjWl4K
	 aKOJJH/KXcegG/2w3kIhVJlPcF55VC7LtRFExCDF6eyZEXrK1RQYgVuGII0w32sM2e
	 BjnaVOc2dDVQ0yEdR1mAve20E+zCI+fveh9QuwhxtuYfwdamX0R50e4F9IO5AkEQ3+
	 O0OrTgIeOnZicHN26bRTNE72Q+eyOFjAA1VICbsytN1V5dT+VG9TH8htvk2/OGHPOS
	 3rsGYo/QW+JzQ1O9f6U1cma8ECtlsU0H9/ZmSAQ2ybv7vd7lXvpRUdZT5QtdMuqeob
	 kSYR41VJdf4Gw==
Received: from mailhost.synopsys.com (eudc-mailhost1.synopsys.com [10.213.161.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 9B62840655;
	Mon,  7 Dec 2026 08:57:43 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 15138C1621;
	Mon,  7 Dec 2026 08:57:38 +0000 (UTC)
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
Subject: [PATCH v3 0/5] spi: dw-g2: add Synopsys DWC SSI v2.02a controller support
Date: Mon,  7 Dec 2026 14:27:23 +0530
Message-Id: <20261207085728.190151-1-prakriti@synopsys.com>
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
X-Proofpoint-GUID: ZWHh5nPcaW9SiuINaqIZQyqPWbFoag1V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfX5LXui+dnRe8e
 MNPvKmU1iNtNCcSy1GDZ3zGUKrZTZV/XwpF0tmCUJBLXKaxbgpNIr0v9PesM6mqvlui9Tpolzbf
 H2xXtzkla+CQh6J8hPsIFuEOy4+TDnk=
X-Authority-Analysis: v=2.4 cv=d7VgWhjE c=1 sm=1 tr=0 ts=6b167508 cx=c_pps
 a=8EbXvwLXkpGsT4ql/pYRAw==:117 a=8EbXvwLXkpGsT4ql/pYRAw==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22 a=VwQbUJbxAAAA:8
 a=jIQo8A4GAAAA:8 a=ET7ZyyFwDMN7Q2NhU90A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfXzow2ZeAtXQPy
 CLTVfPE5lomnO6VXRMaBrKSMSUC4mAgyS6cJUmrXd6rZxmBzZwWCR0QlLgPszmTUgmqOts8PBGB
 yTrC5fbu0aGGT0zYLnOwp9vXsiXm8lQiuoA+w40FMjEZcv99154bkl1/lMC7PPeZPXVHkWWHX/R
 pBI94Yl36l7TK8Tu9ZKdtmgDnKVDnItlPBICMIg4uSqwCdoJjg+z0ew68W2PCYdKCxms5DAlBCb
 t2dxQNzUfG/M2kGkwqXSwPBk5x11F5eLqkNOdDfWsrz0QxSEQuzBU+63kZvI63hkM1kJ691qRgU
 RdylgGyY5F3uePt6mdLJ7gkxjHviwdQxr4mnKAnyzlmG9fGohKH5vLG1gs8GhGu7XcG1arAsODu
 cVtV6N3f80Wgsm/9LX+hGMxAAz495/ospJp3yIFiQ0PgJyubkdo0bTOhEVTkHoFmwXqXPBC/hVH
 KD95gEc+pn8o3gC+wFg==
X-Proofpoint-ORIG-GUID: ZWHh5nPcaW9SiuINaqIZQyqPWbFoag1V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 phishscore=0
 impostorscore=0 clxscore=1015 malwarescore=0 suspectscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070025

Add a driver and Device Tree binding for the Synopsys DesignWare SSI Gen2
(DWC_ssi v2.02a) controller.

The controller uses a per-chip-select register map. This posting covers the
MMIO glue, IRQ-driven transfer_one() for regular SPI (spi-mem stays polled),
spi-mem command-only and short register ops, FIFO indirect reads/writes,
SPI-NAND operation checks, and memory-mapped XIP through spi-mem direct
mapping.

The series was exercised with SPI-NOR and Winbond W25N01JW SPI-NAND.

Changes in v3:

Binding:
- Drop '|' blocks and "binding" from the subject.
- interrupt-names is the fixed list rxf, txe, txaf, wsf (all four, or
  one combined IRQ without names).
- Drop the controller rx-sample-delay-ns; the per-device value stays on
  the SPI child nodes. Drop patternProperties.
- compatible: SoC-specific string with the IP fallback ("not: {}"),
  plus a Synopsys validation entry used by the example.
- Drop the snps,xip-* properties; XIP follows the xip_mem reg entry.

Driver:
- Wait for TX FIFO empty and !BUSY before ending a transfer.
- Add handle_err; serialize the IRQ handler across per-source IRQ lines;
  require all four named IRQs when interrupt-names is present; propagate
  -EPROBE_DEFER.
- Set ctlr->max/min_speed_hz; never program BAUDR=1 in transfer_one().
- Advertise .no_cs_assertion; size standard-SPI ops to one FIFO fill so
  they always use the TR framing.
- indirect write: fill the FIFO before asserting CS.
- supports_op: accept x-0-x reads; require multi-wire cmd/addr phases to
  match the data width (single SPI_FRF); reject >4-byte addresses and
  >31 dummy cycles; key data checks off data.dir.
- XIP: route NOR page programs through the FIFO path instead of a
  per-byte XIP write with driver-issued WREN; keep dummy cycles as
  WAIT_CYCLES when they cannot be folded into the address; check
  wait_idle; lock sysfs stores against dirmap use; document the sysfs
  ABI.
- binding: clocks before interrupts.
- Drop smp_wmb(), an unused caps field and a redundant of_alias_get_id().

Sashiko points not changed:
- SPI-NAND post-CS delay: kept. Without it, ID and feature reads fail on
  W25N01JW Flash.
- CPOL/CPHA on the spi-mem paths: kept in mode 0. The databook only
  allows mode 0 with BAUDR=1 and RXDS sampling, and DDR only in modes
  0 and 3. transfer_one() still honours spi->mode.
- Mixed STR/DTR operations stay rejected, as a deliberate limitation.
- Per-byte SPI-NAND XIP Program Load: the write dirmap uses spinand's
  update_cache template, which is built with reset = false, i.e. Random
  Program Load (0x84/0x34/0xc4). That does not reset the page cache.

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
 .../bindings/spi/snps,dwc-ssi-2.02a.yaml      |  142 ++
 MAINTAINERS                                   |    9 +
 drivers/spi/Kconfig                           |   21 +
 drivers/spi/Makefile                          |    3 +
 drivers/spi/spi-dw-g2-core.c                  | 2128 +++++++++++++++++
 drivers/spi/spi-dw-g2-mmio.c                  |  373 +++
 drivers/spi/spi-dw-g2.h                       |  488 ++++
 8 files changed, 3195 insertions(+)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-spi-dw-g2
 create mode 100644 Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
 create mode 100644 drivers/spi/spi-dw-g2-core.c
 create mode 100644 drivers/spi/spi-dw-g2-mmio.c
 create mode 100644 drivers/spi/spi-dw-g2.h


base-commit: 6ac2371c7e3134613584b34e439fd3e8f6185a6f
