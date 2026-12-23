Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027302;
	b=KdeX+3yevBBQWxttS4DUXiifsPi1qGlX1j0jInBV3RlUmf3HBlVyF05J3tUY+iO6EJ9p
	 qBEuiKlVyhHWMGtjEHYuNYNZhCvB99Cg1ZsnuqPJ28pLxfobVCXY5g+seVYEGVC2azzk1
	 gTwbaNvCSpXjckqWMvItUzLjXYY7h1jJmeVmMxvQssy+rv/ZC4zRLxHOjx7dqaE/x4abU
	 qZ3IqVeS71B+Z+O4wZpE/reRI0zHblNl99NNemUMwp1uqPv1//Mqf225RY0FCY7c4VDTm
	 Cuuz6N4h6dMlPJ984+2rNu8rPOdmi8o9Jtn37BiDTtxEJcVQTWOGCtcFE8AyQNns0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sSGHhoEy8MNlrw+kmyoINzN/ijLrLCt3ue+yhIkEzGo=;
	b=JPtLJYf5LAXh7QvUA1Orfcj54H5rJa5y4aHra+c8G9bMCDMXJlVhvLx/OHOng05dBUZE
	 3rxg1uBFafoLHpCwotrgCMI7c9HktL3tEwtL+rB4eIsgKzKiree6c60lKUg2SvsOs3S0N
	 2X3eR8iTieGiorPbyYfRxWVkei3a3YiezhUCQkNGhcr6eBLrWGji494URdMAflt/oyl/7
	 TUZw/Sk9jQ6DyADqr/5s0NXp+1rHiQRMerb2gZL35uLP0vzM8/HTOF4jMit76jougVfbC
	 t7asBdbGPNpe37or8z32alaXT7bPt60weF2B9Uw4pjMiC3sDJAyzo1UP0CSV8OwJdGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oanVz6xx;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0804A606A333
	for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 12:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0804A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oanVz6xx
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f59f770a06so10834915ad.1
        for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 04:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798027301; x=1798632101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSGHhoEy8MNlrw+kmyoINzN/ijLrLCt3ue+yhIkEzGo=;
        b=oanVz6xxzgn3lHuGvSn21261mlOnBMbLhjYYlxdf8P/xNRjz7SIJxbZA286q87LwJT
         3VSy+YQVrK5m6ebPrqjaND6Vqb82VlrB8NxpJuKFto8ghTGHXjqP3h5ywW2NzrW1ZHzv
         qjolaKef995Dx0o+lHdMH+zHvpXVAoVm1zSaAGho4qDT0FCC3zyNj/v9D/HTAs3cjri4
         I/qyFOCX33TYGptHU7OdmynNFkEpS2ZLu4NKNuOirzqgHhmq01rJcldyqdilZjjWbW3Q
         EkpkOlUakHgZgn8JamYREwz9YLbDP3K42NfwyaHNiOVLSJE5tmD91HDODJpbZLwpPjED
         3paw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027301; x=1798632101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sSGHhoEy8MNlrw+kmyoINzN/ijLrLCt3ue+yhIkEzGo=;
        b=Ruxo8+IHo9zVsib/OXJoB22vX+OvfQVVCL9PKMNPLiqTVqnO/LewaZ9KwQlt08iDqu
         Rako9QyXQseLq1JoWhLwQvBaUuG2WVxC6EVmuKBkr6yNDf4+bF8iuMVcvHKw1r1EG4M6
         bBOo7JHyLgD7r3+qQLs33DfBbvA7mA3TBchfG/mvwsT5eX1JbpIbQDAyMmRazSe54ToD
         1hSWXo8I8inMcqQqnX5j79Zio88W0G2zSlWhr1ii4hayJ9Ak3uIJLMtxFGI15hH60TEI
         kLQ5YOXpaB9kn4M79M5c3IZZbG8IuqhKzbikb0Nu4JQ/6WyjRZsUT5LdBm6tXQE9bWwc
         bLOA==
X-Gm-Message-State: AB4q+uHr+aNDN928mlndqhND0M/gPtWNbtSTq6I8oBJyJzoq0IDKbnhv
	abXYTnthkHlowCe9mujQXg+i2eUlQ25JqBs3hEWPMuqblbnIV683mNgB
X-Gm-Gg: AZFdTZcxXLDi9VPhKPUTD1xN088+ulLA7OCNK5G5I8jSskAfWRotv24Xxzik8+Sp4zT
	qaTYoaloUGLpdHwzPXckZNRdjDVSEaDb9PRrDM+1UQgRZYWfrmJ/GbUVEyd7JXQXtZSongdhCXf
	xk6otuCKH8/LFpVrV8A6+U30O46xQrwJs4cZEaG9I1DLIb7qUT1JaEgAYLPgUlX3A3MvPcxxlDC
	GdYHpN6sdHRHq7mDYNHUUamvXme254ETTaE9XCXAqqfr6wy2a4+daXESxF+BS9XCNpWuZ1/lnBG
	K+sp5NQWZ1P7v9HuYHLWNUUfl+AOEgXjvoJ3+w1Cf/ySKzCHkdhsI3PvUJRstHx/6VwkntQlc4P
	sUt2CREXGnN+I7uQNygcK+N8oeBPJIvx8Na7Twh+7kFhfgy2DP46uz8CwEbBrZPMOt69mUcatCp
	DbCxt6s09ynTHzC1o26z9soFQ7DjTb5EHCl3n8Ra+Uv9zYeK3xJNc4qU81ql+LOnctkcT15jGLK
	0zwTchm1pw76JVtohqIrQdsGxglyY1wIOyA0SWCWTXitTns9ok+le7HsIVuIalbbBYmUVueGjIe
	b5I0RIxJpkMFmCL0091qumX9P/bZzE+M6SjYOSwNFa9A3w2/aitDQF1XanM/5tuLbWL/HryduMy
	QcK3GcGO5zzCh
X-Received: by 2002:a17:903:94b:b0:2f0:a904:dd15 with SMTP id d9443c01a7336-2f77210e90dmr42983215ad.24.1798027301268;
        Wed, 23 Dec 2026 04:01:41 -0800 (PST)
Received: from BIH-L-56496.youdao.internal ([103.135.240.82])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm92737215ad.22.2026.12.23.04.01.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:01:40 -0800 (PST)
From: Wendi Mao <maowendi230@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: linux-spi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Wendi Mao <maowendi230@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] spi: rockchip: Preset mode polarity in prepare_message before CS
Date: Wed, 23 Dec 2026 20:01:15 +0800
Message-ID: <20261223120116.607-2-maowendi230@gmail.com>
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

Commit 3a4bf922d42e ("spi: rockchip: Preset cs-high and clk polarity in
setup progress") presets CPOL/CPHA and native SPI_CS_HIGH (CR0_SOI) in
rockchip_spi_setup() so SCLK and CS reach their idle levels before the
first transfer, because rockchip_spi_config() runs from
rockchip_spi_transfer_one() after the SPI core has already asserted CS.

However, rockchip_spi_setup() only runs on device registration or
reconfiguration. When a shared bus switches between devices with
different clock polarity (e.g. CPOL=0 and CPOL=1 in either direction),
or on the first transfer after system suspend/resume if controller
register state is lost, ROCKCHIP_SPI_CTRLR0 still holds the stale
polarity when chip select is asserted. Updating CTRLR0 in
rockchip_spi_config() can then introduce an unintended SCLK edge or
change the polarity of a native CS while the device is selected.

Implement ->prepare_message() in host mode only (called by the SPI core
after auto_runtime_pm resumes the controller and before asserting chip
select) to program CPOL/CPHA and native SPI_CS_HIGH in
ROCKCHIP_SPI_CTRLR0 before CS is asserted. Skip the write when CTRLR0
is unchanged, and read it back after writel_relaxed() so the update
lands before asserting a GPIO CS.

On RK3562 with a 5.10.160 vendor kernel, bypassing ->prepare_message()
for a dummy mode 0 device left CTRLR0 set to mode 3 from the previous
touchscreen transfer even after SER selected the dummy device. With
the equivalent fix backported, CTRLR0 matched the requested mode
before SER selected either device on all ten mode changes.

Preserving other native CS channels' SOI bits inside
rockchip_spi_config() is left as a separate pre-existing issue.

Fixes: 3a4bf922d42e ("spi: rockchip: Preset cs-high and clk polarity in setup progress")
Cc: stable@vger.kernel.org
Signed-off-by: Wendi Mao <maowendi230@gmail.com>
---
 drivers/spi/spi-rockchip.c | 40 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 39 insertions(+), 1 deletion(-)

diff --git a/drivers/spi/spi-rockchip.c b/drivers/spi/spi-rockchip.c
index 2cd2af3eb..4719b8122 100644
--- a/drivers/spi/spi-rockchip.c
+++ b/drivers/spi/spi-rockchip.c
@@ -681,6 +681,43 @@ static int rockchip_spi_target_abort(struct spi_controller *ctlr)
 	return 0;
 }
 
+static void rockchip_spi_preset_mode(struct rockchip_spi *rs,
+				     struct spi_device *spi)
+{
+	u32 cr0, new_cr0;
+
+	cr0 = readl_relaxed(rs->regs + ROCKCHIP_SPI_CTRLR0);
+	new_cr0 = cr0 & ~(SPI_MODE_X_MASK << CR0_SCPH_OFFSET);
+	new_cr0 |= (spi->mode & SPI_MODE_X_MASK) << CR0_SCPH_OFFSET;
+
+	if (rs->cs_high_supported && !spi_get_csgpiod(spi, 0)) {
+		u8 cs = spi_get_chipselect(spi, 0);
+
+		if (cs < ROCKCHIP_SPI_MAX_NATIVE_CS_NUM) {
+			if (spi->mode & SPI_CS_HIGH)
+				new_cr0 |= BIT(cs) << CR0_SOI_OFFSET;
+			else
+				new_cr0 &= ~(BIT(cs) << CR0_SOI_OFFSET);
+		}
+	}
+
+	if (new_cr0 != cr0) {
+		writel_relaxed(new_cr0, rs->regs + ROCKCHIP_SPI_CTRLR0);
+		/* Ensure the CTRLR0 update lands before asserting a GPIO CS */
+		readl(rs->regs + ROCKCHIP_SPI_CTRLR0);
+	}
+}
+
+static int rockchip_spi_prepare_message(struct spi_controller *ctlr,
+					struct spi_message *msg)
+{
+	struct rockchip_spi *rs = spi_controller_get_devdata(ctlr);
+
+	rockchip_spi_preset_mode(rs, msg->spi);
+
+	return 0;
+}
+
 static int rockchip_spi_transfer_one(
 		struct spi_controller *ctlr,
 		struct spi_device *spi,
@@ -954,8 +991,9 @@ static int rockchip_spi_probe(struct platform_device *pdev)
 	ctlr->max_transfer_size = rockchip_spi_max_transfer_size;
 	ctlr->handle_err = rockchip_spi_handle_err;
 
-	/* Only register atomic transfer in host-mode */
+	/* Only register atomic transfer and prepare_message in host-mode */
 	if (!target_mode) {
+		ctlr->prepare_message = rockchip_spi_prepare_message;
 		ctlr->transfer_atomic = rockchip_spi_transfer_atomic;
 
 		ret = devm_register_sys_off_handler(&pdev->dev,
-- 
2.17.1

