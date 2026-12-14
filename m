Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797235889;
	b=ResnRLO9vaDN42qJaQP0yT9ZN55Axe298czctuPdvBrgkI52f30KtTgnIVNk/pL3dTu0
	 C/SEjpZN2SkVvLbaw2JFzgZ2wmDSQz2tN93/vW/EAM2IZ917IRD1A0XwQxAq0E5rzKosi
	 Do79Jrmp+CVYTKlyjY73QYO0n5VHP0/rXKynbyV4ATmsss6RxyNP/Z6K9t/WG4pxcP4Ml
	 cuaVFQR4seTpEhhbNgbsI2T0e85uKaNJDushCr2czvd+8p3ztJQcmnyRBO+Fm9h2cwlPP
	 yKiDPj3vJ3Loc9vJDmfRZViXFgG5I5BD6c98S4/OnVpMOJPdzMzDm+RaEneAqRGm/tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235889;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yns3O2GsR9RUFDx9ZydoELerMGQvrhIZxgFjax+mYZg=;
	b=XsQHg8vMfvsNfvFJST6gnDqNK7oPrrcf9ths5NwzXJxmd7Viy4WkSNGJw0/PbYDsfNQe
	 QWY37fs1UEEZCW7y3TaWJeu4SF9Yt80XqhsmVSDyDK3urv4clqpuRaqu14juQQ1LT7MVi
	 Rni3B8ZxXr/tvZ6gaj5yddC83H8lb2G23LfaAHwIHNRroXqi81ZBr5pFcyIcpR8B5blcv
	 KM8KPu9SreXV0uTpAn0np6WpmZ0ky6T9rFXrjjrQs8B3O24ONwWNhCeu1k3ZXkSnRSuaZ
	 VGIadBUYBgL5A186R290T/UIN1F1UixhGyUrrCxvv2gfGo1csMYEpri4VPFJoz2pEvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrTG6fgF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFF27606A33C;
	Mon, 14 Dec 2026 08:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JrTG6fgF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797235888;
	b=0/trwbbgz0qfXG/O5P0M6pyf680TKTh/X3FBpmvBY/922Lw2cmjTIxIcAEHHtxTvNr5j
	 58kR7sIO4SDbr4eGmeMXNedsoW+lKld2xnx2HiUhGFR9vDawsL6GvPIR7/NTWuXq6jhVq
	 1BxDOAUUtAphnmQix15gEfbXIVWjSpxO70ymeLJe/odURScoCzuDKA6ki/Jtwc4uSWq3z
	 ztPV4c44x/6tjDje17cWRQ9w34KDd2M8Ei0rskAHO8bf8hnRwZECyvdmwJyUMsP8rXZua
	 jZyCOyXETup6i+vv2NhwIXMBcfCbSQrom8TEQlD0lIGjRXBcxm+BionDHARwBRbKn7Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797235888;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yns3O2GsR9RUFDx9ZydoELerMGQvrhIZxgFjax+mYZg=;
	b=x7R5PfQHhOgx37nOh21cbMtuaGFubJlO8TqU/7cd9mtlTaG+Bc5xifI446pkCgGHyMF8
	 rEcA1Aas8fEul689t8BQxKO9Bz7xxD8D7PK6yIFJ7VbG1OM28nsOmmynYcVUqG6v9tX4j
	 rUAcDWp0c2HqQou4jQxWpVO54shu5tmmCqujemvOMEMN2YXVX218mtBCNyqAfY16mNOjm
	 MmXIvUikft9dB7GuBeokAYKO/73f25jNn7xe2So36yquHwgkU1P8mxJQlGCPh0guwpBlL
	 z/1cuQp15BYeXuzqZT7yd77OuQKh7+rL9B1UU06Eg3ZbmpYDdjcTcxzfF++NJ1YzMfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 36F6D1F0156A;
	Mon, 14 Dec 2026 08:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797235888;
	bh=yns3O2GsR9RUFDx9ZydoELerMGQvrhIZxgFjax+mYZg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=JrTG6fgFS4GjkW6ELOO0xHH48WHT7WVddMmEiR78rOuabFPdjjqDTIq0r3qAjgwhC
	 kGqGsBMvZboGXyr+94cQhNsWH+QJHc/lqvtXoNbk7dHEipLYE/23yLDzoSj0RTuny/
	 hHj8DZI4rdiaYhKti1kLmrOP5XPzZzG12HDGVShLf9Tpg6a7U4QVWrY9u9k7Le/RO2
	 OHh6qIAWJjH9v79mByHuam7zwJfmFFK09m4+pm37fD6tNipOpIkrK4H/Y/H9QFx4NO
	 y4iYy2BnxeTM9XSirETsFwLGYU20rMaEymCA0YCQAD3Hs7faMCNzhNohb+tafC7ZMa
	 k5tcoMCWbjqeQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B71AA53A70;
	Mon, 14 Dec 2026 08:11:27 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Mon, 14 Dec 2026 16:11:26 +0800
Subject: [PATCH v3 3/3] spi: dw: add Ambarella CV75 quirks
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
Message-Id: <20261214-cv75-spi-v3-3-388f32ffb61e@ambarella.com>
References: <20261214-cv75-spi-v3-0-388f32ffb61e@ambarella.com>
In-Reply-To: <20261214-cv75-spi-v3-0-388f32ffb61e@ambarella.com>
To: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org
Cc: Serge Semin <fancer.lancer@gmail.com>, 
 Conor Dooley <conor+dt@kernel.org>, Long Zhao <zl020895@163.com>, 
 linux-kernel@vger.kernel.org, Long Zhao <longzhao@ambarella.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235885; l=1641;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=q4sk/7cEevoi+tJycQHqJe9YjhLNlCDIwMFO5PikagQ=;
 b=PAfD145mqcVLWSrMhj1lrLvq5z56DhNz1DuRI1WaobsYntj089dylXmHr1So/8fKT+zUyXnOo
 VB6HbYrPzoQDptASFKelJHb25qtCQcAx/8pmUYeYptVedtKRcEiJT2B
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com
Content-Transfer-Encoding: 7bit

From: Long Zhao <longzhao@ambarella.com>

The Ambarella CV75 SPI controller is Ambarella IP, not a Synopsys
DesignWare licensed block, but close enough at the register level to
reuse spi-dw with a small platform hook.

TXFTLR does not support the generic FIFO-depth probe; the FIFO is
32 entries. Set fifo_len in ->init().

This patch is PIO only; DMA is left for a later change once an
Ambarella DMA engine is available.

Signed-off-by: Long Zhao <longzhao@ambarella.com>
---
 drivers/spi/spi-dw-mmio.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/spi/spi-dw-mmio.c b/drivers/spi/spi-dw-mmio.c
index 665805dea360..26caf0209ac8 100644
--- a/drivers/spi/spi-dw-mmio.c
+++ b/drivers/spi/spi-dw-mmio.c
@@ -368,6 +368,18 @@ static int dw_spi_jhb100_init(struct platform_device *pdev,
 	return 0;
 }
 
+static int dw_spi_cv75_init(struct platform_device *pdev,
+			    struct dw_spi_mmio *dwsmmio)
+{
+	/*
+	 * Ambarella TXFTLR does not support the generic FIFO-depth
+	 * probe. The FIFO is 32 entries.
+	 */
+	dwsmmio->dws.fifo_len = 32;
+
+	return 0;
+}
+
 static int dw_spi_mmio_probe(struct platform_device *pdev)
 {
 	int (*init_func)(struct platform_device *pdev,
@@ -534,6 +546,7 @@ static const struct of_device_id dw_spi_mmio_of_match[] = {
 	{ .compatible = "canaan,k210-spi", dw_spi_canaan_k210_init},
 	{ .compatible = "amd,pensando-elba-spi", .data = dw_spi_elba_init},
 	{ .compatible = "starfive,jhb100-sfc", .data = dw_spi_jhb100_init},
+	{ .compatible = "ambarella,cv75-spi", .data = dw_spi_cv75_init},
 	{ /* end of table */}
 };
 MODULE_DEVICE_TABLE(of, dw_spi_mmio_of_match);

-- 
2.34.1


