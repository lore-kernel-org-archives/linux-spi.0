Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989541;
	b=GGzJw24ghnJA1CXvZC/lZdhOo2EmIB6bAzz9STWhRsrzLk9k11AFuAdMckiOeUPlIzkj
	 aRjDfClF04pFDknAZjBy7vLbvXwmnNuhYsSicRZtku1tRWrYPrrMbP4cVow5omYTPTKnd
	 H7meUSF1GZD3ieQ1NifAyHzy7ltQZXPC6xmnwiCT/Fdp9DFk8tzMmIs7UK2bVrXnRc3/7
	 ff3tZ3+/dMkPJTkZOmz39B5t3y7Oq2rG+X+C0GbFQ7D6feWTqSAJ9lM1YF6QeZXmDY6+e
	 iE4UZt1tvGKNHspTJH5ie+iGFoWBMtwZbr5CprgXmC/AMUN0NJiJwlJhKPIqVohEjeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989541;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4P/XyjismsoYAq/qdva8i/u1OUt31wFalq5zkOfack0=;
	b=QCCVoS9WGe03JRALUuRxTb/oA6HwrqDwERcpjDA5ocjweEWZcbvoAcSP4IShfAU0v+I1
	 ZYWxJHEzWUO8NyGixYRwSTGgCGlok2ezJnBv7ZsW6K+/1DWZei9BMw6oVSrFk+fQ1RCkY
	 bWUVIvVa3CjxB2ogxNVe+f5w83MrXYGFOz+XR13GU7EaDqE2Rj8smAvXv4spoxf8wrnnu
	 a9da/qgXULOZSHB3wtTJYBEU65+FAZCZjk3Lr8v7Q3vRpyWYeOFW/TiFzOcN/IpH7kmt7
	 HsLGdRFyp1KgAbJ8kxheaNYmmek1OoMzIkv3ZUNIW+wpshDw08/noKWKKmrFzX0LZ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=OMZ9lPa1;
	arc=none smtp.remote-ip=43.163.128.48
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.48])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7ED606A327;
	Fri, 11 Dec 2026 11:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=OMZ9lPa1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796989532; bh=4P/XyjismsoYAq/qdva8i/u1OUt31wFalq5zkOfack0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OMZ9lPa1qGHUeOXofkaMxslw5szlE5hFYweqGYeZiUC5ontDbB72HDTlMhJTOrStq
	 F3PYO37x+RY1mgq7IHhrZ/VE273ybmZlLVRVd3ailylxL4Fq1Hbm7yrDXEYhE8I5Rh
	 ysj87ghFBZqo+oZxqQVIYQzqp/D7Vofkln0KuFAg=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id B5B17E0B; Fri, 11 Dec 2026 19:45:27 +0800
X-QQ-mid: xmsmtpt1796989530t59yg8dfi
Message-ID: <tencent_8DB190C88334F5E3CE88D94DF8B8634A030A@qq.com>
X-QQ-XMAILINFO: M2SvzgchpLqfFgPUkwoWOEMWVG1klnE3fjn8xm23z9RlY6VktZKnmgagT+BtMq
	 POGwiv2TpoW9GIcPqKJv8OWNjNvA4jhoDYWy4yrFa6BTJbjOsULgP925XkvGnd2QOreuY9iGVU4u
	 EzgXtZiNNm4ZbN4RIDT73rb7b3Q6eNBTN6ZItwKACvrHqnV87DDwjw3Lg3fgFpgqwZfuojUm+rsu
	 lCwI1GWE2sZJAZ2acwYpp34XecU45LoQglRDlGa4NkwZNDk0IBUeMf/Kaz3ogUqHvQJ+Lv6HA1qm
	 NRQsmjtUvCj442SM6FCj+stlj3onifKza6VJUh7P1vQlr07YGe2KtBfTYlWwquY/7Cc6o+1UqipP
	 LHMoY9VaslZGF9/XXHWP/1xcOfJD1DJZC8jLEwWHepO0x8QyUOS47Q1PYRU0YBeXV2wv4PkimvTL
	 R67dI2sbyrMdDdh9abWqBDGxxjI3vBN6ifjlqO/AtK74aa47Ixst4Usz8OkwFiLcnpRLObijWqEo
	 f59MctrlJE8qqgBq9q8njhQB94IGQMYkYOqdCifHI4Lz7cumSiyKjeKzCZGbGKK5FEH1CHpDlVQi
	 BcfSwsH8/SK9HcXcjhgln750f123rhndRAX4oB1z3xrB0C5O5LGjf1tpumnwOxNMOE1aCXz97scJ
	 gBW+bmQ8XJ7fqr/uLzmraXmQBY3vCfPWbrQ9QIeBKuYXJvu3uvqIG6X6p94CCaTSqUG0iKQC0UJd
	 J8xwPitybRdAyZPyN3Iks83P4nW8Wx4tLg73NSS9SzVUH+iMC7Qg3qzeYQzwLj5+lpy6vDWe2hHg
	 70//haIpHR+AkKNKh2zf4OXWcHUL2HiI9v8fFzvhNWcPj4DDoXa/JFZsXen7igMoD3eTjilD5cXA
	 b19nToExoix3pEU06ciytLR5B66mwEPabd4Lwuem2RRD3yaVwFf99qJ0Gt9OJBDb6cb+2KT1azpb
	 Pd7IvDcObcSSKqsshh3aENf5uu+aguvGtVmKb0VNis0J5eNr+WqtVlB/s9xryK1hBG98W9KZRjtY
	 JfQqzotxP0TmlxIzJ4/ydSEEQN9vFprwuj4386Wd9jv/rT0PNB5gc+CMatJS5/u6EMu5Y6VizsKH
	 RnZ8fAl2Tl7iTJUkspWLmRTR4C2w==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Shuai Liu <847807867@qq.com>
To: linux-spi@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Cc: broonie@kernel.org,
	ojeda@kernel.org,
	dakr@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 4/4] samples: rust: add SPI driver sample
Date: Fri, 11 Dec 2026 19:45:26 +0800
X-OQ-MSGID: <20261211114526.3767810-4-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211114526.3767810-1-847807867@qq.com>
References: <tencent_2480D8EDC49EBB843429CBBD3C58D309AE06@qq.com>
 <20261211114526.3767810-1-847807867@qq.com>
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

Add a sample driver for the Rust SPI abstractions to demonstrate their
usage.

The driver logs the device configuration on probe, and messages on
shutdown and teardown (the latter via `Drop`, which the SPI core invokes
when the driver is unbound).

Signed-off-by: Shuai Liu <847807867@qq.com>
---
 samples/rust/Kconfig            | 11 ++++++
 samples/rust/Makefile           |  1 +
 samples/rust/rust_driver_spi.rs | 68 +++++++++++++++++++++++++++++++++
 3 files changed, 80 insertions(+)
 create mode 100644 samples/rust/rust_driver_spi.rs

diff --git a/samples/rust/Kconfig b/samples/rust/Kconfig
index 31d62533ef25..f99bf52654a1 100644
--- a/samples/rust/Kconfig
+++ b/samples/rust/Kconfig
@@ -84,6 +84,17 @@ config SAMPLE_RUST_DEBUGFS_SCOPED
 
 	  If unsure, say N.
 
+config SAMPLE_RUST_DRIVER_SPI
+	tristate "SPI Driver"
+	depends on SPI=y
+	help
+	  This option builds the Rust SPI driver sample.
+
+	  To compile this as a module, choose M here:
+	  the module will be called rust_driver_spi.
+
+	  If unsure, say N.
+
 config SAMPLE_RUST_DRIVER_I2C
 	tristate "I2C Driver"
 	depends on I2C=y
diff --git a/samples/rust/Makefile b/samples/rust/Makefile
index b986b681cde5..efe04638a990 100644
--- a/samples/rust/Makefile
+++ b/samples/rust/Makefile
@@ -8,6 +8,7 @@ obj-$(CONFIG_SAMPLE_RUST_DEBUGFS)		+= rust_debugfs.o
 obj-$(CONFIG_SAMPLE_RUST_DEBUGFS_SCOPED)	+= rust_debugfs_scoped.o
 obj-$(CONFIG_SAMPLE_RUST_DMA)			+= rust_dma.o
 obj-$(CONFIG_SAMPLE_RUST_DRIVER_I2C)		+= rust_driver_i2c.o
+obj-$(CONFIG_SAMPLE_RUST_DRIVER_SPI)		+= rust_driver_spi.o
 obj-$(CONFIG_SAMPLE_RUST_I2C_CLIENT)		+= rust_i2c_client.o
 obj-$(CONFIG_SAMPLE_RUST_DRIVER_PCI)		+= rust_driver_pci.o
 obj-$(CONFIG_SAMPLE_RUST_DRIVER_PLATFORM)	+= rust_driver_platform.o
diff --git a/samples/rust/rust_driver_spi.rs b/samples/rust/rust_driver_spi.rs
new file mode 100644
index 000000000000..0aecda8293e0
--- /dev/null
+++ b/samples/rust/rust_driver_spi.rs
@@ -0,0 +1,68 @@
+// SPDX-License-Identifier: GPL-2.0
+
+//! Rust SPI driver sample.
+
+use kernel::{
+    device::Core,
+    of,
+    prelude::*,
+    spi, //
+};
+
+struct SampleDriver;
+
+impl Drop for SampleDriver {
+    fn drop(&mut self) {
+        pr_info!("Unbind Rust SPI driver sample (dropped).\n");
+    }
+}
+
+kernel::spi_device_table! {
+    SPI_TABLE,
+    <SampleDriver as spi::Driver>::IdInfo,
+    [(spi::DeviceId::new(c"rust_driver_spi"), 0)]
+}
+
+kernel::of_device_table! {
+    OF_TABLE,
+    <SampleDriver as spi::Driver>::IdInfo,
+    [(of::DeviceId::new(c"test,rust_driver_spi"), 0)]
+}
+
+impl spi::Driver for SampleDriver {
+    type IdInfo = u32;
+    type Data<'bound> = Self;
+
+    const SPI_ID_TABLE: Option<spi::IdTable<Self::IdInfo>> = Some(&SPI_TABLE);
+    const OF_ID_TABLE: Option<of::IdTable<Self::IdInfo>> = Some(&OF_TABLE);
+
+    fn probe<'bound>(
+        sdev: &'bound spi::Device<Core<'_>>,
+        info: Option<&'bound Self::IdInfo>,
+    ) -> impl PinInit<Self, Error> + 'bound {
+        let dev = sdev.as_ref();
+
+        dev_info!(dev, "Probe Rust SPI driver sample.\n");
+        dev_info!(dev, "max_speed_hz: {}.\n", sdev.max_speed_hz());
+        dev_info!(dev, "bits_per_word: {}.\n", sdev.bits_per_word());
+        dev_info!(dev, "mode: {:#x}.\n", sdev.mode());
+
+        if let Some(info) = info {
+            dev_info!(dev, "Probed with info: '{}'.\n", info);
+        }
+
+        Ok(Self)
+    }
+
+    fn shutdown<'bound>(sdev: &'bound spi::Device<Core<'_>>, _this: Pin<&Self>) {
+        dev_info!(sdev.as_ref(), "Shutdown Rust SPI driver sample.\n");
+    }
+}
+
+kernel::module_spi_driver! {
+    type: SampleDriver,
+    name: "rust_driver_spi",
+    authors: ["Shuai Liu"],
+    description: "Rust SPI driver",
+    license: "GPL v2",
+}
-- 
2.43.0

