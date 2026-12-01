Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107955;
	b=ay2BhPeQC8sSW2F9LEdIXYGEMGbTPa9+SA1tb0JubiGA/afI81NxZ9U6OqM7KSGwbtow
	 SqmYYBG6tnqeksjYfZy8gmcWfeZIyck8/TyplZDC2P3gJtbU1vJmU205ENsGqf6uOsqc4
	 TKRRh22YgRd83DtFW+1x39iWAzfUrwYMgdDWcUV9MTLdkarPpGe2aoyjgPzU/xVmUZWUo
	 PqXlj6iAp4vGOcehNPi/RDWMnTM9ArzGh0lSNFocuxIZRvGe7nRHFBkB6tVNnz3bjYHrN
	 PTMf/3p9an4nG0ha5KeLX+vDq7vLmprZjeJEbEgfAzGFIMtMXDaZqthpX9iUe2d4Diw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:Received:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GxP4sAx7HZbt//10pN3ZUE6Wan1KBNcEBhvkWTNQUKQ=;
	b=T1f7FUVkMGTzfPkxyMLND/c/9LXPp+HXQOgvfSCAiBx9wteYugURReVl9snyzZn9LDel
	 in69IqUxPHyzIy+SrNaJEoCXAeIcgEz74UyUXWnbNbgC4bPcHPcQ3f42JmnfEnXk1wm5j
	 uDR52AKWYWbEN8qeUpz2xiye/E2VOmS4myht40hc9McK8jElKLtnNHhgA+QOxYiYu7BwV
	 HYJ1T4ybT8lshG5gsCHMSJaXgl38hh3/4uP/kZEvrVeT+uVPpQl+jQJ+doIE5qB8G7VsW
	 0Z1PpkfucVGZYnwQFqZMk1lf//q5g90ok/w33s9+gLGW4XgZ7bzfBV/rviVIMmSNcBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4C1eHcA;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6017606A692
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 06:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6017606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4C1eHcA
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03f3631b2so56486585ad.2
        for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 22:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796107954; x=1796712754; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GxP4sAx7HZbt//10pN3ZUE6Wan1KBNcEBhvkWTNQUKQ=;
        b=r4C1eHcAiKiaDojINPiM69tSiOyLe3lEOnAB42obZhm9hpPom6Ynq6d3NdWEdJLZXw
         tQ3ON5ZPPnTMIlSlWIn6BfOKzEpYY1q2/ugjn5qVqUMh7WcVSiF55XEf4duBiwWDM+20
         4tVtBJz6W9IGu0tguHlDWo2RmwJIo7r+FF2lqk1rAKgbc5dkUerFRKY9rDdOoXORt3Bv
         BwKf5LCZ7mpmlvjcdX99B5W6PjxHS0KiurEpA9GdKHPDb2xgjSg+Ue5XCjkr+CbWar4A
         MqDf5f0xE7v7K8wHLPdvlRzLhan7p0U2RtCD1NCzvqL2CkNNuhQNpvZCHAod4dXyN80U
         bkEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107954; x=1796712754;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GxP4sAx7HZbt//10pN3ZUE6Wan1KBNcEBhvkWTNQUKQ=;
        b=Y6NOGKiqcqnGsQ6AjOVuZcUr5/mZCLJatJknDal9PsXrGFy0DhAh+7GaXF68KX/2os
         tQANLhTrggGg8gB26H3IGvvZMoptuZgWVTuQUB5w24ncfMH0CtcHiy7XVbLec7xndME0
         M3MwlHr37Fq7Rzt5s2MHIeoiqnussVVE8C8122bOiT7YLfKT1/BLWmFCtHKA+deXXUSL
         8hOtv3esxNSSO7zVr+YJ6QY/kg6Z8hQ9L2modooLH+z6EGbnD540gPTKwWNLDWyr5h1U
         oI1QC8rRWuEoq2+69HRJEQr2oGxJwf69bGpyyuRH5Vu0z2rQwKlVwX/Y+KvaK3Qv8OdT
         BaxQ==
X-Gm-Message-State: APuU4Z8w0jfLRNRSbPorwQAoDUP30rUwnJgFj/NWmvfoqd3+4lNoruS7
	5yo6B6emnRSBTNcA/IBkZvK4eYRhwzaPLujAQ3o2L7RcSCag6KKrTSB1hTJrww==
X-Gm-Gg: AZFdTZfaEHy9RDVWCb6ETdLypbF3Jy4cMkEYmmt/zKJTuPUzoglXC7iqIzEHf1KmVvU
	DPjYUmFnO5OM/qpEfMzADOgT83wGMQac5KRMTe52XcJz+63InWcVl6+w4Xp1Mpn8qhOanCYTPcw
	qrjoPws8T8vwQM9b25HDNuh2KFb+BCzdM17+LPjK9RHvC6QEtItKp9lP3CwV8YRiV+b7z8upBTZ
	E6hyQaWxoSUplIX5gZ6RRhY/t5aRtvfgFi4QMgaOjerh/7B3t4MLj4BQ4cbFAM3JtbnQEVrAhyG
	LGrbuaTgs3H46jvLznRtInsK1DXxTcb5gSbeiRJJSn/PyrM1vFFegij/AVUNG6QVLCC/9iUaxCI
	jw5wFTZ6VqEyj3z+5F9FA5j2A0UopnA7pkoDiwwUPPUNSUvcnaMG+q0z6917yXa2eyNF/lkKXaK
	8AstttndVDjk+1RKtJIy9JvuusGfGTf5hchUIEu4IIIRpRGg3fhdWUJvCE+9ugn4WD7Vw/VeGVm
	zBvpl8YUDRBIR03kPzcU0dADKt2z7HOytg1B/wYmHo+485LGQwgVSVMx7Szmj+5i2kB8qmCGd3C
	JsBWs+4xVmr8bJHFKR53mwMDK4F5I5RwISfPLIulVpBgP2lzPw==
X-Received: by 2002:a17:903:1cd:b0:2ef:e36f:c51b with SMTP id d9443c01a7336-2f09ca846c9mr283512705ad.48.1796107954018;
        Mon, 30 Nov 2026 22:52:34 -0800 (PST)
Received: from twhmp6px (mxsmtp211.mxic.com.tw. [211.75.127.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a8asm176558485ad.24.2026.11.30.22.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:52:33 -0800 (PST)
From: Cheng Ming Lin <linchengming884@gmail.com>
X-Google-Original-From: Cheng Ming Lin <chengminglin@mxic.com.tw>
Received: from hqs-appsw-a2o.mp600.macronix.com (unknown [172.17.236.67])
	by twhmp6px (Postfix) with ESMTPS id C17824163B69;
	Tue,  1 Dec 2026 14:52:30 +0800 (CST)
To: Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org,
	linux-api@vger.kernel.org,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	alvinzhou@mxic.com.tw
Subject: [PATCH v2 1/3] spi: spidev: Allow userspace to request DTR transfers
Date: Tue,  1 Dec 2026 14:52:00 +0800
Message-Id: <20261201065202.2667609-2-chengminglin@mxic.com.tw>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261201065202.2667609-1-chengminglin@mxic.com.tw>
References: <20261201065202.2667609-1-chengminglin@mxic.com.tw>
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

The SPI core supports Double Transfer Rate transfers through
spi_transfer.dtr_mode, which __spi_validate() checks against
spi_controller.dtr_caps, and the spi-mem fallback to the regular SPI
API already makes use of it. However, there is no way for userspace to
request such a transfer through spidev: struct spi_ioc_transfer only
carries the bus width in tx_nbits and rx_nbits.

The size of struct spi_ioc_transfer is encoded in SPI_IOC_MESSAGE(N)
and cannot change, so reuse the last padding byte as a flags field and
add SPI_IOC_XFER_DTR to set dtr_mode on the corresponding transfer. The
field is an anonymous union with pad so that existing code which
initialises pad explicitly still builds.

SPI_IOC_MESSAGE never checked that the padding was zero, so it cannot
start interpreting it now: existing users that leave garbage there
would break, and a kernel without this change would silently perform a
regular transfer when DTR is requested. Add SPI_IOC_MESSAGE_FLAGS(N)
instead, which takes the same array of transfers but honours flags and
rejects unknown ones. Kernels that do not know about it fail with
-ENOTTY, so userspace can tell that flags are not supported.
SPI_IOC_MESSAGE keeps ignoring the byte.

DTR transfers on controllers without dtr_caps are rejected by
__spi_validate().

Signed-off-by: Cheng Ming Lin <chengminglin@mxic.com.tw>
---
 drivers/spi/spidev.c            | 43 +++++++++++++++++++++++++--------
 include/uapi/linux/spi/spidev.h | 21 ++++++++++++++--
 2 files changed, 52 insertions(+), 12 deletions(-)

diff --git a/drivers/spi/spidev.c b/drivers/spi/spidev.c
index 15d2aaeb0..ee4678c7c 100644
--- a/drivers/spi/spidev.c
+++ b/drivers/spi/spidev.c
@@ -66,6 +66,9 @@ static_assert(N_SPI_MINORS > 0 && N_SPI_MINORS <= 256);
 				| SPI_RX_CPHA_FLIP | SPI_3WIRE_HIZ \
 				| SPI_MOSI_IDLE_LOW)
 
+/* Flags userspace may set in spi_ioc_transfer.flags */
+#define SPIDEV_XFER_VALID_FLAGS	(SPI_IOC_XFER_DTR)
+
 struct spidev_data {
 	dev_t			devt;
 	struct mutex		spi_lock;
@@ -202,7 +205,8 @@ spidev_write(struct file *filp, const char __user *buf,
 }
 
 static int spidev_message(struct spidev_data *spidev,
-		struct spi_ioc_transfer *u_xfers, unsigned n_xfers)
+		struct spi_ioc_transfer *u_xfers, unsigned int n_xfers,
+		bool use_flags)
 {
 	struct spi_message	msg;
 	struct spi_transfer	*k_xfers;
@@ -234,6 +238,11 @@ static int spidev_message(struct spidev_data *spidev,
 		 */
 		unsigned int len_aligned = ALIGN(u_tmp->len, ARCH_DMA_MINALIGN);
 
+		if (use_flags && (u_tmp->flags & ~SPIDEV_XFER_VALID_FLAGS)) {
+			status = -EINVAL;
+			goto done;
+		}
+
 		k_tmp->len = u_tmp->len;
 
 		total += k_tmp->len;
@@ -275,6 +284,8 @@ static int spidev_message(struct spidev_data *spidev,
 		k_tmp->cs_change = !!u_tmp->cs_change;
 		k_tmp->tx_nbits = u_tmp->tx_nbits;
 		k_tmp->rx_nbits = u_tmp->rx_nbits;
+		if (use_flags)
+			k_tmp->dtr_mode = u_tmp->flags & SPI_IOC_XFER_DTR;
 		k_tmp->bits_per_word = u_tmp->bits_per_word;
 		k_tmp->delay.value = u_tmp->delay_usecs;
 		k_tmp->delay.unit = SPI_DELAY_UNIT_USECS;
@@ -285,11 +296,12 @@ static int spidev_message(struct spidev_data *spidev,
 			k_tmp->speed_hz = spidev->speed_hz;
 #ifdef VERBOSE
 		dev_dbg(&spidev->spi->dev,
-			"  xfer len %u %s%s%s%dbits %u usec %u usec %uHz\n",
+			"  xfer len %u %s%s%s%s%dbits %u usec %u usec %uHz\n",
 			k_tmp->len,
 			k_tmp->rx_buf ? "rx " : "",
 			k_tmp->tx_buf ? "tx " : "",
 			k_tmp->cs_change ? "cs " : "",
+			k_tmp->dtr_mode ? "dtr " : "",
 			k_tmp->bits_per_word ? : spidev->spi->bits_per_word,
 			k_tmp->delay.value,
 			k_tmp->word_delay.value,
@@ -322,6 +334,19 @@ static int spidev_message(struct spidev_data *spidev,
 	return status;
 }
 
+static bool spidev_is_message_ioc(unsigned int cmd)
+{
+	return _IOC_TYPE(cmd) == SPI_IOC_MAGIC &&
+	       _IOC_DIR(cmd) == _IOC_WRITE &&
+	       (_IOC_NR(cmd) == _IOC_NR(SPI_IOC_MESSAGE(0)) ||
+		_IOC_NR(cmd) == _IOC_NR(SPI_IOC_MESSAGE_FLAGS(0)));
+}
+
+static bool spidev_ioc_uses_flags(unsigned int cmd)
+{
+	return _IOC_NR(cmd) == _IOC_NR(SPI_IOC_MESSAGE_FLAGS(0));
+}
+
 static struct spi_ioc_transfer *
 spidev_get_ioc_message(unsigned int cmd, struct spi_ioc_transfer __user *u_ioc,
 		unsigned *n_ioc)
@@ -329,9 +354,7 @@ spidev_get_ioc_message(unsigned int cmd, struct spi_ioc_transfer __user *u_ioc,
 	u32	tmp;
 
 	/* Check type, command number and direction */
-	if (_IOC_TYPE(cmd) != SPI_IOC_MAGIC
-			|| _IOC_NR(cmd) != _IOC_NR(SPI_IOC_MESSAGE(0))
-			|| _IOC_DIR(cmd) != _IOC_WRITE)
+	if (!spidev_is_message_ioc(cmd))
 		return ERR_PTR(-ENOTTY);
 
 	tmp = _IOC_SIZE(cmd);
@@ -491,7 +514,8 @@ spidev_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 			break;	/* n_ioc is also 0 */
 
 		/* translate to spi_message, execute */
-		retval = spidev_message(spidev, ioc, n_ioc);
+		retval = spidev_message(spidev, ioc, n_ioc,
+					spidev_ioc_uses_flags(cmd));
 		kfree(ioc);
 		break;
 	}
@@ -542,7 +566,8 @@ spidev_compat_ioc_message(struct file *filp, unsigned int cmd,
 	}
 
 	/* translate to spi_message, execute */
-	retval = spidev_message(spidev, ioc, n_ioc);
+	retval = spidev_message(spidev, ioc, n_ioc,
+				spidev_ioc_uses_flags(cmd));
 	kfree(ioc);
 
 done:
@@ -554,9 +579,7 @@ spidev_compat_ioc_message(struct file *filp, unsigned int cmd,
 static long
 spidev_compat_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 {
-	if (_IOC_TYPE(cmd) == SPI_IOC_MAGIC
-			&& _IOC_NR(cmd) == _IOC_NR(SPI_IOC_MESSAGE(0))
-			&& _IOC_DIR(cmd) == _IOC_WRITE)
+	if (spidev_is_message_ioc(cmd))
 		return spidev_compat_ioc_message(filp, cmd, arg);
 
 	return spidev_ioctl(filp, cmd, (unsigned long)compat_ptr(arg));
diff --git a/include/uapi/linux/spi/spidev.h b/include/uapi/linux/spi/spidev.h
index 0c3da08f2..5888d1ca2 100644
--- a/include/uapi/linux/spi/spidev.h
+++ b/include/uapi/linux/spi/spidev.h
@@ -45,6 +45,11 @@
  * @word_delay_usecs: If nonzero, how long to wait between words within one
  *	transfer. This property needs explicit support in the SPI controller,
  *	otherwise it is silently ignored.
+ * @pad: Alias of @flags, kept for source compatibility.
+ * @flags: Bitmask of SPI_IOC_XFER_* flags, only honoured by
+ *	SPI_IOC_MESSAGE_FLAGS, which rejects unknown flags. SPI_IOC_XFER_DTR
+ *	requests a Double Transfer Rate transfer and needs explicit support in
+ *	the SPI controller, otherwise the message is rejected.
  *
  * This structure is mapped directly to the kernel spi_transfer structure;
  * the fields have the same meanings, except of course that the pointers
@@ -61,6 +66,10 @@
  *	...
  *	status = ioctl(fd, SPI_IOC_MESSAGE(4), mesg);
  *
+ * SPI_IOC_MESSAGE ignores @flags. Use SPI_IOC_MESSAGE_FLAGS to have them
+ * honoured; kernels that do not support it fail with ENOTTY instead of
+ * silently ignoring the flags.
+ *
  * So for example one transfer might send a nine bit command (right aligned
  * in a 16-bit word), the next could read a block of 8-bit data before
  * terminating that command by temporarily deselecting the chip; the next
@@ -80,10 +89,13 @@ struct spi_ioc_transfer {
 	__u8		tx_nbits;
 	__u8		rx_nbits;
 	__u8		word_delay_usecs;
-	__u8		pad;
+	union {
+		__u8	pad;
+		__u8	flags;
+	};
 
 	/* If the contents of 'struct spi_ioc_transfer' ever change
-	 * incompatibly, then the ioctl number (currently 0) must change;
+	 * incompatibly, then the ioctl numbers (currently 0 and 6) must change;
 	 * ioctls with constant size fields get a bit more in the way of
 	 * error checking than ones (like this) where that field varies.
 	 *
@@ -91,11 +103,16 @@ struct spi_ioc_transfer {
 	 */
 };
 
+/* Flags for spi_ioc_transfer.flags */
+#define SPI_IOC_XFER_DTR		_BITUL(0)	/* Double Transfer Rate */
+
 /* not all platforms use <asm-generic/ioctl.h> or _IOC_TYPECHECK() ... */
 #define SPI_MSGSIZE(N) \
 	((((N)*(sizeof (struct spi_ioc_transfer))) < (1 << _IOC_SIZEBITS)) \
 		? ((N)*(sizeof (struct spi_ioc_transfer))) : 0)
 #define SPI_IOC_MESSAGE(N) _IOW(SPI_IOC_MAGIC, 0, char[SPI_MSGSIZE(N)])
+/* Same as SPI_IOC_MESSAGE, but spi_ioc_transfer.flags is honoured */
+#define SPI_IOC_MESSAGE_FLAGS(N) _IOW(SPI_IOC_MAGIC, 6, char[SPI_MSGSIZE(N)])
 
 
 /* Read / Write of SPI mode (SPI_MODE_0..SPI_MODE_3) (limited to 8 bits) */
-- 
2.25.1

