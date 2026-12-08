Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816583;
	b=pKu6fK+uaqMfttBb0yPpsGWhLqVhSH1wEMwSy6B4EHhC3qfQatgxJaz/S8aCrcApidfL
	 WbjPzcISNxtKG9liX05s9CgsbwvOl9+2uizsik1yiihH1khJsXQfhcKZG1lPKWZw5dr4y
	 6253SGIJbboH2N2maiOlXh9BvvVFFuoAUMeVCQRhHv+h9r2ZUKplcKhJLeWr+sKJKu85N
	 tb2RIaZDrthKmu2hH2lyvm/KAQXzSTN/QUV+LEbHoZJqfyASUuakkEuJgZWjVI+xaruKn
	 3EYV5FY47DIMmpNTi7Jm8TUz+trZ/fnmCdVtNtVDlFefa7OEUhou5+H+S7jdLxzbLGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816583;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=k9isTXL1gN8Ks7/z9D4iDvaCn9tfkvGJh59eoq6k+gE=;
	b=pdnDJ2v5eqAhh6ffdaI/Pdu118xEE237hw5z4XnLMAfMYsgkot9wv4aVsg1Xvw3eB9vB
	 35/+4tMt+yCciyCAWNIfG4QC1FAEhz5WHdtpnN8Aj94FdizjW6wAiy9CtiFk1l4aB8hQm
	 q9R+gKnOyeALfcr7nhqpI4Sk9HxnLfs/Pwe1MtKIKEJw3rb8Dwg8rqLZND4+2+O/Q3pKt
	 x3OR7NHHxRxI0GmJSascuxegwE8Krg/xmkWTEvFRCliI+J0AdYE7BzxEJ7x0PSXa7wJBm
	 L6Q9/uTg51Gxn49QSjeNz9KjH5UzHJXfIwmXSxVU1Zz2ZXglGfkd6KNUNrzq1ysDRMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="aRJ/0PZK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC5C8606A334;
	Wed,  9 Dec 2026 11:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aRJ/0PZK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEB971F0092B;
	Wed,  9 Dec 2026 11:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816583;
	bh=k9isTXL1gN8Ks7/z9D4iDvaCn9tfkvGJh59eoq6k+gE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=aRJ/0PZKNERh6OFTLOf1GtABpKcC9ZwtXXVxj1SXnbA1Y9nTMxMHMerfLA4vSiIAa
	 cCMnxohjE3xCVJ5vnxA5rtc/SXhBI9uYrxPHlAuylrFevEW9jojYvmf45Bztc5AP1w
	 hrz2fV+yPk7Kd/xZoYvy5osumeYCAEA24OudgPomaK8T2lJjaK0nEPKODA+CgN3hIy
	 NiaVZyvySW50e9pzLsAkA9KKO7AJn+DJmjmVUkJYA7SovpuyiYej1pF9ZbcBc2upUv
	 GQ63tqrgGQc5hxqZ3RQ9afVrNeeigdVg9malsFlWrlaXJ2YZuQwSR69hCGEjswtnm8
	 cABSbsr6fgH7A==
From: Mark Brown <broonie@kernel.org>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org
In-Reply-To: <20261203-spi-qup-hs-rate-v1-1-7beeb89dbcfd@gmail.com>
References: <20261203-spi-qup-hs-rate-v1-1-7beeb89dbcfd@gmail.com>
Subject: Re: [PATCH] spi: qup: Decide HS mode from the rate set
Message-Id: <179674970225.6344.10745883073759767226.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:08:22 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1099; i=broonie@kernel.org;
 h=from:subject:message-id; bh=rxbHCzHIryS5ykPxNzh/fWxXajNBB6V3JnQ2ltM+AEo=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIl7Y7eUqr+u52J0Xr2i94agSTzhnNfPyj6R7i9+ptlc
 kvFpN61o5SFQYyLQVZMkSUui/tlfcnrNXwHF7bBzGFlAhnCwMUpABNp72X473PRjC/bc/m9z/Mr
 M63+htn1um9cv/Gm4b2oiTNL1n7yqmVkeHHGcBnzYo8pUfoFMx+kfwmbrfhnQpHVbYZsPgHJrMp
 8dgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 03 Dec 2026 23:25:59 -0300, Fabricio Akio wrote:
> spi: qup: Decide HS mode from the rate set

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: qup: Decide HS mode from the rate set
      https://git.kernel.org/broonie/spi/c/df70b9fc6000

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

