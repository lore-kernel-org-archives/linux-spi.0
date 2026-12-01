Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115314;
	b=Ip4fqI73wvkRC0ANuV6kGlMj0MIvZM4eqExU0j3E+nbWDSgnODBCNVSyi57qozrmKljR
	 kL5C2eyO2Eh1c7TyzNrz72Rp7jCaUaKe92/YS5PeoJlCgTrPR5fAfoFtrPO0yvulRCiSM
	 GDgTLDaWLpzxbswHIsGjSGjslJSoJnvFd7/1h1OUkMfmLZlnLqB9x1J/xK/j2aWda1GUq
	 iEJAfE/oS6+Bp97a1q20OJDIGiIxip2sJVWZTcUHCFM00FG0q54T9ji87HqXdahryiePU
	 Jta8SSd5uAUOKf2JgEX8af881jZfqf8ncqWXBNZSswW6E1h8fzu3fyjjU8r+PgAjDkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115314;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=SZuNP7o3L1ix7ZZ9oGCkhcuuZ2lp1ZlBJ+RZOLE0hiw=;
	b=oVil19FnZ7Kw1r+/qL6mqLWpVGnKii+ySbUcCClFhNonW5Zo7oEXSC97AtwwJP25qG7w
	 xMWywrAIXkq/Lk8qQIIr3Z2TMzZgymRM5+S4/ObAdSurftAtvnN8o7+bnZpmc1BrDFS6W
	 g6b7WP99HduBT2GJEPqT1Jte8+rRg/cWgRVgKHGXVKA+nE8HWe/5YdoTr9E9USxmHvbhM
	 6PcF+a7dglcyTFBAIqW9jLxtl4nJbb8f+uQjm5rPAdwmzhfCpxp3x46ydpPrQYRIDggzT
	 r4ub8T6MjRjyX3MVLyw7tZC5OPa/QY0xaz+9iLnf33hB4h6HnFEIKqJHFJNHp9mGLrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=fqTamfbN;
	arc=none smtp.remote-ip=109.224.244.116
Received: from mail-244116.protonmail.ch (mail-244116.protonmail.ch [109.224.244.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A98606A31A;
	Tue,  1 Dec 2026 08:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70A98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=fqTamfbN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1796115311; x=1796374511;
	bh=SZuNP7o3L1ix7ZZ9oGCkhcuuZ2lp1ZlBJ+RZOLE0hiw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=fqTamfbNrrcPxauXfoJMgHzo/4fn1iJqMMG3vB6/lC2umQMCFW8vgT6Et8OoksBKY
	 fQ2OSCltp+a+wZaGeEaMhyvujYU2JSQxzngt23GNtl6NgGSrKWgqpoEr5ZxTm30taB
	 YLaJXFzXYwTgiiz9S3+hgLcfyk8ZA2vzsa7TeECIGT01MxPRcG15W8YsHNbb4im0Bq
	 kJ8C4VAkasmT8yFA0v3D7l+N1y+IO0srdo+hj7xxlIEP/oA6XRogrXs72Z4ARxIuJH
	 BUZ853yswqkU/JFirwB1OpTRoe+yzxSP2u/Scu1kTX7Q2QQREuR8lDPIk7aMVkuzAp
	 FIJjojZdCo0Sg==
Date: Tue, 01 Dec 2026 08:55:04 +0000
To: iasnezhkov@gmail.com
From: Roman Vivchar <rva333@protonmail.com>
Cc: broonie@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, leilk.liu@mediatek.com, me@adomerle.pw, devicetree@vger.kernel.org, linux-spi@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible for MT6789
Message-ID: <7OBf8-EX63pSAPtqHY5XnBUbcG6tlajPzw45yI-jcCFLyElAXEW_Q_htwmvm3IEcsqPdThsKP3EabLGgsLIO88SSCwdDVxzrNPLLgB3F-Cc=@protonmail.com>
In-Reply-To: <20261127030542.11696-1-iasnezhkov@gmail.com>
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: a5123a458b613cb7fa0b570eb948c1842b30529b
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On Friday, November 27th, 2026 at 5:05 AM, Ilia Snezhkov via B4 Relay <devn=
ull+iasnezhkov.gmail.com@kernel.org> wrote:

> From: Arseniy Velikanov <me@adomerle.pw>
>=20
> Add the SPI controller compatible for the MediaTek MT6789 SoC using
> mediatek,mt6893-spi as its fallback compatible, as MT6789 SPI is
> programming-model compatible with MT6893 and needs no driver change.
>=20
> Signed-off-by: Arseniy Velikanov <me@adomerle.pw>
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
> ---

Reviewed-by: Roman Vivchar <rva333@protonmail.com>

Best regards,
Roman
