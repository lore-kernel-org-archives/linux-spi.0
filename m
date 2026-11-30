Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061526;
	b=f8F+kUwRMq5eEb7fCrxdVmb/2sptZvhpRa3Jcyn2WfzJP+0oGjqPf7LOu+gRmivdtyeU
	 2G9kg1oFn3SR8DIaouv3+wNo4x8xaWJLLmxQaihNbdzhZDI2DS/io+GfnDkvqEWInOYf9
	 CLtFPhIkFX4cmcsaC8jNeKno++DmJ+7HhMyb/85iyu/seloyfShmcIjKuEQ6XmqFHdr5c
	 WTPBsGt4WswS2qv4ZklgLVnw8dBbn65r3RJz5i4l6oxn7TT+e32nU1IZHugKUWl5pSuFh
	 x8FikvIXFmeIQZnBiAXR/uyLbdIp+NnRpnCJ7hpYe8R6ptKEjn0Gsy6mThINMaFhFKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=vY8/nikKH/AeNhdfA+E7fHTxDkoPONrzgcrfp5Am/Do=;
	b=1/HgP3Etx3mp2CV8NAW4IBHiGWd2EaMZ+hwKvhIT4Bje41Tz9IgTi/N9qcrr/wG08XcT
	 4w/FfQ627TxPhZ1sYyHSsNKcVLGY/i6j/Ey+RBw0OmL33MP4T+uT+22rNqqX7BaaaRbQk
	 I6duhkK7WbGJuEVd+ehL3px7gCWdJleUlvc3NQlkY7ZnVIlEO3dJyKbZ5O229p69r6gL0
	 Su2L8/V83gMYKTl1KAFIDykGvriz5ugyBXysn5q7d0AQFQsi2WVPBmvTg4Pz3opNcLLzG
	 hOeI5tYJKOnhC3K+2B+WcLtugUIrLWDXPc553wEGoy7ioY1QWAVyhxcI8oKvFFibXug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vE8h0QzO;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6A1C606A325
	for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 17:58:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6A1C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vE8h0QzO
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49412eb1474so7245115f8f.3
        for <linux-spi@vger.kernel.org>; Mon, 30 Nov 2026 09:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061524; x=1796666324; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vY8/nikKH/AeNhdfA+E7fHTxDkoPONrzgcrfp5Am/Do=;
        b=vE8h0QzOtkLKzWeZbd6yUDYEJMoN43o0J+WvPHUHO8ZFMEU5An5CXl04XirXBS+i2B
         +u47trZ1/H/jzz41VK4kNHNHI/C0hrzFXwqDHuAY2KmQmJDdgzTXrglskZjb1wMmW+IG
         VrK8Mn6U942YxXsiOEoBOcIlxu1oOAF/QY9/O3Xr4k8aDQH6KJWhuCeyxydDJzoKWazT
         NrEl9WauE4irgoDBAhGn7nlxGE09ZnFBmILVlJBMlBPv9M0c5bFiPX809iqscnjEl7gb
         HO8vXencbAPwUGFqpOq/tBHzk83UwkkRmb23aVBxDXjUaZOYEgntWiQILtW79RBuKgQ3
         wVyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061524; x=1796666324;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vY8/nikKH/AeNhdfA+E7fHTxDkoPONrzgcrfp5Am/Do=;
        b=bzK3fE9A619CygPSBk9soFtsMDLbOl9XjQVcWvO53plR3KeZYMZZnMheRHbe+m7jbl
         +SjArUZZBzGzn+7ncsdGaOx1v/tUxRLax7qsnr6vucs9vR8Fp0/1NuNvDXKImdwwQBaO
         vl6oNoDUvPs0dWwvCAp3ZvNOoZrCTRCklXUKJ3P6igu/RTJDx4YoddAo5hDLLXa/1y20
         fZVArgVhSYIKAs61Q63SbowxXBqc84r2fHlbMCLy0+S6K6H1g7bTGUV3zGQrSf9ApnVo
         GKglBNzFvLXCocR1ypaaGjZmMIybqV9LvDTVBm/lqIroFUOWwVR4uhkRjUSQitUC2A5z
         4Opw==
X-Gm-Message-State: APuU4Z+Vkk8MRD7pZZfmOmOJppF+snxiBnSWOJY7p4tcudtv8rzMngcZ
	6E8BDYyG+EJtHKYusTWWthK7ccF85LdcHxx75Hy30Oe/Sa8VQ9nTOENDG7b5Tg==
X-Gm-Gg: AZFdTZcMBH8wSh3byTS9/0K7vzLPTy67drXMkRFRxme3sxzARhs0Xm/r3Dm0vXKIYoT
	Q5vaysTyvT/bVfdz7zcBW0c+7FSwMuVosZ/8cZF3chK+L1OZFzDqwf1LqrkK6GAGQz9JA1hPsV/
	iyutBajVO6SvGCNE6VJou71TZm9wMk05FFWkFJmqYEK7zfWUEzQUWtu1+Ve5/fnonGNoF+d3t+P
	jxcBt2rht594Gh4JbfQ/Ebxq+tNxCdh4ZomLPRxIBRKCNkVuuJiuNqRHadYke0UbCkgxAZzdIBT
	BNblhlaOjoEC+lJgnVimbwfuqBz/c9WcvFrHSPZHVeQoViva9b55LL9rp/Cqy97bAFhLsS/1PQy
	vDB5oIOl0Wmy1mrvn/AxT+EpU/kjPrLwQJ0deOLzUGJT6/vzdvRxgM7MSUFWtgBBiixhLGRONRg
	9x3Wsvpa6njzhLQvXAyXXW3jm2CxN5ajRbiV43UznlrpEKGC2+kRdyzc4bFf31bTk+O4QsCkvMr
	fFtkoe9bctFNaf2aOuo948c59p1wFCyUJgZLoxZUw6zRtktvEesy31cASmombayvq66vnuMPwEQ
	HlImHjLzha7aJv5G9LF3Z5zSLg9p76uvlPA1aqb9Sm7lTZzvjFCkpCpCWQ==
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id 5b1f17b1804b1-4bb88922a67mr655385715e9.31.1796061523873;
        Mon, 30 Nov 2026 09:58:43 -0800 (PST)
Received: from [192.168.0.253] (5403F394.catv.pool.telekom.hu. [84.3.243.148])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm600614795e9.5.2026.11.30.09.58.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:58:43 -0800 (PST)
From: Gabor Juhos <j4g8y7@gmail.com>
Date: Mon, 30 Nov 2026 18:58:36 +0100
Subject: [PATCH] spi: amlogic: spifc-a4: fix typo in a constant name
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-amlogic-spifc-a4-fix-typo-v1-1-4b869f6e68e0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MQQqAIBAAvxJ7bmFNKegr0UFsq4VK0Ygi/HvSc
 RhmXkgchRP01QuRL0nijwKqrsCt9lgYZSoMDTWtUprQ7ptfxGEKMju0Bme58XyCR21YU+dIGbJ
 Q+hC5uP89jDl/e871r2sAAAA=
X-Change-ID: 20261130-amlogic-spifc-a4-fix-typo-34e307c0140a
To: Mark Brown <broonie@kernel.org>, Liang Yang <liang.yang@amlogic.com>, 
 Feng Chen <feng.chen@amlogic.com>, Xianwei Zhao <xianwei.zhao@amlogic.com>
Cc: linux-spi@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 Gabor Juhos <j4g8y7@gmail.com>
X-Mailer: b4 0.14.3

Rename the SFC_XFER_MDOE_MASK constant to SFC_XFER_MODE_MASK.

Signed-off-by: Gabor Juhos <j4g8y7@gmail.com>
---
 drivers/spi/spi-amlogic-spifc-a4.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-amlogic-spifc-a4.c b/drivers/spi/spi-amlogic-spifc-a4.c
index 16346f50c7d9..e44c7dc4575b 100644
--- a/drivers/spi/spi-amlogic-spifc-a4.c
+++ b/drivers/spi/spi-amlogic-spifc-a4.c
@@ -135,7 +135,7 @@
 #define SFC_DATA_OOB			BIT(4)
 #define SFC_AUTO_OOB			BIT(5)
 #define SFC_RAW_RW			BIT(6)
-#define SFC_XFER_MDOE_MASK		GENMASK(6, 2)
+#define SFC_XFER_MODE_MASK		GENMASK(6, 2)
 
 #define SFC_DATABUF_SIZE		8192
 #define SFC_INFOBUF_SIZE		256
@@ -1019,7 +1019,7 @@ static int aml_sfc_ecc_prepare_io_req(struct nand_device *nand,
 	struct aml_sfc *sfc = nand_to_aml_sfc(nand);
 	struct spinand_device *spinand = nand_to_spinand(nand);
 
-	sfc->flags &= ~SFC_XFER_MDOE_MASK;
+	sfc->flags &= ~SFC_XFER_MODE_MASK;
 
 	if (req->datalen && !req->ooblen)
 		sfc->flags |= SFC_DATA_ONLY;

---
base-commit: 5bbcf53fbf6e9928c840d87baafff682ad76040a
change-id: 20261130-amlogic-spifc-a4-fix-typo-34e307c0140a

Best regards,
-- 
Gabor Juhos <j4g8y7@gmail.com>

