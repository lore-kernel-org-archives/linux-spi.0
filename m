Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633921;
	b=BOj2qYwtfU8XAkXCWx/BBS/14n9b85y7nvSCld85TMyfAmX4dOcO3v1VcrcYqLyPNHOh
	 HOo8mt+OsQh5qeem1NhAfAVKB2Fo1t1X1V7mKgPPzb2uglgl1G0Kxoa0ZeEL2AJUf4nFV
	 4C1moCRZDzYdD/SaCWR7ZpkdoIH2ilWWzh9vDfrUNfNUBC0Wy9WVMk0fpQgshZArPYH47
	 dZxCjb2OcuBVUfu3xcPZVgJ16Vb54oLSMz+ALbN5lYTi2bEVKibJFn2Xbc8VDEbScIFnM
	 jIRcVIdZNhNpY8qYesIvP4jJhrGxqB/pXjNA9QWNnNXCm5ScDlzshn17Uqirg1vG/Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EXrhAnvZZuNtdN3/f+pUo7dC06WsMEE4MIvyb4ZLVio=;
	b=v6DfJwGYSDXlqBNyiZEp13FGRZXMOMxTHTra5K/SPcrbzBa21KPMYga1gyv2stklGzVs
	 NyzHilKQ1xaAxYu0bBNQelYWC2i2SgxB027FKgE6IYs3A2QGDZ8l5GdpOBmtAe0TncmLk
	 F4ZzV6L2o0z8gXTMZsZSmZZ04GJcg4tOFBroUoDZnrTK5QwBJDYeZwjIufXhrykI+s5Q1
	 +KB9Ass3x/NR4gjOSi9XZibXXToEK9lppgyq+GhL+jxJF9h2R5zV4+T3JXGqduGjgPoJk
	 rPfV67ONdU1UOWWkfw5oMqdXt8EyjhWQyIjJ9JnoI3XDvv/RdciSzx5npkmSQh6jXHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=CbUbo9EM;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=koMHwrda;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D07606A31D;
	Mon,  7 Dec 2026 08:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62D07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=CbUbo9EM;
	dkim=pass (2048-bit key) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=koMHwrda
Received: from pps.filterd (m0297265.ppops.net [127.0.0.1])
	by mx0a-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76iHaV2401051;
	Mon, 7 Dec 2026 00:58:35 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=EXrhAnvZ
	ZuNtdN3/f+pUo7dC06WsMEE4MIvyb4ZLVio=; b=CbUbo9EMjS3rO2jEuFtFAqw8
	QlJd078DVWyyCFCsGPKyuCLyw2PwBYmrnv5coAT1da9mddHoomoX5RBzZTjdGjNJ
	ufTkYeZwhAZZSoXHUDqYkZyee/+7WqnFtc9MyaUla6mNcrUJ+7XADetGXl7X/Qv7
	q+b8Y2zvNlCMLK4/31c7eNfiSIuWYkecdXp6tbsI/mgejtTK9UIw/P3HlTye9irK
	JLkQ5cZhrMWj/AB+ystZwNu6eqG5SkURIbDOBqq8lOAhabvyO0yg6Emr0Vfpc5Qt
	uL6jLLRhmnrHAGFXC+014KDh/iF51jehQMKj6+/hKOQRb4QlQws70Irqd4I9GQ==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0a-00230701.pphosted.com (PPS) with ESMTPS id 4jcjdyqx21-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 00:58:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1796633913; bh=uc3s2AZMq6I3r+Tkty0q+x2+2BBE5FXRtHc/6nOxEC4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=koMHwrdaGd9dRPsZW5O7/uc5wyu8I5gYsWBtLhlZ9SygzjQLzG91gxrABY7j1ZB7A
	 CgQWZ/gMmXevm+k8OCVVjOdSB+PN2q+XRhGuhhZQQ+0klWkuCaBWklCyGdNglVCOfT
	 jhX3uA9YAFRzSa5SenHgxDLhNSkycGoO3NYw19XdOQnnsScUax9l6Yqwf7iqcTn13o
	 qn/wa61N6zpbrGG80an8HfE9tLNBqM4Gh7+wo1DaAeV9+IMTchUubgd5hnh3fDnfWI
	 pLoI0F7DZjDUrAtyNaVjACqXWcKz21sL4tDxthqIzuLJUw6vB/xPae76ptOXQlHzP2
	 zbTgGlY3UtmvQ==
Received: from mailhost.synopsys.com (eudc-mailhost1.synopsys.com [10.213.161.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id 3CA164015C;
	Mon,  7 Dec 2026 08:58:33 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id C839AC16E3;
	Mon,  7 Dec 2026 08:57:42 +0000 (UTC)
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
Subject: [PATCH v3 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller
Date: Mon,  7 Dec 2026 14:27:24 +0530
Message-Id: <20261207085728.190151-2-prakriti@synopsys.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207085728.190151-1-prakriti@synopsys.com>
References: <20261207085728.190151-1-prakriti@synopsys.com>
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
X-Proofpoint-GUID: paspjz_3CCjnon5R1akbuf6vPAFGwJcv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfXw6iu3FiX9Lwk
 Epj5+vFZGPS9GVkYTLXJQo218uSt4ojKJjez1sSB+qP8GdGRMPgP5CripBOxpoj1W1SZcTq6kuj
 BY2VAuM6iamKpOwxR9FC3bv6kcgpOj0=
X-Authority-Analysis: v=2.4 cv=d7VgWhjE c=1 sm=1 tr=0 ts=6b16753a cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=-4-sGo8i1FcW4KD7_GeR:22 a=gEfo2CItAAAA:8
 a=jIQo8A4GAAAA:8 a=VwQbUJbxAAAA:8 a=lpjUae6zdquEEnu1D4EA:9
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNSBTYWx0ZWRfX8blh83dZVAFV
 DHzQjWIgyVU9jJ+tweXuiDwpIdG6vy1pgfKfoLqsmAtBcLPPwuCKjPT2YL2fgfuqJOWpnhPYBti
 d3IOHG+I3tAnna+1XtFMs6knoYu46qlTi3NIgXHbOrpxLgBMUKTdwF0mbXj1tSiR9iSRrvFclDm
 y6uJjc9FhY2zd4Dkl+uZec2QLwnQ08M26Vll6e7zEzeln7Kb4JkxtrKOsNJde3b4r234ihqP4kg
 TyAewspGdhkegb2aKiUjxcHJKi1o3sPfnU3GcW7UkqMI6H+D6Lv/1zWfuNwMUNGuPG4RwZKyRMm
 Fn825j+g2ZKLELJCG68/BlD6lvyzr+mI+DXbxrhOXwnUwAwq3U4ZBWXsHEXQIkJNjBZY9CsqTKX
 N+d5eooIgNJV05JsHfPmu5bC8l4M9usubrgCNa+3SgrvJgUVD1O+pVPoIahfavatjNwmnHN8DVx
 84zpcDVCeZwixilhUcg==
X-Proofpoint-ORIG-GUID: paspjz_3CCjnon5R1akbuf6vPAFGwJcv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 spamscore=0 phishscore=0
 impostorscore=0 clxscore=1015 malwarescore=0 suspectscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070025

From: Siddhant Kumar <sidkumar@synopsys.com>

Add the Device Tree binding for the Synopsys DesignWare SSI Gen2
(DWC_ssi v2.02a) SPI controller.

The schema covers the MMIO register region, an optional second region
for memory-mapped flash access, interrupt topology, clocks, chip selects,
and DMA hooks.

Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
---
 .../bindings/spi/snps,dwc-ssi-2.02a.yaml      | 142 ++++++++++++++++++
 MAINTAINERS                                   |   7 +
 2 files changed, 149 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml

diff --git a/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml b/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
new file mode 100644
index 000000000000..2cc7d9f4b104
--- /dev/null
+++ b/Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
@@ -0,0 +1,142 @@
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
+    oneOf:
+      - items:
+          - not: {}
+            description: SoC-specific compatible
+          - const: snps,dwc-ssi-2.02a
+      - items:
+          - const: snps,fpga-dwc-ssi-2.02a
+          - const: snps,dwc-ssi-2.02a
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
+    minItems: 1
+    items:
+      - description: SSI controller reference clock
+      - description: APB interface clock
+
+  clock-names:
+    minItems: 1
+    items:
+      - const: ssi_clk
+      - const: pclk
+
+  interrupts:
+    description:
+      The DWC SSI Gen2 IP exposes per-source interrupt outputs alongside a
+      combined ssi_intr. Provide either a single combined IRQ with no
+      interrupt-names, or all four named lines in the order below.
+    minItems: 1
+    maxItems: 4
+
+  interrupt-names:
+    items:
+      - const: rxf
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
+    description:
+      Number of chip selects supported by the controller.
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
+unevaluatedProperties: false
+
+required:
+  - compatible
+  - reg
+  - clocks
+  - interrupts
+  - "#address-cells"
+  - "#size-cells"
+
+allOf:
+  - $ref: spi-controller.yaml#
+  - if:
+      required:
+        - interrupt-names
+    then:
+      properties:
+        interrupts:
+          minItems: 4
+  - if:
+      required:
+        - reg-names
+    then:
+      properties:
+        reg:
+          minItems: 2
+    else:
+      properties:
+        reg:
+          maxItems: 1
+
+examples:
+  - |
+    spi@20100000 {
+      compatible = "snps,fpga-dwc-ssi-2.02a", "snps,dwc-ssi-2.02a";
+      reg = <0x20100000 0x1000>, <0x60000000 0x10000000>;
+      reg-names = "ssi_base", "xip_mem";
+      clocks = <&spi_clk>;
+      clock-names = "ssi_clk";
+      interrupts = <0 42 4>;
+      #address-cells = <1>;
+      #size-cells = <0>;
+      num-cs = <2>;
+      dmas = <&dma0 10>, <&dma0 11>;
+      dma-names = "tx", "rx";
+
+      flash@0 {
+        compatible = "jedec,spi-nor";
+        reg = <0>;
+        spi-max-frequency = <50000000>;
+        spi-rx-bus-width = <4>;
+        spi-tx-bus-width = <4>;
+        rx-sample-delay-ns = <7>;
+      };
+    };
+...
diff --git a/MAINTAINERS b/MAINTAINERS
index ce1b9e514e08..e68a4337a651 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27304,6 +27304,13 @@ S:	Supported
 F:	Documentation/admin-guide/perf/dwc_pcie_pmu.rst
 F:	drivers/perf/dwc_pcie_pmu.c
 
+SYNOPSYS DESIGNWARE SSI GEN2 SPI DRIVER
+M:	Prakriti Sharma <prakriti@synopsys.com>
+M:	Siddhant Kumar <sidkumar@synopsys.com>
+L:	linux-spi@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/spi/snps,dwc-ssi-2.02a.yaml
+
 SYNOPSYS HSDK RESET CONTROLLER DRIVER
 M:	Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>
 S:	Supported
