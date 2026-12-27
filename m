Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332317;
	b=ovquk4moQXPorMuf9cVUXYkbki4z5OZyzd5fkgoXIZA5/aCUU624e00wInk5UXoXvTV/
	 m7qyGlI/4f7jtSLuA2+qOcVvvLA5OIdxko1rYrFd5QujzVQi20lR8DlG2QL3FNPTz5UQm
	 aOkS/8Fk18o2tGgglV1W0oGrBTZ9swqVCKRjlSB+DiSYsvrSTgo0B9xn7f9OEWi9ASnUb
	 uVNRxyC5hJdsF2aH25pkWpdsBW4UBmIWu9Mpghu06Q66kT+CwpGxvMWjj05YEVjAfq7Sz
	 kdoik7ZgiB7Os4NZpIypWFt85xRGfnbGVgFswZAgxt6vz3y3wlk4hoy7klLg60M413w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332317;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GozB3qleBJwC4qjKKsrHgFD0YbZWQVpxX3FL4xRU/2c=;
	b=rc4VVxTyvTHIISJ61bTapy+5Qg3PJvc0jNduD20Ia4ve1shyaIXES5YayZyPDVDgHxRM
	 eAkkSaOr2uy9PupyVIwIa46bYVaRbiOuKrZIx0YPVjeDE1IhV5YEh1kctBgHzWFMuXQVZ
	 CQhN5JI1imI4j2gSnjuen1csesqTCS2l+lDmXTXQQPaSHTX0GoCYc5FuZA+i9zb/oDbDf
	 BRwqRhnX6trMgaUj/Qg7HnKWe9yHVDqv+iUtmKCp764rNMfRhZ+x3edV712oQOe3heTPn
	 B/mxflx9UWu5RaMcK36yi0QqsF8r3sJaY7/vvMk+bIsJync0Sn/SKKmdb4vauKZvBVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJwCNqb+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2E7606A320;
	Sun, 27 Dec 2026 00:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJwCNqb+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43C971F000D9;
	Sun, 27 Dec 2026 00:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798332317;
	bh=GozB3qleBJwC4qjKKsrHgFD0YbZWQVpxX3FL4xRU/2c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=CJwCNqb+IM9y7b4znNyiHHRhwbpe5kfhjiSzmFbI1xBXF971p7M1V1V7qScs5cDkx
	 Cc/adyfeyo4Z33E0+qDTY5QnVRrdOQ4sd2i24YabFIMNm++LHHOdSVqtXOjiraQgUL
	 z34pzgjqjvyu+Kd83JGGoxw/ACgoX1vu9NUQLRpIKwh0Dwr5RXAE+A6zwVX1JCygg3
	 sQOm3+qOBc6YsiO8PbFAl7E5hq5lsgy1Dml/omXITbFE9yLcIjyPd1ApwGxSUdZx3r
	 giauq3yGdOF95DQxCJ9VbS8MqW/SSDVpMCn41HWU3O2iVlpL3dAoz1bhQbdiRN9kMs
	 8sSjcL1CCwF8A==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 452543F85E12;
	Sun, 27 Dec 2026 00:45:15 +0000 (GMT)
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
Subject: Re: [PATCH v5 4/5] spi: dw-g2: Add support for SPI-NAND devices
From: Mark Brown <broonie@kernel.org>
To: Prakriti Sharma <Prakriti.Sharma@synopsys.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 linux-spi@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Siddhant Kumar <Siddhant.Kumar@synopsys.com>, 
 Nelson.Costa@synopsys.com, Jose.Abreu@synopsys.com
In-Reply-To: <20261225045916.410247-5-prakriti@synopsys.com>
References: <20261225045916.410247-1-prakriti@synopsys.com>
 <20261225045916.410247-5-prakriti@synopsys.com>
Date: Sun, 27 Dec 2026 00:45:13 +0000
Message-Id: <179833231317.962067.12324018508387911240.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1804; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ftNvO2ZUwQOKw/jnKfDiRuqXyLVF+PPJ5Sq3ak9CndQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIN4me/f351vs4Gn1oB5UP8iz90v+66vuh3k+Gi6VFKT
 uvSzbcFdpSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiCcGMDEcrNGpsezrm3i3b
 sJ/14A7JFavd3k2JtpnEFaA+q4i1o4DhfyjLTv//cZN/8wVumRZzeqm0+NXyu8tarhssiDlhK5q
 Uzg0A
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Validate SPI-NAND style operations in supports_op() so that spi-mem
> only hands the driver operations the hardware can frame:

> @@ -212,6 +212,8 @@ static int dw_spi_g2_setup(struct spi_device *spi)
>  	 * block and only use transfer_one(), which programs it per transfer.
>  	 */
>  	if (native) {
> +		dws->is_nand[dws->cs] = spi->dev.of_node &&
> +			of_device_is_compatible(spi->dev.of_node, "spi-nand");

This should be done by the board with spi-cs-inactive-delay-ns.

> +	/*
> +	 * The command shifts out as soon as CS is asserted, so any extra
> +	 * deselect time has to come before it. Back-to-back register ops
> +	 * otherwise leave too little CS high time for SPI-NAND ID and
> +	 * feature commands on W25N01JW.
> +	 */
> +	if (dws->is_nand[dws->cs])
> +		usleep_range(10, 20);

This seems like something that would affect a lot of other controllers
if it was really what was going on, and the driver is already doing a
bunch of setup including a controller reset.  It seems more likely that
it's something in that process that needs the delay, we might be
imposing an overhead in more places than it's actually needed.

> @@ -1117,6 +1210,7 @@ static bool dw_spi_g2_supports_mem_ops(struct spi_mem *mem,
>   *     across FIFO-sized chunks.
>   */
>  static const struct spi_controller_mem_caps dw_spi_g2_mem_caps = {
> +	.dtr = true,

> @@ -1164,6 +1264,7 @@ static int dw_spi_g2_exec_mem_op(struct spi_mem *mem,
>  
>  	dws->cs = spi_get_chipselect(spi, 0);
>  	dws->curr_spi = spi;
> +	dws->dqs = spi_mem_has_dqs(mem);

spi_mem_has_dqs() was removed in current code, see 5520745c6e300 ("spi:
spi-mem: Clarify the conditions upon which DQS is usable") - you need to
convert to spi_mem_dqs_is_usable().

-- 
Mark Brown <broonie@kernel.org>
