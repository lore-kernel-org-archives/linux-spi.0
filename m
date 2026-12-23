Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027311;
	b=QxtEuXFOHsafCXDK/f3qj5By8oS5PSOe6DzjAeaiAQt1bCf94aTYi83OBNGLhYXmTXfC
	 hVvYuuZm1KVlAo9zavnjxk+Acd2z3SYUCi4/1qRXgHMMJmwDm8GerNxmrBKdQYxQp9HS5
	 JX54OC4zUGXx9nT9xbdovI1Prqumlod8MSlm+asFnD7uXD+LhhLIw1Yt/Onxwc8LbF9gt
	 LoiXbFjxTylG4dzHL9hdK/PBrl9mHfwf7hOy6nHNtqkt81TT7ebMnJpZN4x8HDfAJGjho
	 eQb3roaMhtW4XJk2qwIEwrlOdec16HiX1y8zj5DEgnFQBgkR4jTQ5/8NtsYuoWeN47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027311;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C0T3KCtEyY0BKamNWu+tAHzYgsY78vvBsolotqQYrz8=;
	b=SVA06NxD5TtIQspNAYEZV9QETxNOWrbbPkg+fUF4UJc0kHm7ptuNz8dXxsW5e0dd1HmZ
	 20BT7tIXn7BzZ7rx5hC9Sfod9B9NvE+NXswGWy8qAtdRWrJDzlfDBwFxVbHRQYvHdkohp
	 qHEAV+//PouOUyaNmBmm0mRNKC32jc6e4ajLvdUvzgR+uwfMnrKhBlS/BZNmaT2vgd+uT
	 L6L/VDoNxc2MpALdHOqlBKegQcYKeJmG1xKezutRVi87/JeKz+1DPUoaN+tO4gsZ/qTJC
	 1Qza+0gVlEovV0gIznc3YVQSuS1KY5NTCUZc+rEmTveKEaRPi/+UWnlgI+JsmYc+tAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8N1uJKS;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7654F606A68B
	for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 12:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7654F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8N1uJKS
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f738ca2b60so9722595ad.2
        for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 04:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027311; x=1798632111; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0T3KCtEyY0BKamNWu+tAHzYgsY78vvBsolotqQYrz8=;
        b=Y8N1uJKS/X/pUn8S/zFG145x1v9cl4cSVeKUV9e1+psnIqksR16uaxQ1aU9vEK6u0M
         c5CGtlIW6iWZiLFQaDzQ7OB81CMEQdG8uw4X7kt7uAWgN7RYPMKQTkBJQE7cUsrxbuYL
         Fmi596L5qAicP6JGvcp8XYWNqrhYZgbnxtqvtWo5glgGmm366sFs28x5+IoYaNHAtC4N
         E3usXnCbxIqz9zIK/vLVBtEVau7qjaqbH1EGw6mia85mDeoOAvW7TVZjwxYrIzRegcR0
         zMdMlk6HOWi6i6OGLLJmfie4aWHky8edaduL7wI4HRIlMGm5wahiKMZu6rHPBtqMptbB
         Icrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027311; x=1798632111;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C0T3KCtEyY0BKamNWu+tAHzYgsY78vvBsolotqQYrz8=;
        b=NuJQEno3xDWUUTajSJVsFpL/OBSMvnXJqdYA5wtJLNTh/4YUv/80VTtQi26P5eldIh
         xW2vez5P+cMwjQFmmSxWBT5MBJq4zVozkcUFbfGmsq4cupEOYW2Np7nHLAJDxAG9DH0W
         GXvWqjAHmKVx96RyR90KnvfHSiw/Ch9XMh7MTypA3H1LoOWrS28diwDvqmn5OQyhk6QP
         ta51o4HrWiaXCismM6AuRW9u4TbRZRes4m3qsS50p0gYgs9MFb/tLt3pGl6SgKyg87tq
         6s/rg72zKDF7bB97ACAJeafQkl8TVaunLx2qp/UWxe8ABCNwJcvVaHOZUcUQysAxEFId
         nNQg==
X-Gm-Message-State: AB4q+uGZBKpPiUZJLpLWd0xCZ17Sw4tvdMBThYnhOCsfakYd3oBZJB+h
	1CcbEn2M5TdIdUB+qNFpfXUe/ceBnbfqB+X06kknNgPxGymiA86Z37x4
X-Gm-Gg: AZFdTZep0pqB5pxu0WVZeXBfN177LCpa6BtbbeqAWmtZPgtMqkLhOY4wpNhzVeekymd
	gj9SZoODmGIzf5ZzSsCbbdNDW2nvQK8dv6/uBylG6glS5jylgb/Hy5bSTXsyNIniMmghBZLcRTi
	yGYshAiuViUxQJV65x/NyYW/SDyxFrFWk8793xIJ9uRDnRIIRAPGeMu52F3k70nC713XOd4S7n6
	yMfPk+HAQ0bAQiH1emvUrzXvzP6f5mThapiwB71L0ReYhukJsVA96iG09/slUz5tsrko3jDXMw+
	SS9PSU+3gzHulsBNpmupjMaT0wN4/Ivd1s0OUji+RROzjLmfeC5csv8VrTjO69aIMAjOw7orw3l
	e47e2XuYCT/dvgt9/eZApfoa/uAEbzNNXMyXhk5l0v/8bE7avQLkqDRsAfEclBhXfgfJFiU2eVB
	SaK8k8MEfK/sFuszNZygRpf4PBfFbTVddep2WZVVirJqLOYn4FlKAk4qdRtL0YngYL89tPCupkM
	omBn0vZmS4HBmBXnD2pma2Ojcln/NurJn+xZ0zCsgxGNZuufP5OGjrhrLeAoYrl579EsSxIZEjZ
	8HNn7lFrjffiMYaKU6mg3Yep1pjRUwec3io477lm+QJhRI7QluzSuL0F75ra+jIr65Vqnx4ftQJ
	/aBDO/M9FXKjU
X-Received: by 2002:a17:902:ec86:b0:2f5:3a4b:e040 with SMTP id d9443c01a7336-2f7723da0e8mr41641765ad.58.1798027310624;
        Wed, 23 Dec 2026 04:01:50 -0800 (PST)
Received: from BIH-L-56496.youdao.internal ([103.135.240.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm92737215ad.22.2026.12.23.04.01.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:01:50 -0800 (PST)
From: Wendi Mao <maowendi230@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Wendi Mao <maowendi230@gmail.com>
Subject: [PATCH 2/2] spi: rockchip: Preset mode polarity before CS in atomic transfers
Date: Wed, 23 Dec 2026 20:01:16 +0800
Message-ID: <20261223120116.607-3-maowendi230@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <20261223120116.607-1-maowendi230@gmail.com>
References: <20261223120116.607-1-maowendi230@gmail.com>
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

__spi_sync_atomic() invokes ctlr->transfer_atomic() directly without
calling ->prepare_message(). rockchip_spi_transfer_atomic() currently
calls spi_set_cs(spi, true, false) before rockchip_spi_config() writes
ROCKCHIP_SPI_CTRLR0, which can toggle SCLK (or flip a native
SPI_CS_HIGH line) while chip select is active.

Call rockchip_spi_preset_mode() before asserting chip select so SCLK
and native CS are driven to their idle polarity before the target
device is selected.

Fixes: 324d55c0103c ("spi: rockchip: Add an atomic transfer function")
Signed-off-by: Wendi Mao <maowendi230@gmail.com>
---
 drivers/spi/spi-rockchip.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/spi/spi-rockchip.c b/drivers/spi/spi-rockchip.c
index 4719b8122..428314608 100644
--- a/drivers/spi/spi-rockchip.c
+++ b/drivers/spi/spi-rockchip.c
@@ -786,6 +786,8 @@ static int rockchip_spi_transfer_atomic(struct spi_device *spi, struct spi_messa
 		return -EIO;
 	}
 
+	rockchip_spi_preset_mode(rs, spi);
+
 	spi_set_cs(spi, true, false);
 
 	/* make sure all interrupts are masked and status cleared */
-- 
2.17.1

