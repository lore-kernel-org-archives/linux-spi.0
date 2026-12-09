Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849887;
	b=LrnrzD/4JP5cFjN6IeGGbHzAEWuM/7Jdkb3z4H6fFdZmGBuob/3rtMkkL+ni37pHtN/s
	 w0NVSSbhDnHDur6lABWQ6xUlynKMbQ03eF216AREzIVzCZTCqvw0wVP64JzQYY4sIxzIT
	 3DON3igpBX3nLdv0+vk0CRElgZ2bcfB09lWBZczraVJ3M2Ai+UatmLM3AS0VTLxbHU/bK
	 QApVPOmVB9NokTkeRzmIeuOn5l7nDnYZEXCO3pzGfmCAPqKHdwtqsRJ5Lx+OgMvWnWvCc
	 nKrbjs169Vz+WTQU6Sgs935AQPk1tMLYou//vTHImF2sjLqEjYn/sGnadcVn9HTsu2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849887;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ea5hH8eIe+tS0f9A8PuF9SyFNjkn/ptsue3QwAESiDs=;
	b=4CzTTYLvBA4ti2f3a7JwOMuxfgM2s27968CTP02qQrm5JaIHxNewyOy+yx+uASGSuPVa
	 wOYj7c8DPKZi6s/qGVBd7TC86RdbPqJPSYy+LIPMvG2OGprtBuI/71UX/AcYmSW1AOhvW
	 KFzknxOFkLPZT9ptBnSH7OFUKzZwKNRX2ePiEwP7ufNcCjZ3z6Y/NoIsBYJPH1P05OQlL
	 UV+Ick5wVyIj+tTnSKCgE/7574+3Of+Mn75PD6VQ4yvLj64lJ/ugobWPgOHTQ+HaM8EVJ
	 v0ziEeK9Eg0PF66cm2C2/UMIQJi6DVcG9TQIMc2+MBcmIwaXSH16MrbTBoem//CKiUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLGxO+Cn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FC6606A31A
	for <linux-spi@vger.kernel.org>; Wed,  9 Dec 2026 20:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KLGxO+Cn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FAC01F0092B;
	Wed,  9 Dec 2026 20:58:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796849887;
	bh=ea5hH8eIe+tS0f9A8PuF9SyFNjkn/ptsue3QwAESiDs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=KLGxO+Cnu/yKXDSesc5DaJTw7ENjE725Ku/22qN0wQXpuzHDjfWIBqBu7ux2dp/sA
	 EqKWlQsvahIp2JVv/4bq7Y3x9fIX9Hw7nkpCTzPH51DqVG7vxNAG08fW0C2vLF7JBB
	 aeKjLiEJ+VT5C5jMBU83IcRf2MM+5eMBUBV1FHz6Yr8V/7IcEnE6kRZCPmg8a33FDO
	 zKTlSz8tEW0Vzda06YM85KynnBMocS2RunxciA2LXH15RrR3Am7pm8rrilNoKvIi8j
	 aukb58MlxGP6OJC6SUf9zD+GNhl0aFtvBpK5rYmtr6FqMX7JgopU1fqQ1dTmeVMUZG
	 d0bEFX+CeCfrg==
From: Mark Brown <broonie@kernel.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>, Ray Liu <ray.liu@airoha.com>, 
 John Crispin <john@phrozen.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>, lei.dong@airoha.com, 
 Linqi.zhang@airoha.com, linux-arm-kernel@lists.infradead.org, 
 linux-spi@vger.kernel.org, Rajeev.kumar@airoha.com, upstream@airoha.com, 
 Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
In-Reply-To: <20261208172315.714522-1-john@phrozen.org>
References: <20261208172315.714522-1-john@phrozen.org>
Subject: Re: [PATCH] spi: airoha: rename the upper DMA address register
Message-Id: <179683804985.65207.10356460134504876490.b4-ty@b4>
Date: Wed, 09 Dec 2026 17:40:49 +0000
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
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1114; i=broonie@kernel.org;
 h=from:subject:message-id; bh=Jgg4V/8iza3PkoK2N2qvc3+fkT4r3uTyfHt2mxv88is=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlD9xWX6oboueq/qzXUWLZrb6HLy8mHQr/3W0x43TrP
 4kplpdXd5SyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAiOjUMf0W6/S7Me3N5Li/X
 l5LfyuU7DwkuqJCxYEwWecD8L+Wrbh7DH07Wt6tcbexz5avaFI/3ro5U3/XjQ3SrH9ulTuOwpMm
 VLAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 08 Dec 2026 18:23:15 +0100, John Crispin wrote:
> spi: airoha: rename the upper DMA address register

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: airoha: rename the upper DMA address register
      https://git.kernel.org/broonie/spi/c/39b00ea6408b

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

