Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059402;
	b=cfe/xYUTxYkNcqkDnd3MTWLvh5hSwHvo5JOlntE9GUsrbuqMz0CEztIXbd+R9RiWNxR5
	 M8CVZbgG3Pj6uf5hIlXtEDd1DSZnkOEwkiWMfyS1BinTcd2yGcQrHfJmtEwjuSaZnbGf+
	 E8dRa6ot2R2IyhtBHA0+aAQWreKwmY3J8sVQxj09e9JpuPH8PkHoBRTYY9jdjGaTJSp+0
	 STaxpnjISUTwKI6qoxo5bTGRau7jb+cK59ZjZkW77kv9kN+ugFn8k9PrTpysSZM70DOJx
	 +EMj0BBmTUEOM0TUQGZApJBDvaoV0jGqlcDycUeCy117WNEV/68GtVftiKj0WCyX/ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059402;
	h=Received:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2cTVLhk5mHslMCP5gyJUipHPWIe5c4qT2DevbcwpPxo=;
	b=TL1rhkJIqIYKlhZaUwpf9OvxXS3AL22jO/MvHDhxVVPnBYmC5qq6jUv8ENLEh7XmaOql
	 TuRwsfWEdH/+6rIk2Ctog8i+z2Yl3plFslTW+fpBtqblKeMqqemM7gLU8fzJhk2tgNdgc
	 uoHjjf4txTEGXWIfNzLkidRvHIEmHiNeY0TZJzt7D45fUvHb8ESwoqqBWYaaSRUdKAsJi
	 RkrWGTosNQx/5vn0o4sVHB/bZwOYFAn4C+zSHRVi6g29SYHjoaT62mX/qNWlzlRBEv2g2
	 iHC3KvP8NDq1HVjwa0Hn6NhbsP4sSOYO+kQbBLMpfH87ZNMQaNEP9wqqw1eL37SBfxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zimh0ihQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE3E606A31A
	for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 20:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zimh0ihQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D54DF1F000DA;
	Wed, 23 Dec 2026 20:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798059402;
	bh=2cTVLhk5mHslMCP5gyJUipHPWIe5c4qT2DevbcwpPxo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Zimh0ihQQAvSnc9FJct/fphuXrwA8ZzeEBlY70ddUjT0vOdTcjjwOq28sShkiPC+M
	 4hTWoAisU5RcsGWYrJ6q8QRuMDrmpv8HSJW530nbcthn1mDsf6dxRK+UPiOIdhA7rC
	 /7zT1sauZSBVxdd1EhyA47cMtFCLWN+CEWM2IGg3S0E4ZNDyetZX+z4tOtEX7GzzQV
	 afAjLyzmg8K+PVTkg4CfV7sjyf7avKks7s9SjceCXQ80iZ7RV8dovtLJB3541yHAj0
	 v7wvvus2MbxU0D00ucAlbkjf70VBMf5hiGdBER9GcHztFunzkpTuxNvWh+hCIZi8f6
	 Vdf9Ox/E1+oSA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id E05F93B9CFDC;
	Wed, 23 Dec 2026 20:56:39 +0000 (GMT)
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
Subject: Re: [PATCH] spi: airoha-snfi: strip plane select bit from dirmap
 offs
From: Mark Brown <broonie@kernel.org>
To: Vikrant Yadav <vikrantyadav4802@gmail.com>
Cc: lorenzo@kernel.org, ray.liu@airoha.com, broonie@kernel.org, 
 mikhail.kshevet@gmail.com, linux-arm-kernel@lists.infradead.org, 
 linux-spi@vger.kernel.org
In-Reply-To: <20261130162743.12168-1-vikrantyadav4802@gmail.com>
References: <20261130162743.12168-1-vikrantyadav4802@gmail.com>
Date: Wed, 23 Dec 2026 20:56:39 +0000
Message-Id: <179805939926.962067.7228703610746560116.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1183; i=broonie@kernel.org;
 h=from:subject:message-id; bh=ktvZgWq7WmBISsrgIsHu6AQeTzgX8ouz11Fp4OA1IJQ=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ1TNv9Nvzc9G9DgZmh9KqulhjVw8+kjbbV2e7XjbOsv
 +xwebtPRykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACayIImR4WPtjabIkJyk7s9V
 Dr8tZv2TdPCU3/zGsXT+bAajJdsDuxj+F4U9miIYn/ZIjlGji8Xry+1THAeqxLKlpNmOv5tvIyf
 CBAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> When a SPI NAND chip sets SPINAND_HAS_READ_PLANE_SELECT_BIT or
> SPINAND_HAS_PROG_PLANE_SELECT_BIT (e.g. Macronix MX35LF2GE4AB), the
> SPI NAND core ORs the plane into the column address it passes to the
> dirmap callbacks as offs:
> 
>     offs = (plane << fls(page_size)) | column
> 
> For a 2048-byte page, plane 1 sets bit 12, so offs is 0x1000 for a
> data or data+OOB access and 0x1800 for an OOB-only read.

> @@ -565,6 +565,9 @@ static ssize_t airoha_snand_dirmap_read(struct spi_mem_dirmap_desc *desc,
>  
>  	as_ctrl = spi_controller_get_devdata(spi->controller);
>  
> +	/* offs may carry the plane select bit, keep only the column */
> +	offs &= ~desc->info.offset;

Does this work with SPINAND_HAS_READ_PLANE_SELECT_BIT?
REG_SPI_NFI_RD_CTL3 still gets written with just plain offset.

> @@ -758,6 +761,9 @@ static ssize_t airoha_snand_dirmap_write(struct spi_mem_dirmap_desc *desc,
>  
>  	as_ctrl = spi_controller_get_devdata(spi->controller);
>  
> +	/* offs may carry the plane select bit, keep only the column */
> +	offs &= ~desc->info.offset;

Similarly with SPINAND_HAS_PROG_PLANE_SELECT_BIT.

-- 
Mark Brown <broonie@kernel.org>
