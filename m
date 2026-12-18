Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577898;
	b=LwugFbcePDJwcT7X867xtrN5IFn3SvJLX0lNURw0xD9ieuyEsgP8Au4K820Evikgbdms
	 Fmc+irBTR/T/o5DeTiyWDkc+9cFUgQPpcGxH71pwxen1sx5orrTxG4Pm/w4dMzBJkzX9z
	 ZyIlh44Cd5MAh4EIEqU240QbbrQHvx9L4gZVDRqSnw2NW8kwADqSsdBvqMq1FLAHycrsk
	 h82sDhNkdH/MCmF4jMdR57Setjg5JH1Se0KsVcA391eGoDAz9m5Sm8FgeuVlWIxD6H5FA
	 oQTrGGZte4zoeCvOgrt9pAfZ7l030fytPuR5ACqHxnMk6BoP2EA44ltxk7tWfLAidKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-SNPS-Relay:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qysyDAtJXmb+0ByUMZ80Fbq3rMNYapl+cRr9QwJ70H0=;
	b=VraAPcbufh+z4izzK+li0QWE4sM2134xifyGdQDEK7f3iwoyNpLd6XPDJk9lgKmfoowX
	 DPxkh8IJ5jNx8d+fbnDwbJyVu7cL0LrdgnxgMYvHldrjov6h0i2Sg5wywAZav1nTCPqW0
	 ar2ZLAwSNPN0izMXZ8K/u5UX2Uj+fIywmIIvxLHeuMsqCkBoSEab88bTgL2LRwQ/jFvO7
	 Qe01jwX2vr3JnaNEFp5kZkiV4Tdjg2Ui6rN/ICAgennaaTapqATgzwXyLzKUhFpFwHRuZ
	 8vx1ZFtsNUmywgKh+KIAr+d06EMHP/Z9V1iOkvfT2qbaos6MJBUez+WHylgFkKe24Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synopsys.com;
	spf=pass smtp.mailfrom=synopsys.com;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=vwO19Zbn;
	dkim=pass header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=a56mfkPi;
	arc=none smtp.remote-ip=148.163.158.9
Received: from mx0b-00230701.pphosted.com (mx0b-00230701.pphosted.com [148.163.158.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5CA3606A32E;
	Fri, 18 Dec 2026 07:11:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5CA3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=synopsys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synopsys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=pfptdkimsnps header.b=vwO19Zbn;
	dkim=pass (2048-bit key, unprotected) header.d=synopsys.com header.i=@synopsys.com header.a=rsa-sha256 header.s=mail header.b=a56mfkPi
Received: from pps.filterd (m0098572.ppops.net [127.0.0.1])
	by mx0b-00230701.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3dV263308843;
	Thu, 17 Dec 2026 23:11:32 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=synopsys.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pfptdkimsnps; bh=qysyDAtJ
	Xmb+0ByUMZ80Fbq3rMNYapl+cRr9QwJ70H0=; b=vwO19ZbnGeHf04iAEONkWnw5
	M9UjempqTTTPx9AB8m2WIuunfOMBqDF6SqnDlT6sP5U7c7R54/upeSm6lFGkSB4D
	llpqqxO+FNyjh3lE2NSv8DhJQnwQAKOaIakjetbZ6RFi+s72CEkdgdlHMHCxy1+Y
	5525h9GUFnEu+OdGbs8keIjyEy3kq4s5gAbhvkYM+ebAtdcOgOYgebwADms2zx0D
	48A11lEdvU0UfwTRLjOeu42ltNMwfnXOwxRZjFGA1VQaHvQ0PZGkUx8xvUOwb1xA
	Fzf6dMjwOomMz6BXS2/p+lVlAgxk75v+dd50d+AyTmpIR1G5Amboz+M9d8Mjww==
Received: from smtprelay-out1.synopsys.com (smtprelay-out1.synopsys.com [149.117.87.133])
	by mx0b-00230701.pphosted.com (PPS) with ESMTPS id 4jmp2mb0dg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 23:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=synopsys.com; s=mail;
	t=1797577891; bh=7LzbrRYlL1VGenNOxDqz8cR4jiIGSr82DvF1xv8O1Ws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=a56mfkPiElE/VTovsqbEj0DqmU6cANA+ch2wUtzydTtUUH5kM2IP/cyYB2ZUlIkTC
	 knKnx3XIvbfeJvj5XmAD7LAdRZuhoh7oihKoG025G8qhmv6t9iQsvkRs/zEQMoUIRQ
	 8rWWblCSEGlFKskm8VlF+WWu9mJO8jPsRNp5oHVJzkgEgifb0OJt4KsBiZeOJ92+YM
	 Gt2T8rGsQasnwuLpjXSGYsD88EwswC7WOKo0ZevIEbHKSoJF14An90LxsoM/aoVM5a
	 2Xo9kEOlne6x8fZszkhoQk+X9QHjHn0h/cm5MIErJXmFZmnXPA/igWd89OEeYE86NR
	 03sKsZlsbYA4g==
Received: from mailhost.synopsys.com (eudc-mailhost1.synopsys.com [10.213.161.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits)
	 client-signature RSA-PSS (2048 bits))
	(Client CN "mailhost.synopsys.com", Issuer "SNPSica2" (verified OK))
	by smtprelay-out1.synopsys.com (Postfix) with ESMTPS id D7313401AC;
	Fri, 18 Dec 2026 07:11:30 +0000 (UTC)
Received: from prakriti-VM.internal.synopsys.com (unknown [10.150.13.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(Client did not present a certificate)
	by mailhost.synopsys.com (Postfix) with ESMTPSA id 76B46C1739;
	Fri, 18 Dec 2026 07:11:27 +0000 (UTC)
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
Subject: [PATCH v4 1/5] spi: dt-bindings: snps,dwc-ssi-2.02a: Add DWC SSI v2.02a controller
Date: Fri, 18 Dec 2026 12:40:43 +0530
Message-ID: <20261218071053.127477-2-prakriti@synopsys.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218071053.127477-1-prakriti@synopsys.com>
References: <20261218071053.127477-1-prakriti@synopsys.com>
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
X-Proofpoint-ORIG-GUID: oetg0Nc3T_MNKJl_BziPQoEg9XbV29Jn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX9cbvHBB09KYG
 SkGmWRgwtciZ4zf2kcrGGV5n2tmoIsZpsgBVZngZDtmRqvxBrBYGS08kmCbKILXonGxenIa66h3
 3x5bU0qbWckUceNIU9f+JRW/V+oidPUumz6wV6DAlmS6RnmwGjPbw+K31qXHZJxmh0jVFNlib1T
 RLNXG6yYAqL0B8ILF4KWgdkYL92P6lQdhnpRDTLFaCgZauSSCyCqNkfBoALSTVIkYfiPJA/oVyM
 kas05ygVLBkd1eQCjbWff+Fm7M6MXbd4zvO60Q/SX3ZaEnUiJnaEUB6dhhus1+prctUi3jhAQyh
 MoQ4Od5d6gzMnFD3l2wu6pE3NE8hWkWlAKQzAVFDG5ISWA7hIULn+17Bk6Yvh4aFgmuUUpQqn+D
 p3azGyk5ytSpoqKwWgqeSUpuPSH3FZ6TBGfSNu5mcUDTH0GRhWpyCeI+M7RInnWhujXA6neJAWC
 rlaiycDr3KYMJ18EpCw==
X-Proofpoint-GUID: oetg0Nc3T_MNKJl_BziPQoEg9XbV29Jn
X-Authority-Analysis: v=2.4 cv=dPIzC+Zb c=1 sm=1 tr=0 ts=6b24dca3 cx=c_pps
 a=t4gDRyhI9k+KZ5gXRQysFQ==:117 a=t4gDRyhI9k+KZ5gXRQysFQ==:17
 a=pUM-KoujPXoA:10 a=qPHU084jO2kA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=tU_645BZ7FZt8VqRJtHG:22 a=jSPayVjLy6xbsuKauFBc:22 a=gEfo2CItAAAA:8
 a=jIQo8A4GAAAA:8 a=XH0FmAvwQ1DaHeVQkcUA:9 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyOCBTYWx0ZWRfX5Ghcoo4ZaadQ
 H6P7f17UiRl87TtCceEvsDxQMa528NrGkeyAztZXOQHC9uw9Z5oW/JVD1v7N4VAlRc0UDIPxZox
 g8aMN/dNI3uXHFAig4qGbxXrP0BYEU4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_active_cloned_notspam
 policy=outbound_active_cloned score=0 priorityscore=1501 lowpriorityscore=0
 malwarescore=0 suspectscore=0 adultscore=0 spamscore=0 clxscore=1015
 phishscore=0 bulkscore=0 impostorscore=0 classifier=typeunknown authscore=0
 authtc= authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612180028

From: Siddhant Kumar <sidkumar@synopsys.com>

Add the Device Tree binding for the Synopsys DesignWare SSI Gen2
(DWC_ssi v2.02a) SPI controller.

The schema covers the MMIO register region, an optional second region
for memory-mapped flash access, interrupt topology, clocks, chip selects,
and DMA hooks.

Signed-off-by: Prakriti Sharma <prakriti@synopsys.com>
Signed-off-by: Siddhant Kumar <sidkumar@synopsys.com>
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
