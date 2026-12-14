Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235888;
	b=rw1w0/5HyXknmpM99F2rm2O6DsJ4SHst5AUJBHaco5jBEC/RAe627h73J7VnNE05CD2h
	 QpwcoT0uY2vyD/5AUuTQTU7E5EJr5ERPk6FzU3GHuKaoE+dCvNTvx8D4aEKXrz5nzlpQG
	 iGrrGAd3BBisZMGuLOs4CBTvlI7AU37LPDzRIGNxxbdn92QoiYdDV7Yb/h5NRMkZQJlHr
	 F/1uu7iFKZigCR99jR4vQoNUlMtctpfj1vFsT0d3yOhJZe2o9LQ0b3EkkwpCpMyzH2v2b
	 T5n7BfsLmRM7DMYeSdWSpb9fGrFF3U9HuTyn3JBG/P/tMAjtrCw7WBEKxFXmoMqHJ3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235888;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NWPs/ARv/a3FKuhGuVB3ikxKC3gVPVup2aCgG2YuB+g=;
	b=YfTtEubwhq+5dNA65CyqkHWvYwtCUsN6FkXjvjymeoWfu/i33GVyyCrBDSX9eovaANit
	 yITJsS9Z5iTjpKFbVPHfZTuqlXpIrZpS6Mm+VFn0uzaBUh/wMBez85p7wn0zZXORSs7ZY
	 oxhtpSZCZZ2wAmaDXfqbMjYLANVxojceJ6TWf3PgZovcStgcMRucOKtgUByOPfr0rFnK/
	 +bBwAUbsg/I7TERWMdLmrb2ci5FKL9m9dyO901eTKcBrRhv96FxjcnwgeGP3CKDEU649m
	 ceXMyrdaP0B2h5/iRQAgPVo77EBR9wja4juUwrXIqPJ+Q+2xpI+4Wx6Cg8Owf7pW7AQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odmqwCnK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE093606A338;
	Mon, 14 Dec 2026 08:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=odmqwCnK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235888;
	b=yWSQRk1tB5QJdaynjK3HoWlaPGxEpc1232kn46bOUU1w44EDrzZWlsOWhK9tGnkg/sol
	 p0n1L7RrLckO0JkzHuC9WXAEqcHZ+wdv3/msLJxwZxevM6TE7xE+3BQoOwJN/DEk+XuWv
	 NxHow/cl6+tHxDhC5MkPbvfdHqxd3njgQcSC8PgNYk1tYCK677h73myisypOP6VsQtqRh
	 d7uzinPBfkRqkTXuBpbLgLLLRKI+64+Q0/SZbnTf1w+92bPsByleUzEm3ASik72fRJ+99
	 TUEZzovD0bj9562M3wD6+kkEAw715FLbRZOAj2SBmaKfJzsp+vYEGzsmL+Oa/mOvzsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235888;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=NWPs/ARv/a3FKuhGuVB3ikxKC3gVPVup2aCgG2YuB+g=;
	b=2RHenoVDrUCs80G9j+viUL7ZadBFeeG/Ud/4E/OZ4Nqr2KL+I7HYO+5BD66r0kpebudY
	 e/ziDv6rlA73ODQoM71miiuayneiRCz79pmXAoZGKCdgZhUf5OBIYx5VvUSk/dIJNayuq
	 LAL5SvZz8IuL9+7lYDVA8c7xHzCsvcxY/cGLVcUNtB6XfbnVmYRF5FlVF/N9Z54hElDeD
	 qBWQyl9YX7NZX/l9GmqTubh6cGTx/XKavvIlm7u49tT3JWwAnqmes1inXfcURTPSf4ykj
	 m0ZimYN+cFE55EoVJZfaALRzaAc9HtK3Vor/km+TY26Ssp4YpdQJG+B3XmHNDwmGFaw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 024D71F01568;
	Mon, 14 Dec 2026 08:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235888;
	bh=NWPs/ARv/a3FKuhGuVB3ikxKC3gVPVup2aCgG2YuB+g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=odmqwCnKCHtWJO3jnhYxDEnY6VQvqZHQoL1QuRFM4YE3k3bp5wlVk44yW82IIhQ8b
	 iz8pjFvteuBFPHzQwVaXUyH+fWIfyoqApfVIk3bQqEGwyFPmtuc2r5RQhm5PMXTa/v
	 PKETUHtA8NDlIzhEsfvgodfzNVOQp3CFK9csynr0sA42TI1i0QfGDQK4p5wEh8djPs
	 HXKvpHmKttEQLRcB6cqTtT6axIg9n94LCenxDsunul3P+b8Pqjp3V/4FlSZUEJ9NSg
	 RzwkncdoYYs/39OCdhbbauXu7jzEhKzyadmLPXi2pTwhdJ9hQEc4HK/9UFezqBSIlo
	 /YsXW1KezYfXw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 842B253A6C;
	Mon, 14 Dec 2026 08:11:27 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Mon, 14 Dec 2026 16:11:25 +0800
Subject: [PATCH v3 2/3] spi: dw: mask the whole IMR on reset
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
Message-Id: <20261214-cv75-spi-v3-2-388f32ffb61e@ambarella.com>
References: <20261214-cv75-spi-v3-0-388f32ffb61e@ambarella.com>
In-Reply-To: <20261214-cv75-spi-v3-0-388f32ffb61e@ambarella.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Serge Semin <fancer.lancer@gmail.com>, 
 Conor Dooley <conor+dt@kernel.org>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org, Long Zhao <longzhao@ambarella.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235885; l=1419;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=IIeYdCCV/YCek6vVfu3fBHGRNlCdqE6PfkYweFTey0U=;
 b=OnY0YiKrhYWmRG/3wGiYWJ5pOJ7J5RENPvfEhhr+jkaATNsyS3l+c/N+S4wZGTi4NWa41oElv
 zEh2xIJ+yPLBzQr3DMpLkAKmuPAQyERQU57v7WqmJP5L4x9oOYtm56F
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com
Content-Transfer-Encoding: 7bit

From: Long Zhao <longzhao@ambarella.com>

dw_spi_reset_chip() disables interrupts with dw_spi_mask_intr(dws,
0xff). That helper is a read-modify-write of the low byte, so any bit
above bit 7 keeps its reset value. A controller that resets those bits
unmasked then holds the IRQ line asserted, and spi-dw never services
it.

Write IMR to 0 instead. dw_spi_hw_init() calls reset_chip() on both
probe and resume. Later mask and unmask calls are read-modify-write,
so a bit that is already zero stays zero.

Masking every bit is safe for existing users: no in-tree driver relies
on an IMR bit above bit 7 staying enabled after reset, and new
controllers are more likely to add bits with the same 1=unmask
semantics than to reuse them differently.

Suggested-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
 drivers/spi/spi-dw.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/spi/spi-dw.h b/drivers/spi/spi-dw.h
index 4c548fde89dd..f7a6378a6be5 100644
--- a/drivers/spi/spi-dw.h
+++ b/drivers/spi/spi-dw.h
@@ -320,7 +320,7 @@ static inline void dw_spi_jhb100_mask_intr(struct dw_spi *dws, u32 mask)
 static inline void dw_spi_reset_chip(struct dw_spi *dws)
 {
 	dw_spi_enable_chip(dws, 0);
-	dw_spi_mask_intr(dws, 0xff);
+	dw_writel(dws, DW_SPI_IMR, 0);
 	dw_readl(dws, DW_SPI_ICR);
 	dw_writel(dws, DW_SPI_SER, 0);
 	dw_spi_enable_chip(dws, 1);

-- 
2.34.1


