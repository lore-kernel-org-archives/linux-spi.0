Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411912;
	b=UgmAsndYAaIvgwfQpj4HkZIG58wEJMDHnvLI8z9Cf/PPaC+JWko8En7qyyRz9Ccn/ApZ
	 9KvVeCw3yAnFbWIc7VNTahkCiylaZnrwdyl20Etk+4LdZXx9PX3R2eX0PBB3+WYV9oECR
	 rIgLgpXkxMXUGN6kEe2r0DREjAY3I/SRWdE2R4UK86J9TH4YGg1T/ANFB3/qXBqAEz60p
	 o5nfznq7SmOY8JG4t4vm6/oVypAkS10Iodt7LcFRmIGN0mP7rUxefSvQuQH0XolFLYNkV
	 lHIDS06Q+d5PpXDHAjiQ36tKIyVd0AzXzj7oX+CBKIhQi+QYrIBxpvJGLpdqNpdaOBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iH6XjuBJB2qbBQJq0wiFWHcSDbVPqq6y+9pDvbRb0CE=;
	b=L9pHB5B5nXtHNivStlGBws8lMbcjE7Qp+7xv0ZUYTA/8+8icTPMCSMAMixcyjwnFq41z
	 mJJ4kJze9OZ0GbxERTERTGmhKi0iv3q5zhaoGO7AXmuLtEi6U+YHJqkKgIF0zoohUzsFn
	 6RdcM8/j15uQkf1Ih9j5pvBEa5e2gtKu+6SRwHHLYISPVYePyUEH6Cg4KXNC2pmdpt41U
	 4uHNP/1NiEHmCVez9It3FXse12vXCRqvQyodWFtrhf386ld4W01Q9GFhhCc4EMpgNNrHt
	 lHRXJBb0a14lC2X8EVvf0879GaIvJsRnpMubch4CSQOOMWmciENOkBmkO7oKuDS7Tjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxIZmtbp;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC5F606A681
	for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 09:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AC5F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bxIZmtbp
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so17054555e9.1
        for <linux-spi@vger.kernel.org>; Wed, 16 Dec 2026 01:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411910; x=1798016710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iH6XjuBJB2qbBQJq0wiFWHcSDbVPqq6y+9pDvbRb0CE=;
        b=bxIZmtbpU1IKEYTFe6Dy2apavLsJIJEbWc5wCV8fqHsaB2G3Fh6+JUzYZJzwipayte
         gkAeMcNmoKcVuIZCttv35lPc+TrEqxtjOak3kp3FdBUAwl19P0T8VnBmlNPkY/rxFWej
         JHQIxF6BPmzWv6PfJFdLT2bs+Dhl7JCQacuH8ItLBmR0YoDaTdGBS16GAZzYPLOWZIlY
         2skWHBHgTEAJwYBx4bb+OMk23r3T0eguiebj2mUc09+4A/uMaTKsikIc4W2+uRfZb8Ue
         ArhVN1hXkJMIzdB+NsOXxTh8ttrLqbEjF+eYZ/QiIBpu8jWA9tM7x6X50NRp3Zi7CtUz
         B7TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411910; x=1798016710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iH6XjuBJB2qbBQJq0wiFWHcSDbVPqq6y+9pDvbRb0CE=;
        b=tx2XTEt4qChuYoBFOzGAlhg/6QA4kaApDI/Y2TdCkhdLK31D5blxcDDg+c1HTdYgDF
         +4ozY6kbFo3tn7Wmq6zY+JgeLM9+dwnbMo06qmsbxY9iNSckQ76ly/oSHGGLUJwT0mMB
         LEBegmQYyDIRdvcH5VYVDQbx89tod/ld7OTvUympOQl8FOwMUWmZukMCVd/BB00TtiNx
         stRMW7gYzeZ8OokNI7rFjHSrCZao29inJHBguiU1O0/r233tyCsrVTBEVJp0a6kUDW7H
         mIpSt939lyVtm+Qe5blSnh5g1XIUj4MmjOcqV1YP9SOA9qfmkSTMCi7+HmsDicRVJ2Mu
         lqAQ==
X-Forwarded-Encrypted: i=1; AL+hErGtVfMwo4k3u45rqcgq6X9XIUpMRyDpk/IRLmmW5mSLF8/AKCitHTw9LfrCYh5On5AeXBCqfOinNPs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoKd28ujUAZhdk9xqba37AR6DxibApFhtO/1NAh5hLhSkOAgeN
	zlUy/p5z+yDNj0bTtQQ4DXqkAR4JYT4NL4Pj1uCl7Nyx+b7KzYcINdgws7EXLA==
X-Gm-Gg: AZFdTZcA1ZbzeYux6dbUh4s04EumquJeP4b/YCCdkdejkSLJp9roTBtgQT9VxHIfr7A
	EjPyFgi66H+PRDBzaYHQ9AwynO1i6Q6NNkysCRM8h2eM8FExi8jXA798ZJRGzOevEAxCi2UePs0
	wE253mVi1ylFCXHgycsRm3zEXFwQzmycfSA4WlKv7T3YxtTmHRoL9eSvGdSRZ8utDw04R1LsK8p
	Ht5N3Dqn85kQ33mMOEmjgiEbCRXErXH06WMmA/ZpkcxD86YnDUeGAsOrS2FgsjK0uOIsbS4EE0m
	2tZcEPzbXqcta1WhpQ5siX8xOKK+KOL2j6kYRnF8Ms06CkdAK4ihwMQYOikhBrnOSYGOVn68D56
	YfHf7zPFzhkr4WFG4S7LVdbJekslnxRuWdTvDcmlE0+NLxw2xJSMS8KNcvz9O20NM/q9vnBU7BG
	bal/9Sj63LthYxm6591+FpQ6mJZtz2JFBTXaVUtBBCMp1fmXUJIq2A87C7bcXRAERmvAHbR+Bt1
	JdSTT1+rO3GdpjRZbbDjXTbbRoulp3bKU0DM84AnqIHE9bJjmISWUwhj0Y3tdA2/Uk91YSpWRN3
	2zfQza/7o6Ffii1kbadSJ72L6RaBDiZxlSH820tLYAuS0ew39GSuFYhVtzFzoo5ITP/iNvha/NW
	bjKPiBg==
X-Received: by 2002:a05:600c:3e19:b0:4bd:813f:5583 with SMTP id 5b1f17b1804b1-4bd936c9750mr29083635e9.30.1797411910162;
        Wed, 16 Dec 2026 01:05:10 -0800 (PST)
Received: from angelo-Precision-7550 ([45.139.101.255])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4013218f8f.48.2026.12.16.01.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:05:09 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 3/4] spi: msc313-qspi: Refuse dual and quad reads the window cannot do
Date: Wed, 16 Dec 2026 10:05:02 +0100
Message-ID: <20261216090503.1033030-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
References: <20261216090503.1033030-1-angelo.compagnucci@gmail.com>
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

Only the window reads on 2 or 4 lines: the FSP uses one line. But
supports_op() accepts a dual or quad read op without data, which is how
dirmap checks its template, whatever its address length and dummy
bytes. It also accepts one from the address it is given, while the
SPI NOR and SPI NAND cores check a read op at one address and then
send it at any address. When the window is smaller than the address
range, a read past its end then fails with -EOPNOTSUPP, instead of the
core picking a single line read op at probe.

Accept a dual or quad read only when the window can send it, with or
without data, and when the window covers the whole address range. Also
refuse such an op in adjust_op_size() when it does not go through the
window, rather than cutting it to the FSP buffer size.

Fixes: 5e184658110a ("spi: Add MStar/SigmaStar SPI flash controller driver")
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/spi/spi-msc313-qspi.c | 40 ++++++++++++++++++++++++++---------
 1 file changed, 30 insertions(+), 10 deletions(-)

diff --git a/drivers/spi/spi-msc313-qspi.c b/drivers/spi/spi-msc313-qspi.c
index 8dca04e84f582..0c435f0a9dae2 100644
--- a/drivers/spi/spi-msc313-qspi.c
+++ b/drivers/spi/spi-msc313-qspi.c
@@ -182,21 +182,34 @@ static u64 msc313_qspi_window_end(struct msc313_qspi *qspi,
  * Each CPU access sends a new command, so a read cannot rely on the chip
  * select staying asserted.
  */
-static bool msc313_qspi_is_window_op(struct msc313_qspi *qspi,
-				     const struct spi_mem_op *op)
+static bool msc313_qspi_window_can_send(const struct spi_mem_op *op)
 {
-	if (op->data.dir != SPI_MEM_DATA_IN || !op->data.nbytes)
+	if (op->data.dir != SPI_MEM_DATA_IN)
 		return false;
 
 	if (op->addr.nbytes != 2 && op->addr.nbytes != 3)
 		return false;
 
-	if (op->addr.val >= msc313_qspi_window_end(qspi, op))
-		return false;
-
 	return op->dummy.nbytes == 1;
 }
 
+static bool msc313_qspi_is_window_op(struct msc313_qspi *qspi,
+				     const struct spi_mem_op *op)
+{
+	return op->data.nbytes && msc313_qspi_window_can_send(op) &&
+	       op->addr.val < msc313_qspi_window_end(qspi, op);
+}
+
+/*
+ * Only the window reads on 2 or 4 lines: it must then reach every
+ * address, as the FSP cannot take over past its end.
+ */
+static bool msc313_qspi_window_covers(struct msc313_qspi *qspi,
+				      const struct spi_mem_op *op)
+{
+	return qspi->window_size >= BIT_ULL(8 * op->addr.nbytes);
+}
+
 static void msc313_qspi_update_bits(struct msc313_qspi *qspi,
 				    unsigned int reg, u16 mask, u16 val)
 {
@@ -249,12 +262,19 @@ static bool msc313_qspi_supports_op(struct spi_mem *mem,
 	if (!spi_mem_default_supports_op(mem, op))
 		return false;
 
-	if (msc313_qspi_is_window_op(qspi, op))
+	/* Also for templates with no length, as dirmap checks them */
+	if (op->data.dir == SPI_MEM_DATA_IN && op->data.buswidth != 1) {
+		if (!msc313_qspi_window_can_send(op) ||
+		    !msc313_qspi_window_covers(qspi, op))
+			return false;
+
 		return op->addr.val + op->data.nbytes <=
 		       msc313_qspi_window_end(qspi, op);
+	}
 
-	if (op->data.nbytes && op->data.buswidth != 1)
-		return false;
+	if (msc313_qspi_is_window_op(qspi, op))
+		return op->addr.val + op->data.nbytes <=
+		       msc313_qspi_window_end(qspi, op);
 
 	if (op->data.dir == SPI_MEM_DATA_OUT)
 		return hdr + op->data.nbytes <= FSP_WRITE_MAX;
@@ -278,7 +298,7 @@ static int msc313_qspi_adjust_op_size(struct spi_mem *mem,
 		return 0;
 	}
 
-	if (hdr > FSP_WRITE_MAX ||
+	if (hdr > FSP_WRITE_MAX || op->data.buswidth > 1 ||
 	    (op->data.dir == SPI_MEM_DATA_OUT && hdr == FSP_WRITE_MAX))
 		return -EOPNOTSUPP;
 
-- 
2.53.0

