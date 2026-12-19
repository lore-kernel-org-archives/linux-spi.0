Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686409;
	b=Pi8u7LTW2A5RaubuaxGlGbps3qmE+gFLV5e3WMzK82/nUCpXVkyIjY+1+rkxKVGSsy6C
	 cHxUZkUh1QJ/7PaFSIpmGkXLs2iuLTPuDp8jXjsRtWulYN6vw9NMj/zGZdfbEYPd/LxYe
	 8KvqXwuhtEvhqQKz6RkziYeZzQSRkTJhE3VZOICpoMqvOht3NaKIrF6Ut+N738TJWb3YT
	 rPci3Db9mSH6taIPI4fg7LDbZTFgdje0C53R0D45G4G1bbpKummzU8920YIrO3RfNK6rO
	 qvZO7pFLxQTZYVhPuPE2e7Zi39V3jSWYHfnUjqHRG+N10wlQUW+LjTY+X5f7J705Lyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JywGApGL7FdpRD1h8BfbKp9kh/WBwKApS+63IKcbSm4=;
	b=gCbEfNC3yPVAZScfbBqRhbe5imqs+jqLFlixPyK4DX21MjhQ4ciy+0dwz/znJqnEEajD
	 VhE94AxipmKS3uqhJdQqYB/sJyWIXtBVlB/d5WZr1+xZTFNi8oakWaHMV2CfVTSk17Yg1
	 B5B2ojcLBGnrfBs2obI+ZWZ94ZhDRTPa4bc7TApyvEJdSt4Y5xuKPQ/JvOmTcrtA9+eCk
	 pRjQSiKVx246HYtR4dDHDDt9eC0bygf0X0wQSGBmt6U7MOElWwNzENLKNHkggOLL5qsY3
	 lMQGzOeIp72BN/6keqUuxUl/Ep/Z2tev4GTC16fbO+202Pr3vnOr3am84uuN261HMnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fw/ST7tT";
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C55606A334
	for <linux-spi@vger.kernel.org>; Sat, 19 Dec 2026 13:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C55606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fw/ST7tT
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so849382a12.1
        for <linux-spi@vger.kernel.org>; Sat, 19 Dec 2026 05:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797686408; x=1798291208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JywGApGL7FdpRD1h8BfbKp9kh/WBwKApS+63IKcbSm4=;
        b=Fw/ST7tTsxJvnjLfJTfigYTLR6TM4hn2jpqvmwaWsm94xqlm1ynriwnK7SBaNxlizz
         IPfHsIkMLDa2xGkbZRxbBkBM88+J7KikQHRHBpzmgfYX1E3zyLP73aR6GovvPfuHluIE
         x3ERyBO4z2YnucpSpzmjnIkHq3ta2PdXqPdjgtThacd/kE19hft3RKcu2kLjyfYvRRKb
         oWr714pQn9rzaLXpGdRJXiHW8MttNvJL8/dvKQ9qFDtN36nG/pQXr5ofabKO56bI88k1
         lAr1hjNC4g4QdPqQmFFvXbOcqep+fNIyhqO5NqdlHjRHB/CeTnIf9055/YUb7TicbNc6
         bVCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797686408; x=1798291208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JywGApGL7FdpRD1h8BfbKp9kh/WBwKApS+63IKcbSm4=;
        b=MHKHR4NLq3ZpBO6sW6sY3QO18GXREWQtWD1PVjX3PIfRLRDLF7nNruy824c+faLvxC
         0FE3qZNEzYi+nd5UxlaqwXyOsCVe/DCPEXhAqZDfi72oygrzSftAfOF3kpVyoPa4G5Ll
         DhVTYHcf1OOGfrExx+Jd5MSZE2CLuIDUzUjdnVDhZdT0LQCRfoK0MYd8pQIpE0anfGiA
         URj6F3GPyB4naGG2MYtHC+jaI+tIuXGyIyZ4+NVp5Z62eXqBzmdaEPo9Fn0+ZVL62EQS
         Pys3zPgCtcI42rPk/ZOyl56SUAVJrVdnBi+N6bjAQGsehJ/3G5qmb9CeUywQPErvk/gQ
         5RHQ==
X-Forwarded-Encrypted: i=1; AL+hErGpQxsxOaKs2fq6vOK6cnccvvccGQiKH9a0+A4U2OPuk5p13CaGp+o1Z5nNybqj90SEIqm6m8OnUjs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv5WaSjhRz8MS2E2mp37aEv8EV7DCOdCfJg/8n9BIr7wgqOrtF
	0qWGLPpQgUpiovZ/HwsUi6qwsxyVs8eH2X+T43t4YxVf0JKo++b4n/n8
X-Gm-Gg: AZFdTZe1hlgWbz9dCkAaX9j1+6ovXhldWyvJnKe9UOCeIx13G4WSjpF89XI78qa5WLj
	wNlQ0y+HqTNZMHOkxK1X6EqQwj+Z/7zKbm5PKOXpfCXFTdkyut22OXczjSXSednLeV7YbY/dPdt
	MsawTc+6h6/n8O4eSUhsBRO4x0ULFgT9asiMsl2HOpC6vVCmjWKcmPBfR6N82yizEi14bl3DViq
	7jxglNivzYziFtzsX5wFAwSpUmaZ1WSO6/GoNmMabeGNokO0F/O7CXTj5pNwdgOotDOeUl79q1P
	HJIBC1UyNPyGgxaK7ethv03r1POUYjgJdrohRwMcRh91SRxLBzWFsXDh10Vzge7/1tRaswm17aT
	fGyWG2EeVuySZDUoWqsZqSRrAbpJdA4q7KOubGqXO1WMz0+0giNLnktbR9TY7TnPPNRy4U4SBAr
	ePqWQhSsPuJ0DU9BhscQSTWRG/8dCm/9K6f26TgghE9MCHkz/ipYtypiX7OQ9fOx3i1cXKsGSa6
	OLb6YbpD8/+l/fWkjHtgu3GYCeZPZJAz6tzKeKPQQPHyRUMxpWn9jc53pysFeW6Mr5kwCn3xVaP
	lqd5WUfXz0gcB8n05XIKFMKkKKCrod0VXT24XLcD7gkaQUskOrkFTudZUeY=
X-Received: by 2002:a05:6a21:ed01:b0:3fa:5900:6e46 with SMTP id adf61e73a8af0-42cd04d597emr1632569637.42.1797686408029;
        Sat, 19 Dec 2026 05:20:08 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1456f6sm1552022a12.15.2026.12.19.05.20.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 05:20:07 -0800 (PST)
From: l1za0.sec@gmail.com
To: conor.dooley@microchip.com
Cc: daire.mcnamara@microchip.com,
	broonie@kernel.org,
	linux-riscv@lists.infradead.org,
	linux-spi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] spi: microchip-core-qspi: honor chip select level
Date: Sat, 19 Dec 2026 21:19:59 +0800
Message-Id: <20261219131959.2165831-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

The SPI core passes a line level to set_cs(). Inverting it leaves the
built-in chip select inactive during transfers and asserted at idle.
Use the requested level and adjust the spi-mem callers accordingly.

This issue was identified by a tool developed by our research group,
which combines static analysis with LLM-based analysis to identify
potential bugs in the Linux kernel.

The issue was identified through analysis only and has not been
triggered or reproduced at runtime. The described failure scenario
and impact are theoretical; we have no observed runtime symptoms or
corresponding kernel logs to report.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 7672749e1496 ("spi: microchip-core-qspi: control built-in cs manually")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---

diff --git a/drivers/spi/spi-microchip-core-qspi.c b/drivers/spi/spi-microchip-core-qspi.c
--- a/drivers/spi/spi-microchip-core-qspi.c
+++ b/drivers/spi/spi-microchip-core-qspi.c
@@ -164,7 +164,7 @@
 	return 0;
 }
 
-static void mchp_coreqspi_set_cs(struct spi_device *spi, bool enable)
+static void mchp_coreqspi_set_cs(struct spi_device *spi, bool level)
 {
 	struct mchp_coreqspi *qspi = spi_controller_get_devdata(spi->controller);
 	u32 val;
@@ -172,7 +172,7 @@
 	val = readl(qspi->regs + REG_DIRECT_ACCESS);
 
 	val &= ~DIRECT_ACCESS_OP_SSEL;
-	val |= !enable << DIRECT_ACCESS_OP_SSEL_SHIFT;
+	val |= level << DIRECT_ACCESS_OP_SSEL_SHIFT;
 
 	writel(val, qspi->regs + REG_DIRECT_ACCESS);
 }
@@ -508,7 +508,7 @@
 
 	reinit_completion(&qspi->data_completion);
 	mchp_coreqspi_config_op(qspi, op);
-	mchp_coreqspi_set_cs(mem->spi, true);
+	mchp_coreqspi_set_cs(mem->spi, false);
 	if (op->cmd.opcode) {
 		qspi->txbuf = &opcode;
 		qspi->rxbuf = NULL;
@@ -549,7 +549,7 @@
 		err = -ETIMEDOUT;
 
 error:
-	mchp_coreqspi_set_cs(mem->spi, false);
+	mchp_coreqspi_set_cs(mem->spi, true);
 	mutex_unlock(&qspi->op_lock);
 	mchp_coreqspi_disable_ints(qspi);
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
