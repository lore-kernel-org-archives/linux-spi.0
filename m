Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796290297;
	b=jOPZqrKF15q/oBO242gO++mvP7G3JTOxDGdact3OfYq3JtSZVwlno9hhNM5KU8u1fQlL
	 k8wZX7w/S2EXpu6gD9CE424Rj25WRfUGaabErbNJ+yDGqVZDlSh0ey8iqM059i3uSn0ia
	 4CJSflloCf2eYK6Y0R0vQXEmmZxOjwZmEAs3P518bQpewuQi4SYG4s+vzvUGng0jtBhKV
	 LZshYFXG9i1tRVIF0ZswjAs0IpFz7grhKBZNRVU/pkPmEcxMzuON1N5f7KSjP2puvgxz3
	 WCIGUJghc8bbyTsq6kdM37lYBHPwXSpgJBu3BSrzC8SahDDuf/AothnD3ptMfymt+iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796290297;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=QvNjxNSGJW86t12B1vBF2kfzVwruLnbkO6fgYNIDWjE=;
	b=4fyyJg+yRfI0jS30ydfFa3auFb2jDd0tchIk7WeDIigaN+FjN7P2ISmIyao2KbYcNItW
	 q+vvj5uobOx4WhdwaJHokampV4uLynUoyS9+rdOLh1iUlcAC7QjeQhXaKxK/9nYLJssBr
	 x+VxOxn/e65fSYxtJ2q2j3UGtZUb6drv29kQ0untsuCoKnOj5MaqDBaahGGbOAJG/FnJo
	 zCoMF53vsVW5Nua1fOKvPHVvdGPsTwj6dH0m3KuQvy8stOSsswgJhXtiT7fppsdtBNPMM
	 5r4H/oh2J1BkkzMRYYuW2OIjuON2KS/Z0vQ7e49cGMwduLbNPtqKuhmv9TloaP+hlxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXv6tNmG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1325606A332;
	Thu,  3 Dec 2026 09:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXv6tNmG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DF511F00893;
	Thu,  3 Dec 2026 09:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796290297;
	bh=QvNjxNSGJW86t12B1vBF2kfzVwruLnbkO6fgYNIDWjE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=EXv6tNmGTMvz0oDP5BCCpukKIoYy6V7JtJdih0+7tk2S3oF+7m1EqeYQfkM78Ayin
	 djg7xK5OR0JhX/T/cIX9D+ZG0XbTNWYHNXLwJB+SeMKDyHtrw4bS8taqcP037u0mx4
	 ewm3S2pxOp9NexNmoEsdY24Eq0mfd+Amh9Vm29ZIosEiNt75ebWF9l7ynH2Xlm/2vo
	 NY2qNeq7KYVn2ptORkiqgC2o5qG8qhTf8mjWfP9OGTcQKxPFrJORtS0ulO2rHBtb2A
	 VTmqLc3iOSxoxWqCa1caZTE4lCqpPZRHdErJH3TqAttwusCO9qoPD34Y0ZTcT0w/dZ
	 L5dGh9cxLwfvA==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id A5BC235707F3;
	Thu, 03 Dec 2026 09:31:34 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Li-hao Kuo <lhjeff911@gmail.com>, Felix Gu <ustc.gu@gmail.com>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261115-sunplus-sp7021-v1-1-43d06657fc90@gmail.com>
References: <20261115-sunplus-sp7021-v1-1-43d06657fc90@gmail.com>
Subject: Re: [PATCH] spi: sunplus-sp7021: Fix target transfer completion
Message-Id: <179476784157.140154.3571111832866971139.b4-ty@b4>
Date: Sun, 15 Nov 2026 18:37:21 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1112; i=broonie@kernel.org;
 h=from:subject:message-id; bh=o8Q5Yrjf7Yrygj0AFAn/fTHkbE0StqONipoD969oEcU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFzb7JBwc7M98KecWZHXKZPT2bV2qjRsaxx6w16+WOu
 2nFdgp1lLIwiHExyIopssRlcb+sL3m9hu/gwjaYOaxMIEMYuDgFYCJbpjP8z+7nWT0v9m9X0+NZ
 Nmb3mDJyff585r82vVDylefHN1PZ7Bj+6cRaFJ60M1LconC+e1KA/0Olj1zaX5l9lps3exadKLj
 BDgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Sun, 15 Nov 2026 01:11:19 +0800, Felix Gu wrote:
> spi: sunplus-sp7021: Fix target transfer completion

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: sunplus-sp7021: Fix target transfer completion
      https://git.kernel.org/broonie/spi/c/650fa66466aa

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

