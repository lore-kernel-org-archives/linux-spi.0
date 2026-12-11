Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989541;
	b=rmaO1h1nQvehEPu7207resYxs1oBIYN2gDydFURhdMnHmAHjdKwCeHIdHQ3d8i99m1Un
	 oXWIQvNlP0OhPWVJWgY8TfwRBB7ViyX+77+nZLRsi4sNa3vGBCAyrwu9RXAQXRh+vT6WR
	 MWvO1ZpX4h7AFZCoUYdv+VfRa2FUh3xdNJahutW0x3cn00ZQpNoAQa0beCR/qFQnfek0T
	 0yaGWPYuD4EYGYrecEpuT1tQ5He0RglX8OddTLzgR3Kt5uEOlxqs0ZHHAbyDgSTFvO5QZ
	 UlfcUY39jRSh1xdzOlcgbGJQMRxSExsmNzxSbX0LHKdOReCLZzsVnW6F3LcpO0aY7Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989541;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IXYL9j+HmxDNdom3VLBt2Or29UB9b9o6DFZ9ZSvT3xw=;
	b=4ym6dVtTN5M3asEyh2TnlQDmpsM9Dst+/xL/7YD3rv148nSQSwNDLiKwd9eO5wM2kC91
	 MDtkivMAn5aA7vUub9xmhqwfmSErrobmvEPXUmTxk1EXfrhzmtBxHg/udGWxar3GEoPXS
	 8p7LMq6LA+6Yow/mcUTReRWyaJ7EPz0f+mxHUSnYpTImecVJkfj9+CLASmrYrFlyyHIY9
	 EFSdOrnywfKW/EVIgtTrpa5equgmFV1yofg2Hr9Xo82k/kugkb0svsrMUkllaT96YWPem
	 GOIa5OWDsNpn21/B5iabZ9bucqKCwxspZtS3BgmmKrpvgwcGwN7OwG4CBsRvWV3YoSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b="vK8UcS/g";
	arc=none smtp.remote-ip=43.163.128.54
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E385606A31A;
	Fri, 11 Dec 2026 11:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E385606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=vK8UcS/g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796989529; bh=IXYL9j+HmxDNdom3VLBt2Or29UB9b9o6DFZ9ZSvT3xw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vK8UcS/gwdeeTN4yV9q65vW897XSbtpuN9VPDH+bY8xfIuiGbhwtlWa1r6ikuo5c7
	 VwYJ5t/WCG/KbSqCy0qyhqU8oTMieUotUsIM5qn93YE5WaWa8DytUh2O44bm5A/j4w
	 lkur93lYczqpSrkxrm9smc3PrP7vuR5Z4jLZ3dK8=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id B5B17E0B; Fri, 11 Dec 2026 19:45:27 +0800
X-QQ-mid: xmsmtpt1796989527tjcnqj7we
Message-ID: <tencent_5C8B8E3C5FD312EE98D8D94495FBB5741506@qq.com>
X-QQ-XMAILINFO: Nj+lDvaLCxoMdc9KaxVayaMM4ChzTqbQABmm4YnCtFe+8zkLdLF4E7ag+Z6GHO
	 a/Q7NLeAJ7iIdu7E4OiOUlFEC9/94Tbz5oHWqOVd9cpXH67XmVwAPAR91hx1Vrl/qbpSPBKljuqX
	 3JkJO5eTN0a4MV7EuDVmHqCI2PTzgBiRPWbFveXVl4Nt7UQYWIygKeTymplokTPdPCL1tjU4jXl0
	 aIdlJZOHW6EWzf3ilFL4Td7ENoimw3GsOAC1d5+NZ5SJG716H++z7Dbej2GU7Q2bhI0dWNavAi3p
	 grn9u7yn76/TBXhVRCtR+6cnxQnvTK3IMwXK9o3SSYesLlLRFCuqyKJC+nOGpy+KWQ6RRC9k/5dY
	 +IoGPOyq18qigGyH966Z+bcWi102vH+5rc+4ploXelWXA1vdC0UhXv5NKuqM9Bdmy72w1SYS0mtk
	 rVyTMOqfVWbzfLwY53tTyoeE2Y/IERwRt/9ux4DEOkW3oZt6MIecgsTzxHMLR5+dWd/mbf7TPwyw
	 gm3ysjdntCtxaoWG6/IdoZet1d6vgOVvKTzNl0RsKpHKjHO5ZXh45oxrF4CSHkNrp6MICAZ7DXhn
	 flLjbGUAa7G+t9LmNm1pV9OT/mf43nWpvcZ4iyGbhmlMqcseoKztzBbLvFlCo4e1yQjalFp5qjSU
	 cRzPLvx+M6q9SMkWKuiEMtOyLE1n76DQPAR2y51mPFxyR+5uBIN0i0IyRT/HZdbeGp944+9Eg5Te
	 MWLLjfr9ZnPk3pTuaG05anCnNdN3ocEbM8JzlZt/NVV1dhr3iAZPF67l1qtKP5OoEcilvHsVrs2f
	 GrRdCGvAnpdS0RFoLBLjaYU4KeppMdj9DgX3zxzk9FlWbI1b//sTWSruVo5kHYh9JSLGVrqKPHuY
	 +zT1Iop1nLzBn/jbSRAJxlEjzTKc5rh6vL/nAzeSoiDH5MXs5AxPdDZykNV3p8jXDrT0Ord7T/zN
	 hZeKaHWhEjBGFpXvFTg9/wc5YqtSxFt2XRalCVdEnnslMOYuRDQkPXCereAJhW+5kSupVn98MI/5
	 pDpbOR9Z7M791witbKn7OJia2m78LSUzlMWXN7oykJTyAFD2Oc01UC621OPUQ=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Shuai Liu <847807867@qq.com>
To: linux-spi@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Cc: broonie@kernel.org,
	ojeda@kernel.org,
	dakr@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 1/4] rust: helpers: add SPI helpers
Date: Fri, 11 Dec 2026 19:45:23 +0800
X-OQ-MSGID: <20261211114526.3767810-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_2480D8EDC49EBB843429CBBD3C58D309AE06@qq.com>
References: <tencent_2480D8EDC49EBB843429CBBD3C58D309AE06@qq.com>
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

Add C helpers for the SPI functions that are `static inline` in C and
therefore cannot be accessed from Rust directly: spi_unregister_driver(),
spi_message_init() and spi_message_add_tail().

The helpers are guarded by CONFIG_SPI, since the SPI core functions they
call are not available when SPI support is disabled.

Also include <linux/spi/spi.h> in the bindgen bindings helper, so that
the Rust side can access the SPI data types.

Signed-off-by: Shuai Liu <847807867@qq.com>
---
 rust/bindings/bindings_helper.h |  1 +
 rust/helpers/helpers.c          |  1 +
 rust/helpers/spi.c              | 26 ++++++++++++++++++++++++++
 3 files changed, 28 insertions(+)
 create mode 100644 rust/helpers/spi.c

diff --git a/rust/bindings/bindings_helper.h b/rust/bindings/bindings_helper.h
index 3791af0aadc7..eb200701fd76 100644
--- a/rust/bindings/bindings_helper.h
+++ b/rust/bindings/bindings_helper.h
@@ -89,6 +89,7 @@
 #include <linux/security.h>
 #include <linux/serdev.h>
 #include <linux/slab.h>
+#include <linux/spi/spi.h>
 #include <linux/sys_soc.h>
 #include <linux/task_work.h>
 #include <linux/tracepoint.h>
diff --git a/rust/helpers/helpers.c b/rust/helpers/helpers.c
index d62c7be1ca7b..4afae93e6d81 100644
--- a/rust/helpers/helpers.c
+++ b/rust/helpers/helpers.c
@@ -97,6 +97,7 @@
 #include "serdev.c"
 #include "signal.c"
 #include "slab.c"
+#include "spi.c"
 #include "spinlock.c"
 #include "string.c"
 #include "srcu.c"
diff --git a/rust/helpers/spi.c b/rust/helpers/spi.c
new file mode 100644
index 000000000000..179a90e014e0
--- /dev/null
+++ b/rust/helpers/spi.c
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#include <linux/spi/spi.h>
+
+#ifdef CONFIG_SPI
+
+__rust_helper
+void rust_helper_spi_unregister_driver(struct spi_driver *sdrv)
+{
+	spi_unregister_driver(sdrv);
+}
+
+__rust_helper
+void rust_helper_spi_message_init(struct spi_message *msg)
+{
+	spi_message_init(msg);
+}
+
+__rust_helper
+void rust_helper_spi_message_add_tail(struct spi_transfer *t,
+				      struct spi_message *msg)
+{
+	spi_message_add_tail(t, msg);
+}
+
+#endif
-- 
2.43.0

