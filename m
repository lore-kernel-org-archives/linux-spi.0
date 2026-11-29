Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961932;
	b=qiAhcD1WDNVLKvBqOSx5lv9neJ8wkAYKhK53aTs0yOayQBdhFVU/a2bnxJeH8jQ8j3nH
	 k75qjSDj269TXxIDRheVk/ti7SCjvgBwqmsavGPOPCfmlaNS/wn7R+Fk/uTxPaSMJJ3Hb
	 zl4uy8J+XELkFoOvD7bxrgDLBYJLC9YeQLalo2eOV+1vSseQAOYQEJnankhaNYaqBdIGm
	 yQ6E7D0vV0OBv8VCzloxc0NdhNd0uDyNXS477OXvqAd066zi1aSc+/MnB3L5rBHk6Ms2F
	 EUdy+kbZXGVh3IMYxSw+/h9+Z+sJxul3ataKZwMt8dHcwjDffMnSUKd0ES15RCQ1WRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961932;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID:In-Reply-To:
	 References;
	bh=YGZ8cyJz+Py9FgortER4xmPFUafOWEwAWu5i+9aot7E=;
	b=1RWBZ3+gJxVOmwh5Kc1b83sLLUMcpOt7WyHUn+bW/SN9Jl1b0OU6V92TBg6QwJL19A55
	 lLD57NVUVEdNCADs/tN4KE/DBJghQo5bfw4cbpWKBlNP/teiuBCyOq8GwPhvqpIREqyHn
	 SB690YjsSOj7go+tY4n1dWQE9wenKxFO+6pIQYDe2rYyfdTlqywKxi6ZOAlRxQrZWKtki
	 ZpSyL3FdbCpkqmXi2CCoOLzZjtWyIrrPIXn1JG14MNSxv5xZMfvYGHHTbBA8A2ELO8ql7
	 eR+jHIDUz9NNioKmsvoJf2cOx5ZgBavcqcauJngCICEB/GumB1IeWT+winCH3wq4r1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=uXt9dLNx;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C931C606A32D;
	Sun, 29 Nov 2026 14:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C931C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=uXt9dLNx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961927; bh=YGZ8cyJz+Py9FgortER4xmPFUafOWEwAWu5i+9aot7E=;
	h=From:Date:Subject:To:Cc:In-Reply-To:References;
	b=uXt9dLNxnZ9XoHi/IIryf3MJRWEeqszLPM5LYkcZvQdaXuelODGbLoyuxnjSfbOUi
	 7KVvrvCs8raGuaMbBIM6E6fV22+6bMDBDoaO3jvY2coHK9cBFdgZ28BNB3QOTmIXzp
	 Tvp35vz9P1IAFXRSdLi6ZFJBkqouxgHCdzwxG0wc=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961864tio6ky080
Message-ID: <tencent_AA4757DB890E10E977AE52B19EA0C80D9205@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3Ju2dxYZCvPmbP7J+NhNoKA9/e/OeJwIpCMgFwbzihLwIAqhDxdEd
	 BWI7HrxmFUEXaDaYDSvDengUDWdF7NNLxdBVIa5RjwwSk5f7OClWfq1SbU7wwr0s0nQs3h4a7tCq
	 sXMW+kZbuoa+u8DEZeEjSwhTBRfDm5TrfAc1l+pir4qDLE8APNkHA8wUjUOf1STX0zaQQezdN9/g
	 i3k9sJX1RIl4HgxUq4ABHVgfAkxynCZKJQ1fbpG1pZdxJgrU/vSEq5SgBcFnEpdMK4UgdE+Qw81+
	 2UWsQBN+cRukbX0Dg/HV7qvv9RDLJviVhDYD+eH4X9y671N/MQTpprFsHORbTH+H4H6RUSMlR1Xq
	 IEyNxkxZBZKkz1Rbm8m93pLksv7m+5xLs0Zqa2MxrecQWwkaxd5dC0EHD/u27D/IoB2XRiqYBRsL
	 94FWL45cH62/2H2LridvfKRjYrv0dXX5oWy/QYjjIklfDizRirOrvPTdTZ+T60CDUoQSFCl55yWX
	 5bFgapW5FmAgA9qvuLcBHL/FlZCryNlCM6JShhlYOC74ls9mrkFzFRNOaLLOWAZgl2P87EuChRDP
	 vrCp3i4bzTSqQo/qfhQxIWGn9gv2zhYXpTsJLVlUyv1Vg5jKEV/IKbQrf/tbmLx7WQoi29icY9a6
	 Om3P87pfZopkDpnum6ysn4tN1g15NK3c9q+e9AlMMn+TsU2SuM47FpTwpkPOl5EX0GAXRx9XhwTM
	 m5CFx7uwG3+7kmMVXhWMEJ4U40VsPDhkcuq4e++bproEf0rabxiOyXr5uWbX5YGmN8ArfwupPhsl
	 wKHO9YVpHQlTS+mLgP4zG/nPk7Bf336EyKLpEUnjhTc4ZQjk3Fi9vG8C4XgXWupWvbuV7Jrziq+Z
	 ZFUXSnUxQU5eVOVHOeXu4ATiw3JATrlEQZO8LYPx8N6et/hhKrL+b48r1Qw2jTHK4Mk6b2ZWq5Tu
	 HTXqYhAZECWCIisP+BrQKWaf044CKAJt25t8Pbs3JsBFFexm7bnsCSfXAi21JWWA4gbMTIlC74vZ
	 RgQ/QxThZn/DRXSHJs7wp28hIKPdVOQIMoFEhjPGoZKXRD0v1/4XZ3QRQaXHGgCeg/5Wr6YQ==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:38:07 +0400
Subject: [PATCH 2/2] spi: loongson: handle suspend failures before saving
 registers
To: Yinbo Zhu <zhuyinbo@loongson.cn>, Mark Brown <broonie@kernel.org>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-OQ-MSGID: <eb04868d0c2ed8230515.2.20261129141643073200@1298662399.qq.com>
In-Reply-To: <a98d03272ed5f075ecf0.1.20261129141643073183@1298662399.qq.com>
References: <a98d03272ed5f075ecf0.1.20261129141643073183@1298662399.qq.com>

loongson_spi_suspend() ignores a failure to stop the controller queue,
saves registers, and reports successful suspend. Queued I/O can still be
active, and saving PARA can overwrite the value needed by the in-flight
message cleanup.

Propagate a queue-stop failure before reading any registers. The SPI core
now leaves the controller usable when that attempt fails.

Fixes: 6c7a864007b6 ("spi: loongson: add bus driver for the loongson spi controller")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/spi/spi-loongson-core.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-loongson-core.c b/drivers/spi/spi-loongson-core.c
index 6ba7c56b1bdda..d6f644a00a9bf 100644
--- a/drivers/spi/spi-loongson-core.c
+++ b/drivers/spi/spi-loongson-core.c
@@ -233,9 +233,12 @@ static int loongson_spi_suspend(struct device *dev)
 {
 	struct loongson_spi *loongson_spi;
 	struct spi_controller *controller;
+	int ret;
 
 	controller = dev_get_drvdata(dev);
-	spi_controller_suspend(controller);
+	ret = spi_controller_suspend(controller);
+	if (ret)
+		return ret;
 
 	loongson_spi = spi_controller_get_devdata(controller);
 
-- 
2.34.1

