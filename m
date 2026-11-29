Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961809;
	b=Rzb0sB8+jIm2gefQ+rn2fxLxnvnH5uYc6a51K4QX7kodSoOfuQ1JL3qOhs1mvapsCfdV
	 X1bfL1wLPgT20kawJn4qvs8GZVPo14HP7418FT+mhtFXX8KCLfCA+Rd1lNMqcTNub2azz
	 COf3HmTeUeG47LCeuV8Gog/leaicR7FSdxMC2GEH5doYfqd2q9zRZcaVoLzlgxkam7ZM7
	 /GC+hVM/iIgyW6xZxB8Z+acCMinx3yFWphYniKQP7rqa+3br4EMsqJmndw00odNefeR1S
	 ONhmkVoeApg0F9DVqARiBbKIL1S5P3kcdB15veZXqQ/x3xG4Tdrq/BqIc7q2jKeFmsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961809;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:Date:Subject:To:Cc:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID;
	bh=t8hl+mCp3kNSNVPwYqIih6wKDoutwHo18Yd0USH3zpU=;
	b=alfGJ/ew9PPsJyKl9Z7aIL9dQqZXXhKVFiXrviKapJP3b4SMplDO+VOjaAO4ZlasWBYt
	 fk4rEwBZuNERT3FeBmVTGCFw3LPbTLkn6S0+CT359tQ4hB2/KRt08gDk6GJPPd3gbM6hq
	 VmYn14mKGfksH8urgjSMA/5bwA8IEazh9sJe54YNB1EGGGXDAjZWCsn4IjqIhW6XIx7JD
	 GSFmZ7bn91dt/x53KDWtSJzINmIz0sF6ePxg/58wBTAy9WM7kTKfoqKFj5parvsVwKg3j
	 gWP6y39t9qAdEo/EnvztJn4SgJ1vcoFH2aybO2UlQNKBkGHMr3t82vskbe/gBbKTl5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=eDo2HuF8;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC7A606A31C;
	Sun, 29 Nov 2026 14:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACC7A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=eDo2HuF8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795961804; bh=t8hl+mCp3kNSNVPwYqIih6wKDoutwHo18Yd0USH3zpU=;
	h=From:Date:Subject:To:Cc;
	b=eDo2HuF87RPaOuoqnQAP1W+CF4s5EmU5OdV8J0BiYpL/bha/fH9GYEBmxWZsh0FRa
	 wV3RCU8hvGFHGJfBxy8XiBoMkPi2NVIHzjdPcIuel6asN8oKFDs/HcsSIbtVFW0kTS
	 FAq+XnqmEH6NPNY5/ce7C555P2zAOueB1Pdoxmpw=
Received: from [127.0.1.1] ([5.195.0.150])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 25D96625; Sun, 29 Nov 2026 22:09:29 +0800
X-QQ-mid: xmsmtpt1795961741thse7s3ac
Message-ID: <tencent_015F90CAC1FAFF2227C828DD26A74D40AD07@qq.com>
X-QQ-XMAILINFO: OVFdYp27KdlJ74CSQwHRKoRJDS3tuAgaA+1LUUy/QaLK0+Z3nOd1peahaX3o6R
	 dnh66VgufcdIqqI93xN6hqY9H3aMZiJ75kpcIPc3DX1omyNMze4GvoDca20kr+OCuYbex2uVa3AJ
	 pBfg++YDp8edVpFxU9eJKkxLOyREOOdXs5E/Gu7Qm9myt3qjiJzZWLmJxqDUyLIvwB6LrBzwa0xP
	 5+9DLR+Daub5SWy4SZLFxVW7rH5fGdi9EkzOyvVX+YHi2JbgphA6mF8lOuegWxXmE6xA346Fej8I
	 CsZefyKJM83X2LQvXJ0ramPiKPhtDe+3cHFMt+Upo5dx7+8HQMu5ZIK49nCBcUdzB0jHbSBfYr/p
	 okZwMd9AP7LdTbvQR1701ikxU0EWx2AqKc3j76gn+lqD8NJ090ybxFCBzBy2nE/I6g2Dlb1J64tf
	 zEBvNcX9kDjNsoiv3fqdgzknwkkkITWFGlV8G+Lovho2VPHx2cIBvTZI2JWbjUGdjedsUUhjSNyN
	 bG3gfl7iM2rmKpqWP3iowc0W0DJb1k56xa2eyr54MKUVjV7sPcbs23uJdA9gA+cbK5WdpSc9Y7gq
	 rcpDAcJrHJLrPmbm8E1SZ71kIAbul+PahjleSNgE+3V6vmaNq+YwQ69hKqT1ThddnTMR8CDh+Sb4
	 vJiJ8mkGWjzWIqa2khfpjLho4mHyvIRMePDCnfI8LZe/h2NMh6TdWXEm57/V8X392Nci+F1+Li8x
	 /0SQ25ScVepMpudzi+jyrFwwdRQN+m2BcLgfsr++uIHAG6T+fH4ikuLKZXj2Ps96+V3IldRBpEqy
	 uZ3qiE9PtiyrCtlAAW8AyrBveYTSUyvK7guqQGJCwCyXFDrptHlPFAPowoCvSgxIsi7MdEzOVy+k
	 iozLKPYrWv1Qo24D9oSSVND2mV5f4sngxEmotYgD2LA/YXyxRjComOZ2GbSqTYy5r0O/JyByOMct
	 Ca8G64Boufg+Qd5rW/RtVTX5NMNeMV089zGjqxopHCWVQ7H5Bi02isCCa+KBBsWoVJBlBikLl+5+
	 B7ruvOiZ3NJdZvOUEC3vUub4O2qtxqudy4682nIA==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Jiawen Liu <1298662399@qq.com>
Date: Sun, 29 Nov 2026 16:33:47 +0400
Subject: [PATCH] spi: pci1xxxx: propagate controller resume failures
To: Mark Brown <broonie@kernel.org>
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
X-OQ-MSGID: <7daf3bb38fac1de872c7.1.20261129141541824518@1298662399.qq.com>

pci1xxxx_spi_resume() ignores the result of spi_controller_resume() and
always reports success. If a previous suspend timed out waiting for the
SPI queue to drain, the next queue restart returns -EBUSY, but device
resume completes without recording the failure.

Keep the first controller error while restoring every hardware instance,
then return it after all instances have been processed.

Fixes: 7ba63521a1e9 ("spi: microchip: pci1xxxx: Add suspend and resume support for PCI1XXXX SPI driver")
Signed-off-by: Jiawen Liu <1298662399@qq.com>
---
 drivers/spi/spi-pci1xxxx.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-pci1xxxx.c b/drivers/spi/spi-pci1xxxx.c
index e00b59ed823ab..e6e71358d9235 100644
--- a/drivers/spi/spi-pci1xxxx.c
+++ b/drivers/spi/spi-pci1xxxx.c
@@ -1041,11 +1041,14 @@ static int pci1xxxx_spi_resume(struct device *dev)
 	struct pci1xxxx_spi *spi_ptr = dev_get_drvdata(dev);
 	struct pci1xxxx_spi_internal *spi_sub_ptr;
 	u32 regval = SPI_RESUME_CONFIG;
+	int ret = 0, err;
 	u8 iter;
 
 	for (iter = 0; iter < spi_ptr->total_hw_instances; iter++) {
 		spi_sub_ptr = spi_ptr->spi_int[iter];
-		spi_controller_resume(spi_sub_ptr->spi_host);
+		err = spi_controller_resume(spi_sub_ptr->spi_host);
+		if (err && !ret)
+			ret = err;
 		writel(regval, spi_ptr->reg_base +
 		       SPI_MST_EVENT_MASK_REG_OFFSET(iter));
 
@@ -1053,7 +1056,7 @@ static int pci1xxxx_spi_resume(struct device *dev)
 		store_restore_config(spi_ptr, spi_sub_ptr, iter, 0);
 	}
 
-	return 0;
+	return ret;
 }
 
 static int pci1xxxx_spi_suspend(struct device *dev)
-- 
2.34.1

