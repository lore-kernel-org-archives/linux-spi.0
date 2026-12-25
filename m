Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174825;
	b=3KHcFWKGkXd4l7h0CZDn9hKHxc9l815UhJeShJ2+7gWvlID86ckIxM7aXgp0XqPTfrKC
	 2y3K6SaMzPnlo1maiEtAfd+G3gp/bWzSS+JxJrCu8l2hQT3zLf099xo/JSsN8c78RRWN1
	 r9pzGWsZd4dUTEH7jO78inVcWIucOBiXQA58qAO8lRhIh5jscBlC73fSi+RTmAgfYjp/m
	 F1yK12KzjSSLDh92sB4qWvMJ4sLpsKL4sOu7H22syLP/pjOYmSXV9B8kZHC/buzOY1i/k
	 CNcxCUbmEQM+V/xTRYdsDit/rPtZWNjx8HP/jZ9cbBqV70jn51jOLLRbUdKzVkf+ONQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174825;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ocGg1N65GI4zWuLdpqSJyL21fYiN7PryE2jDkQgiVgE=;
	b=bqPZxGJIQn2pIutuE6uYAnwBLLOIg5hzLStLn0Bncvq0rvnCf19TwRwFy30Vgta0Dw2u
	 e/PLlGRjgz7VhZBRXSbuiIeT0YNWl4cs3jH/NOYuCM6je/rjiJSMf5G2fyX/vXU8GNXUQ
	 cDwAh4XtFDp/vfwCv8q2sySJFkk0ue5gJ++SbRcKeGNcKOSw3NvG+dpb+Mzp0ABP/zfuk
	 9KkaADAz/MwejEjsxsNhBrFNPpSkVLmlnT5bh4DpthzbW8JGj0oUTQEi2MUmCBe99kEPA
	 y3nObdGMFTZ6p6/js1dXhgpHMVOSoOfb+jEaaI8VYu6d4Vc9KxR6WEwlqIqbPI+pEeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=tbvFwVG1;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=RvIqMsOc;
	arc=none smtp.remote-ip=148.163.156.19
Received: from mx0a-00230701.pphosted.com (mx0a-00230701.pphosted.com [148.163.156.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 607B8606A326;
	Fri, 25 Dec 2026 05:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 607B8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=tbvFwVG1;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=RvIqMsOc
Received: from pps.filterd (m0297266.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40CYX700644;
	Thu, 24 Dec 2026 20:59:56 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=ocGg1N65
	GI4zWuLdpqSJyL21fYiN7PryE2jDkQgiVgE=; b=tbvFwVG1QJ1485TUY467+8+z
	WrYitWCqVAgq19zcFL/3KS5OF/b8X/uKxzQJcrKt6UD4NKUOLmADuM3YJhMNFnG7
	E0WV+13UVpT/SRNf0OpF+Cq00WsPi29IzhG+1ujbOoUencCCJnhloai4jcMIOJsl
	+Y1mOQ7RLN9r3eSKVV5htqJp8BGgjqAwM6L+9QOyu2i7PI1CA2mnrWjEjz4+huxB
	FgXXL8pYeUp/fOEWOlbQ5YEwCtXQa4FrzmSGiSbS1SINBFcYjSVgeY/7ZrQ4MVcT
	eGCwz/qerU9Bd2TUkTUEDvsG6u7wQ/N5BPGBTna0LgwCN18iuj8Ef2YPikMYxQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jryhjvept-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 20:59:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1798174795; bh=STlKZEVnuWGc56Y9P1/8v6ksSu3y5Bw/VEMrIzBkXFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RvIqMsOckB5p1w7/C2+Snix72/GaR/34u3chec3dXnkTFBF5EDWiJ7VxteCexsfgC
	 KYRrydwKD4FD0N5DTqBNmkwnHq38SjVrzWU3zzQvKNIKZK9i/bt6OrEQAyliX/TRR2
	 QIhmtJogZpeVZRIx9oYNhix9lLiBUomrgbj5+I3BmWiJ/n1+3Nfacwpj/0P7C5UXUR
	 4/yziq5Nhh5jW1Lc/94ZYVuqFz6s8guzGx1SIz+W1faiMqr36fijh/0mpFE5MN8Q6w
	 kcvXW4xTADI3MIcEfiSEDgFwNl1xlrvPi/extnUcGWpLP3yQdiYoSpEje7dhPIiHdF
	 YmHrnZnVG/VlQ==
Received: from mailhost.synopsys.com (eudc-mailhost2.synopsys.com [10.213.161.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 2336A401A0;
	Fri, 25 Dec 2026 04:59:55 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 5CD69C028C;
	Fri, 25 Dec 2026 04:59:51 +0000 (UTC)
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
        Prakriti Sharma <Prakriti.Sharma@synopsys.com>,
        Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v5 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller
Date: Fri, 25 Dec 2026 10:29:11 +0530
Message-ID: <20261225045916.410247-2-prakriti@synopsys.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261225045916.410247-1-prakriti@synopsys.com>
References: <20261225045916.410247-1-prakriti@synopsys.com>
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
X-Proofpoint-ORIG-GUID: sDrRKfUg7d3C5m3l5jEnJca0aBXGgsuX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOSBTYWx0ZWRfX+SdCKzLjvq7h
 u37Wt9msc8yytcMmyD/YsY6TM3ARDPwHn5ifj+2Ct+AWinhuZODz8tkf2sScUfW0ASQFh2sls7C
 3hZvvST/AU4xz+UTkQhtrzdGfMR+Wb4=
X-Authority-Analysis: v=2.4 cv=FKOOVOos c=1 sm=1 tr=0 ts=6b2df84b cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=Wo6YDfOMAEstGd-0DxeT:22 a=gEfo2CItAAAA:8
 a=jIQo8A4GAAAA:8 a=XYAwZIGsAAAA:8 a=XH0FmAvwQ1DaHeVQkcUA:9
 a=sptkURWiP4Gy88Gu7hUp:22 a=E8ToXWR_bxluHZ7gmE-Z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOSBTYWx0ZWRfX6+ITIHK83Du+
 1ES33glHNY2GPQntInBgJ6u2XmDDVhXykdFBgZyBpS7RyP4MDSf3pvH15KdPk1lQpvL7MkvHnPi
 bxl2xfUCUGpCbSOJ/Q1fbARhLPG2vqMklvaK1gGsfOMt2WeRmkb+/9/ozQI6pwJjPYR/iKZl46G
 48vr6i5c1h0JjVncojmN7DtVUCpPEXPdyHPgaHGz20nWHo6vzuSGyrSGC19uy5Y+SmwibQda0cZ
 Av+PTYXs5awwJPrmnGxpJjk9QgS1NNCgSjTj8w+NdXAU9LhZIDzErz7+3YQNeE47G6Fh24NZ84q
 9eweru4S8cQ8zs374HmLGacSqpHAzzM9tZRrDFyb3COnpjNtr+snj4JzEG/fWd58TgC8VBrkKfi
 YSJOjZ28xCSB+PAJF4r4NYPZxYcMis8G1qXbWkW9mMwj6A9goKv4wREa668WyR5yQ5UTkbr2t/d
 OTtHW+s7KpWvSGdIc4g==
X-Proofpoint-GUID: sDrRKfUg7d3C5m3l5jEnJca0aBXGgsuX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 suspectscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1011 classifier=typeunknown
 authscore=0 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612250019

From: Siddhant Kumar <sidkumar@synopsys.com>

Add the Device Tree binding for the Synopsys DesignWare SSI Gen2
(DWC_ssi v2.02a) SPI controller.

The schema covers the MMIO register region, an optional second region
for memory-mapped flash access, interrupt topology, clocks, chip selects,
and DMA hooks.

Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 .../bindings/spi/snps,dwc-ssi-2.02a.yaml      | 134 ++++++++++++++++++
 MAINTAINERS                                   |   6 +
 2 files changed, 140 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml

diff --git a/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml b/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
new file mode 100644
index 000000000000..7596bf56aba8
--- /dev/null
+++ b/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
@@ -0,0 +1,134 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spi/snps,dwc-ssi-2.02a.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Synopsys DesignWare SSI Gen2 SPI Controller
+
+maintainers:
+  - Siddhant Kumar <sidkumar@synopsys.com>
+  - Prakriti Sharma <prakriti@synopsys.com>
+
+description:
+  The Synopsys DesignWare SSI Gen2 (DWC_ssi v2.02a) is an enhanced SPI
+  controller featuring per-chip-select register banks, dedicated CS control,
+  and support for Standard/Dual/Quad/Octal SPI modes with DDR capability.
+
+properties:
+  compatible:
+    items:
+      - const: snps,fpga-dwc-ssi-2.02a
+      - const: snps,dwc-ssi-2.02a
+
+  reg:
+    minItems: 1
+    items:
+      - description: SSI controller register space
+      - description: XIP memory-mapped window for direct flash access
+
+  reg-names:
+    minItems: 1
+    items:
+      - const: ssi_base
+      - const: xip_mem
+
+  clocks:
+    items:
+      - description: SSI controller reference clock
+      - description: Register interface clock (APB pclk or AHB hclk)
+
+  clock-names:
+    items:
+      - const: ssi
+      - const: bus
+
+  interrupts:
+    description:
+      Either the combined interrupt, or the four per-source interrupts
+      (RX FIFO full, TX FIFO empty, TX FIFO almost full, write status fail).
+    minItems: 1
+    maxItems: 4
+
+  interrupt-names:
+    minItems: 1
+    items:
+      - enum: [combined, rxf]
+      - const: txe
+      - const: txaf
+      - const: wsf
+
+  resets:
+    maxItems: 1
+
+  num-cs:
+    minimum: 1
+    maximum: 4
+    default: 4
+    description:
+      Number of native chip select lines. Further chip selects can be
+      added with cs-gpios.
+
+  dmas:
+    items:
+      - description: TX DMA Channel
+      - description: RX DMA Channel
+
+  dma-names:
+    items:
+      - const: tx
+      - const: rx
+
+dependentRequired:
+  dmas: [dma-names]
+
+unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - interrupt-names
+  - "#address-cells"
+  - "#size-cells"
+
+allOf:
+  - $ref: spi-controller.yaml#
+  - if:
+      properties:
+        interrupt-names:
+          contains:
+            const: combined
+    then:
+      properties:
+        interrupts:
+          maxItems: 1
+        interrupt-names:
+          maxItems: 1
+    else:
+      properties:
+        interrupts:
+          minItems: 4
+        interrupt-names:
+          minItems: 4
+
+examples:
+  - |
+    spi@20100000 {
+        compatible = "snps,fpga-dwc-ssi-2.02a", "snps,dwc-ssi-2.02a";
+        reg = <0x20100000 0x1000>, <0x60000000 0x10000000>;
+        reg-names = "ssi_base", "xip_mem";
+        clocks = <&ssi_clk>, <&apb_clk>;
+        clock-names = "ssi", "bus";
+        interrupts = <0 42 4>;
+        interrupt-names = "combined";
+        #address-cells = <1>;
+        #size-cells = <0>;
+        num-cs = <2>;
+        dmas = <&dma0 10>, <&dma0 11>;
+        dma-names = "tx", "rx";
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index ce1b9e514e08..661b5e63c742 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27304,6 +27304,12 @@ S:	Supported
 F:	Documentation/admin-guide/perf/dwc_pcie_pmu.rst
 F:	drivers/perf/dwc_pcie_pmu.c
 
+SYNOPSYS DESIGNWARE SSI GEN2 SPI DRIVER
+M:	Prakriti Sharma <prakriti@synopsys.com>
+M:	Siddhant Kumar <sidkumar@synopsys.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
+
 SYNOPSYS HSDK RESET CONTROLLER DRIVER
 M:	Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>
 S:	Supported
