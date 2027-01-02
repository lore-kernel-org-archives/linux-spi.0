Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886932;
	b=WfS5d7DvybtOA07Vowgv4/2DILqzndpqPjLMNe0YRgGQYQGM9JO3Esdc5/nSOxtQuGwT
	 Wg2Yncn668ueTdEjvWQdZrsCXeI30ZOdeao9zjjxFsPBq4Xz+Brqi14ZokH3URa7dpqZs
	 xOFuBSyXQiKijHU/GtCKkS/Iu7yoROX5l0wK93xH2eDvqQEZlHXA6F2PdwJJTOzh7TwnN
	 zYkdz91YAL2Aw1kZGMxuU3EU/DSURXVFVT9UOBHKqulTclHtvGJ6HRMcWxZ7tfl4aFq4y
	 BlUNM7heolte6gHtqdtk5JHYpUYZBGVDbfSqLTz0PEbKZvtNsj+m3TICQm3WFmEdImw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886932;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=4cjjJYuUKnd5fCmbXWo7FI9uonYuLLNKfG6GMPjmTu4=;
	b=YYfs7VY6DTIc2N+TFPGTecupctSRaoy4SJN+4eziW099Y//MVwTWuUN9SJ+5+qGluQUU
	 LI+zRCtlBduupf/psrbamK1uUiSiBAtGgwbB1yCubgizZ8IQFXjfGRip8h+QyNdHGlKL2
	 6jzzsCcQzkZJDFluI1ZgaL6zHTdllFJ2+DD5L76SmhmsIKPE9PvwoISj63UASKVbWx2Ji
	 XNZjAmYOoaF9XO4XJAstGiQ6oaTLvNrb/fZMNeuHlLCkYJFHZEEOtNBven6uQnryVsyu8
	 LT1ApTPXV6/UO0EulsUzjLMIzYVABGgIzbTiE0eWQVeRQ1B3JK8u/vPEaTZo85BKthw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm2 header.b=S7UyFt40;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lvcSPiQe;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B206F606A31F
	for <linux-spi@vger.kernel.org>; Sat,  2 Jan 2027 10:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B206F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm2 header.b=S7UyFt40;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lvcSPiQe
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A34607A011C
	for <linux-spi@vger.kernel.org>; Sat,  2 Jan 2027 05:48:50 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Sat, 02 Jan 2027 05:48:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1798886927;
	 x=1798973327; bh=4cjjJYuUKnd5fCmbXWo7FI9uonYuLLNKfG6GMPjmTu4=; b=
	S7UyFt40Shh8HFwZLSVDRe97+Kutpiy+Al8nwPEEGTpQUW/pdFlK2R6Je1AxWATS
	qCTjCNavCC9fM7gc1hh++zAkqV1CsUc1Rt5dXAcKRchDg+g4uTAl3n5FQBdAgCdR
	MD2Xf0tOBxpZT17841O17TgAl6v8QOqmAGjuxzJCTaOyd2k/SFAj5SmZu5EhEuAH
	DuN2bT8PqgaRH//d0KSTrWGsjNo9kNv+JAjfIv+o4h/K8s2SLiKOjFGeFQE1X7UI
	dYXGuUC5MPpKyHjfBRQ4GdL9D0W88dq5CcM6K9vkIyrWNbNPQdN4bwWO1tA9fNL1
	WQafeaFYNgZjWMWQlnaV3w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798886927; x=
	1798973327; bh=4cjjJYuUKnd5fCmbXWo7FI9uonYuLLNKfG6GMPjmTu4=; b=l
	vcSPiQeXM1rocv+w7lNJcVJVhN6aHRt0w9mi9EAlpyY2CKay+mkBGMO9CdHA/X7z
	Sg6SOAd4LouxPFt5x1eOCri0xbmSkTR9aLEghDBKfMBI6n2OA6pZuCc3LuAWnZL1
	vqxgodb8T8PEE9wVDYGx34T0w87SD8jqVT9B5RX0P9VmkNS2PT/k3jERI8oB/tUd
	rXfDENxqo1AiiZZsuFus6CvhYHKslYPH/4Z/8Gpmdo69NU+Ce/Qs20xns76Y7c68
	pUVaY7FEL3Q5M5f2C3+iaRsQVdyux/EbXY9MwWBrrR/wQdETi75APx5guOE1/08q
	EHvK23Hut0y/Qx6FJRkDQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798886927; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LXNwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:EBAFtWigM/1W6Z9hEF8NPEMy6p2QDm565O4MKVU0G3pGcK1
	eJUIkwKoZFzlfrWsFIKSYuiC/JG3fDB2IQJvNbUO14GSj86x/pB7ie9iIbEuskYO
	wRb7TrjT0scd2WO1qmjI2qvFuxQh0qOdfTMb6aBkOUuD+NJyoEaDBo4+7+CDRGcC
	yyI72iIl1NdeiPS+FEwsS8iCiDdZybSZX2AfXm6lAqGGuDFLfWfVRacjoaRNp1v5
	nyzKixzNJrQW2svn+2AGhTVxzhNSNStyzCCwfXsKhcHNH4VdGO8xsl6r1Oalgtjw
	RLNEWkYNSQhBwnrP0idQAN/q6ntst4p4jDvYvEw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TjZ3fZiR1KSzHW5v7dS5WRmGpoN/CuslH4sUKRVev/0=:4ja60rW+PMouQ60cND4ct38kcDbaVIauz9puh1DAjsE=;
X-ME-Sender: <xms:C9Y4a15R2D4rSdg9AgqPh6b28gBzYEMDCojLIM-leOW3n2rCxpevAA>
    <xme:C9Y4a9vsa31nV2RVFMewcWwKOUWW7cQRZ2kLhp-WJc_1PYtMPqB_2SKVKWL2Q1c6v
    VZoeLtgM0brZjtEExIx3LTuYOKClZHhjZp1QwDpRoNfG11IJjPuKfo>
X-ME-Proxy-Cause: dmFkZTEczWhUuae96cu9LCh6vbqMOWD7FO15EhHAVyXHSOv4mBS+6dcoqk9dNDUXYyrAQv
    ZphWhyejh8YmPj4VTdtqFQQWrjM8PWLChxTNd0hK0DpvXEI8H38VfZgtKgQo2/R/FzvCLs
    sC0qSrt9a6QKxajHYGNw+EszXiJGYxqIU331zHgwmYl/IMug6BpZ7Pekch0EqWzG4xoLoK
    ajRdIEQFRpyqAY7qwEgo+zGnbP2Q61k/6NrHtLVY02aRw0vIx4AquJgbBZe4vQiDFYzSMV
    x9vSwRVKlSnKrEilTX1l+WeHCbUQhTegPNlv4tQcIaJF8S3j5MKKComlrO6Ivx9AuEBRru
    zm4igx8WAliCtbejtci5+TgYtLIsjHFMwKupogoRNxiT3W8sYIgg9L+ZoEscFK5dEVgBKb
    CIzl0kxflcQbJaDueRFNDITOT081KoiwmIVzCwQQ1uzV66+o9BeRWBO2AlqobQGHmy6bC2
    Y47/wUPa/Qg4EoAkWGzzQ9yBvl0TBc+M+RR7Gk36DcHzX0ozlVvytj6I269Npwk6XYrctd
    iefVVBr9xLK4wOTnuNVtVW4tJE7u2dTvtWeZF0QSHkiiB64lDtp6wWFajRPekcQ1vAIjRX
    sfypT/oiskKXj41/C9K5T1vaOJB3iPfwfvM3GmiJjIEyj8PBAFzEBhr5NsMA
X-ME-Proxy: <xmx:DdY4a99mauI2fIzNhI5Xn32QiMGEY1Cyf5NQlAwRSTdAVw42shrbBQ>
    <xmx:DdY4azNR77xgBubOpJk8CvNylnKvDsah3oc1SMQt0m-2nWb14mHZ6g>
    <xmx:DdY4a7Eh877R2R3rOqoxuAung3-GBnpguDxKBhTr230POY6FjtNQsg>
    <xmx:DdY4axS48k53oL3Pf37jHI9Sn6IsPwYyd7qJ-4Sh0ohbKN48TDtEJA>
    <xmx:D9Y4a5IwWVP_oix1ysDkYNsUtz2skMDbvEa3X6-NXfPBvAbViQE02soX>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id A7473F8009C; Sat,  2 Jan 2027 05:48:43 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AAyBjwVZfGqw
Date: Sat, 02 Jan 2027 11:48:23 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Felix Gu" <ustc.gu@gmail.com>
Cc: "Mark Brown" <broonie@linaro.org>, linux-spi@vger.kernel.org,
 "Mark Brown" <broonie@kernel.org>, "Axel Lin" <axel.lin@ingics.com>
Message-Id: <843dd066-622d-44ec-949d-a87411d591e2@app.fastmail.com>
In-Reply-To: <20270102-sh-sci-v1-1-505b5d5b24ea@gmail.com>
References: <20270102-sh-sci-v1-1-505b5d5b24ea@gmail.com>
Subject: Re: [PATCH] spi: sh-sci: Fix controller leak when platform data is missing
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sat, Jan 2, 2027, at 09:52, Felix Gu wrote:
> If platform data is missing, sh_sci_spi_probe() jumps to err1 before
> sp->bitbang.ctlr has been assigned.
>
> Pass host directly to spi_controller_put() to release the
> controller.
>
> Fixes: ed8eb250d7b0 ("spi: sh-sci: Prevent NULL pointer dereference")
> Signed-off-by: Felix Gu <ustc.gu@gmail.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
