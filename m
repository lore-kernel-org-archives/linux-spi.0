Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118904;
	b=ec2uxCAM04+NnKk0djJpIsiPAXMO0GvaUZ/7TMg8o+SKeUXUuAaDNq8FAKdMSSNw8q1l
	 +w3S/uEWUiERcMnt8afEnNg0B6Lyi7v3oCuLsPRRrpHQ0//AbSq2UnQqcWb+tfT7xl8nS
	 o9TL2sC2IkCSPWF4KdhNL6XR7UoQlk54U5G1l5f7dH5+kdNXBsoqL5lTtWhiWPXcKs4rk
	 zLtl70VsBobx1RkJWmWK6TfL0YBtNVi6EUMu2EFVA8qh09A10f2s5W/Lbi7U3OzkZDRad
	 fklyDCVyQ7zvcdUQNHefaloUIcuMY1TykQo6K8CYCheX4bmLTItBJbItKKtfAZMBI0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118904;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=s9+AvOrWs6wfykf9mcZbcfpr2QBV9Zg0NZuF63V0iwg=;
	b=Q+f5IlfqVAkIKOyOaHfIsllZlScsk84CFeZQDtCMcuij3Acp9VSabtuMgdkeRADh3jJ5
	 WXIj9kTrCvPdTD2alHYS7opwfPTdFxOK5ZfjxATj5u+KvNAhjH3cyLOOtUuXISwJk4MPp
	 LbOvBMsxJTg5DeMpFiExlBZcnpvvE6nYDMV8957lhMwuvbf9wqkDBg87wCLVlzTnjaDty
	 qIp8ZrokxrVF+Gv+IMxMYIT22yo8z1ZTPrxRbedEvh8RhSQoheujt4yqmFtVGiF7AGhpd
	 M5aQfKK4nwLa5iN1vojmu/MBItJyx6llqi8OlIVwLuPAwNMSZV5QE3D73gHvFxdgxfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DntherFy;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7CB606A320;
	Tue,  1 Dec 2026 09:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7CB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DntherFy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796118895;
	bh=qa77p/ZsLFKnxVYNgGVFipP3cMmdYcwG8aGbSgMQPNw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=DntherFyokCfreuNybyuJ29wiB19kxCmNMJx/Stc9pTFFj2yFajdfbokejtqLONvZ
	 7F+wAyYBsxs77woxftWdQmtkS9ICiZfu8nnT5tE3mxQiHa0QG85gjQskDj0ridRnca
	 0PtcRhNo5//JXEnai35EUG7H5E7X4PaFb1zG9sTNT1YKa6kv+wtjwZTTydorFHasKd
	 VnBKiv+HWzgBca+xhC7WaRi5+pqYrWLAYy38LhtiMvymvQWKM2atqUTeSuUWKEv2QI
	 xxQuIumh/pYwe6W9e0pTSAb/iJKWqme2jTgPjZjNuFBrttXySEdrchkJo+L1pbPu2L
	 k5yqsQfkQO3JA==
Received: from [100.64.1.21] (unknown [100.64.1.21])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: kholk11)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 5FB1117E03C7;
	Tue, 01 Dec 2026 10:54:54 +0100 (CET)
Message-ID: <06979e95-93a6-41a9-b1e7-019fdb01d721@collabora.com>
Date: Tue, 1 Dec 2026 10:54:53 +0100
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] spi: dt-bindings: mediatek,spi-mt65xx: Add compatible
 for MT6789
To: iasnezhkov@gmail.com, broonie@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org
Cc: matthias.bgg@gmail.com, leilk.liu@mediatek.com, me@adomerle.pw,
 Roman Vivchar <rva333@protonmail.com>, devicetree@vger.kernel.org,
 linux-spi@vger.kernel.org, linux-mediatek@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261127030542.11696-1-iasnezhkov@gmail.com>
From: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Content-Language: en-US
In-Reply-To: <20261127030542.11696-1-iasnezhkov@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/27/26 04:05, Ilia Snezhkov via B4 Relay wrote:
> From: Arseniy Velikanov <me@adomerle.pw>
> 
> Add the SPI controller compatible for the MediaTek MT6789 SoC using
> mediatek,mt6893-spi as its fallback compatible, as MT6789 SPI is
> programming-model compatible with MT6893 and needs no driver change.
> 
> Signed-off-by: Arseniy Velikanov <me@adomerle.pw>
> Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>

Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>


