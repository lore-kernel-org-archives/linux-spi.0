Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022147;
	b=TzOWvTrfllB+18PMBPEGLHIyUqzK2RKEG+aWP5CUx0UiaDrzFJNQgMqO1h8nKcWhI9r7
	 6x8fDW7HvPqlwlHV2jq3/QbRGYupFKWSWnWZo1EameXxFI31y3F+6QD2MudPdSm9xo9X8
	 FlwVAswo7fuHt3NJyHO3nVDBa7LnxYbLZlf7vdIuVXfc5bcHm3EslUQ5VeGHVXBdUfjs3
	 cZD11hpOOGQg09zfLysrxsK9XTC/FKX9j1JhiWm8OHZroAcSLftJN+sGqhBu5P5A454E7
	 4L3pHx6JFtoYXVnFjbOVgJin6xIBqgWKDVsXPLtulxGheOhX1JsgLG5sDcJu8tChNoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7vikGlwmFFEH+xRs6S+V4adAHTrP/DV4XyGO94qFubM=;
	b=UKRwGO078wfbGS86Z9KY+f2NPUOClXrFsVmF8FhpZy5k+/EYUU6u7EFUNEbAokhtiruy
	 87wINZvZ/cWAntDlWyjrVTMJZ0QW7s7pCD3r5IZGI+jcy2+H/hQSlF0YgSZpqWcRr9tFx
	 kQrC9sx61Q/MakhtjxxAF+MMGlkNVAXltxhp6fE2GXkPm3RiBBugaGfvsiqqdY8zEPup7
	 8SG/BQuA+/ZshgchTIZWy//59etX0bRWKomqdeBUasWfoLfDUaskOzIFC+os9Wpw+fSyq
	 eViKr0KJjf9bctdW+W+5OeerTDOKuii5j8bahzT80DWU11odEiWkNDAB4UtWEJFiupA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUxNExhh;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56365606A33A
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 20:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56365606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUxNExhh
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc2bef5e0bso7287935e9.0
        for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 12:49:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797022146; x=1797626946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7vikGlwmFFEH+xRs6S+V4adAHTrP/DV4XyGO94qFubM=;
        b=dUxNExhh9em5/nUAXwa9GYffqDEA/yrpmgnCKqebDiEDZIzFKA6+WFzkLBbLBo9HFn
         pXyUd6LN7BMsWZxrofexPgOM0YxyUc5OWiEpBz/l6cUWN1Y/SCxBwv/ombXEpaCt/LG3
         utdysrMBG2YlLJDd6Ua/QLt3YF6sFZRQJI4JbbHFcHaW7Vciyv8cEc6ls8P36P/LEdRx
         YcT+jJeVHG1vf6XsKlScQRhhiATXq+lOpwWF5LQr/x9SzhYE1Rn59HejXFjfDjrqOURZ
         qIGI+aZGF/h49ni/ueNwlihTXHdcQT2IUtHaMTNZZDtSn2IQbNw2rbBtXt/Trhk0Of0E
         ZjqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797022146; x=1797626946;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7vikGlwmFFEH+xRs6S+V4adAHTrP/DV4XyGO94qFubM=;
        b=do/93JwQDGXIxwxiO4MQWZOPbEtIy6cKCLjaZzZLXAexCA61OKASUhN8/riivp9DgX
         dCkAB7owXNK90Ua7hg3HVNwXm+1kiYxTc+THfX3GffslyvV9jj34fD6TMFYlri1fIpKi
         kBXJ4t8j20uNT4hUykQpbkwOzfoXVgoY6lzuWxuf3IDFAX4KUKShQ6wW8yvg/PXuH/Z1
         f3lf+j4ymWff7bEqYiM1sE0iqLl5GTq42DStZErVRlnCXbBQEN1r94LDCpkqP/JptvJw
         5Y2TUaQapFAXGrhUfJ5gFNFCDhYERxyG8klu9zPjO6av4kxX/AflsdEyTqj9vEh3Bc88
         8OJw==
X-Forwarded-Encrypted: i=1; AL+hErEaz6t6ZwoA0axeOzh27TWa5JDFQq8nhDSUWYEFIRvg5EiHZ9AgTiAv+oRNFFyKSy0YWPsFvwqZK5w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wfSW5oSpQzA9UnLwHzrzX3BkZ46OE/NezYjhfCT1bXVlWfwj/
	9L0MevR4l8tMC9ahhQCftuNSHSavZ8e39hZXHi8d0731Ruyu2doU4Jj9
X-Gm-Gg: AZFdTZfU1NSBNGjpGwke5YHKJWgiwXjIHAxsaIgQzwH6J9i+oAYG3VQM9flQ5ml3dUe
	ov8nuVTnXu4t3t3nuFtnPSS+R2yWYSoWBJoB5lRPma3TMciXpp+SMH8XULHIBiFSAYldlx1NCUG
	zn/8InXjOwTcaH3NaSbsoumfmH4+2AbpVys1zSk40OUP5e5M5zbuTtPy1CmFcJfUyuwArpJipzO
	DnQhMIAKUH8CgNkypawW1osg9UDmjjUA6iQ2CQZMxwzhqnAMkEv+bTzP4hPFbFkwA25xs/DykUV
	e87ejLHvv9V0QuQjbl//Vr8S+hwj/IEO5lSg3VLl7Y1Z5Hb+rdF8JP7MteXEzr4jwMUrYg8kgsg
	FLPTlb1E3tUgzBbrDsYAV8vxokYjemqYed8pna3UvuYGvJPGEdUSWfE6Ns/9ypa4EAznlm7p+cp
	CsKQXkMR8UzlCJL4+NW0iIhP0hErM6AgyW7pBAEsrjmIaN6/to5oa66BOa8IzfivCetGvx9CSpx
	NIAolvkeb8vpTde6tP06pkiH0uP2UB1k2CW+WWL0d5IMQJzVH85PM8zdezOyypZn2ir+aI7kPdX
	BLyzzJzpwmpcxCQ+wRpSLs9IwCi9s1sxBX9nyhCJvHvF7CKykUI=
X-Received: by 2002:a05:600c:34c8:b0:4bc:587:fd64 with SMTP id 5b1f17b1804b1-4bc27b89375mr85589495e9.24.1797022145754;
        Fri, 11 Dec 2026 12:49:05 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a460e3bsm71566955e9.0.2026.12.11.12.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 12:49:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: spi: Add SigmaStar SSD20xD QSPI
Date: Fri, 11 Dec 2026 21:49:01 +0100
Message-ID: <20261211204902.2497797-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
References: <20261211204902.2497797-1-angelo.compagnucci@gmail.com>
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

Add the binding of the controller of the boot SPI flash of the
SigmaStar SSD201 and SSD202D.

The controller has one register range, with the FSP command engine and
the QSPI read settings, and a memory-mapped window for reads.

It has one interrupt, raised when an FSP command ends.

It has two clock inputs:
- The SPI clock, from the PM domain. It is the flash clock (SCK).
- The clock of the read window, from CLKGEN. With this clock off, FSP
  commands still work, but a read from the window hangs the bus.

Add the binding to the MStar/SigmaStar platform entry of MAINTAINERS.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 .../bindings/spi/sstar,ssd20xd-qspi.yaml      | 70 +++++++++++++++++++
 MAINTAINERS                                   |  1 +
 2 files changed, 71 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml

diff --git a/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml b/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
new file mode 100644
index 0000000000000..fd33dee946023
--- /dev/null
+++ b/Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
@@ -0,0 +1,70 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spi/sstar,ssd20xd-qspi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: SigmaStar SSD20xD SPI flash controller
+
+maintainers:
+  - Angelo Compagnucci <angelo.compagnucci@gmail.com>
+
+description:
+  The controller of the boot SPI flash. Commands go through a small
+  command engine (FSP). Reads can also go through a memory-mapped window,
+  with data on 1, 2 or 4 lines.
+
+allOf:
+  - $ref: /schemas/spi/spi-controller.yaml#
+
+properties:
+  compatible:
+    const: sstar,ssd20xd-qspi
+
+  reg:
+    items:
+      - description: FSP and QSPI registers
+      - description: Memory-mapped flash window
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: SPI clock, the clock of the flash (SCK)
+      - description: Clock of the memory-mapped read window
+
+  clock-names:
+    items:
+      - const: spi
+      - const: mmap
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    spi@1f002c00 {
+        compatible = "sstar,ssd20xd-qspi";
+        reg = <0x1f002c00 0x400>, <0x14000000 0x1000000>;
+        interrupts = <GIC_SPI 5 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&pm_spi_clk>, <&spi_clk>;
+        clock-names = "spi", "mmap";
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        flash@0 {
+            compatible = "spi-nand";
+            reg = <0>;
+            spi-max-frequency = <54000000>;
+            spi-rx-bus-width = <4>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index ac2d63d9a085e..609b3f96bb69a 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3326,6 +3326,7 @@ T:	git https://github.com/linux-chenxing/linux.git
 F:	Documentation/devicetree/bindings/arm/mstar/*
 F:	Documentation/devicetree/bindings/clock/mstar,msc313-mpll.yaml
 F:	Documentation/devicetree/bindings/gpio/mstar,msc313-gpio.yaml
+F:	Documentation/devicetree/bindings/spi/sstar,ssd20xd-qspi.yaml
 F:	arch/arm/boot/dts/sigmastar/
 F:	arch/arm/mach-mstar/
 F:	drivers/clk/mstar/
-- 
2.53.0

