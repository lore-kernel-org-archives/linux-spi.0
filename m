Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305063;
	b=mfQeF2x2Ncnlo3Jxab2hFYVbJuWPxfFbskYtJO1pjxOR2SLXuHgwjoWAosUFaXR6ytHN
	 4zw9ge08K1ZXwLYxEZ0k62AAUs+N7RjTxKVisuWg01wIjQ+bkHIRTCox2YHdFfR6zcV/P
	 8bdRf7YytVhDHw7dPpu98yH3Vo/J3KOH29yhRzrRzE8wumnn+6GP+Wldnf9OehBhUSxfB
	 X3zmLtZuASFzMbCnonhqloaqsbmTPiGYvSFhwYgGrloH3eVTT4LWu/VuPOOT0bFPDb3cA
	 wmttqzr84rkIXViiAZXwvqdDO417zIljEd17fO3RtSNkIxME4J1zBKTTV2k1BxhSQUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305063;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=MQujFapfrrCNHvpMbL5vlD+SWm3Ww5QpUgLEyA66G1c=;
	b=0SWHssSzgEdNHzPcPXpZW/Le1P0pGX5arTwQQV1FXLOyivwT0W2s/9irqbBml2uQ0IZ9
	 2lPvKEo8smnLnhOfL27oPBcCp79HMPEhDP3P2nP/F5W/JHl+3kA4bBPtsGsT1d8DXuigb
	 l4d2WpTw9aLlso/a65AGhevMHep0REAshWbMTxBW7i7ZAFsuXJffRpR843R0Vp0Tmt41I
	 16q+ycTcQJifmCQxFWbmnvGYCBEndGLGI5jzemxxBJ/SURWtCzubCdkA2gZb1pRXykxFL
	 NS80ygh3dSrTocuz6gyNJJ4KNUgWLRX0fUbec1U9ZOUB+BFfcPX0K8nAt91UOfxyWqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cd+BaNjG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4996606A33C;
	Thu,  3 Dec 2026 13:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cd+BaNjG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACF121F00898;
	Thu,  3 Dec 2026 13:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305062;
	bh=MQujFapfrrCNHvpMbL5vlD+SWm3Ww5QpUgLEyA66G1c=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Cd+BaNjGCHoCC2GQ4D+9/76C8IK1aLju9IO14ztwsY8r4PWsvgCiOl3yzWp57I0AW
	 7r9zvW+enMNs6J1eiDIrHYk12zWdgqLUGoc338zqVyQ52BIwiNrhXMupJ3NXsMxsEf
	 03l4Sin6iSxOlI0Kb6XPbZpJmFck8Y9/seQ/iAWqEks6kR/6fEdzNktYPQPGAlYwx/
	 U1ftdv6FpJLK/eB/OtPtygltI2MuCHspnaD7OmL8fcNIWGf0pY+keqpRVA5O5yj264
	 9BSpATQAb4gj4GAXbIe1b6UJnj6mDnE8hjmN3nKpj39Po/l7pttCbwu5VXP3v+6B6I
	 plSiUbwluaEgw==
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
Subject: Re: [PATCH v2] spi: dt-bindings: qcom,sa8255p-geni-spi: Add
 compatible for Seca
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Praveen Talari <praveen.talari@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org, 
 devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <6cb645210eab77f0e8e3a0132088d154f3f63e01.1796217152.git.yadu.mg@oss.qualcomm.com>
References: <6cb645210eab77f0e8e3a0132088d154f3f63e01.1796217152.git.yadu.mg@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:37:38 +0100
Message-Id: <179630505887.127483.1225454092414687544.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 18:42 +0530, Yadu M G wrote:
> Document QUP GENI SPI controller on Qualcomm Seca SoC which is
> compatible with the SA8255P controller.
> 
> On the Seca automotive (SecaAU) variant this controller is managed by
> firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
> by Linux on Seca use the qcom,seca- prefix.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---
> Seca is a Qualcomm automotive SoC.
> 
> The Seca SoC device tree using this compatible will be posted
> separately, once the bindings are in place.

Same question, why?

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
