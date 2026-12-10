Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896076;
	b=olywYBVqLB+owqM13+zBi2vYTkwK9c/wqEklxXs4KmS6GnwA8akocDhTHr+xRW1K7cbf
	 QXB2wssU1lxTkbqicEnXcyCGz0oOlQpDp9JvsVJIJ75NAVdIwyHgonX0ZiH31v8WIfZ3r
	 JLN/Z9V9ThBAkjxByAzrCKWjOMasfPSx8PDHQv2xz9f5neKg1109vg1js7cVWTs8Yrvkr
	 k910WTD/8yFmQ4gVG1nxeILGT1JO2vZMMHAKX/+aScH0jyNo8r0MZqoB2xh/6eHiZrpIr
	 yENByR4gArXGK9UB+j1ZUY2bVgcCZ3N9Typp8bNKBjb1R524Cgn3/h3QJ1r6Zr88GQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896076;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KWXSjp+vNlAHpHbuhksxi2JUMscAZEQMN1BE+14Mv7Q=;
	b=EcPbPGUkW1AdqqijIz6XOLjzzcw4Ls6xa0rTsOJ9GT6SP3e/OY54SnzR9hvZKqhTwIze
	 A3jiV0wyXOdHbQXKjA2EhBWMk8tIvEOXYWQ1A3lki7Jt6bqw2pPFl3vc34r5EizO0dNJO
	 9NdQkX2MTXJ2wv3w8P0/+hQVQrDosKfyyS/jZ27kIq4MdQ6nr43RJN6ZAf2AZSqFoJqQ5
	 D9uOD+TdhO0RxtlrIMbia/KL5Yos+CJi6ffbuSNjOe/CnAyrZtwh6UsDQcBPRrlNwiT3x
	 nuZ2+GG+VZ3PWM+xV+FSy8J3kS/83mmgjVAu15eb08YyjMkC/BdGZSAM5DSQJ63NbPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ko1WEStP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 734C4606A31D;
	Thu, 10 Dec 2026 09:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ko1WEStP
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 6E7FD1F00936;
	Thu, 10 Dec 2026 09:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896076;
	bh=KWXSjp+vNlAHpHbuhksxi2JUMscAZEQMN1BE+14Mv7Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ko1WEStPxbRbi7kbYGqGWaBalAH1Rk9Yhd4377W/RFd5wEYy8d5iHNScqjjwTwNov
	 s9QAJKCGOQ8F+x5rLxur9FF2cL60CzkTBeWN9iDt/7MMxV4MfNYmVlj79ZuB9MkvCf
	 Y1OQ2IEogwbAEvpGUSoY5IRIv6uvWR/RjAi4wtIhqNLqkhNrpLO8obieX4emxbhccV
	 Xt8WX/CTVGMu+f9M+JXDY0W8pPyz45K8DFr8zxXOszo37nP3wUiugEEHiG0NenIYKK
	 uHAihvl9B6PI7HnQUsAcEaS+Ib/sFgNkixd1609C+Kg7CGzCRrYuBxfm+mlYiwqk77
	 XWqjvTzqdsvNA==
Date: Thu, 10 Dec 2026 10:47:52 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Yadu M G <yadu.mg@oss.qualcomm.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Praveen Talari <praveen.talari@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3] spi: dt-bindings: qcom,sa8255p-geni-spi: Add
 compatible for Seca SA8787P
Message-ID: <poenjhlumg6ecq6unywyoqv4yfqgmlqp6vbx3vbnsvu774ndft@bjdvfd5q264l>
References: <496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com>
 <20261210-rich-objective-grasshopper-f0cc9c@quoll>
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210-rich-objective-grasshopper-f0cc9c@quoll>

On Thu, Dec 10, 2026 at 09:27:33AM +0100, Krzysztof Kozlowski wrote:
> On Thu, Dec 10, 2026 at 12:42:48AM +0530, Yadu M G wrote:
> > Document the QUP GENI SPI controller on the Qualcomm Seca SA8787P SoC,
> > where it is managed by firmware over SCMI and is compatible with the
> > SA8255P controller.
> > 
> > Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> > ---
> 
> You should have retract all the v1 patches you sent. You also ignored
> message from Mark :/
>

Yadu: This is now in linux-next as commit bd27156d0b85 ("spi: dt-bindings:
Add compatible for Qualcomm Seca SoC"). Please send a follow-up patch
with Fixes: tag targetting it.

Bart
