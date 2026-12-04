Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648018;
	b=AO6NXwEPHYk7j2jI/81EsEIpUs0G2fD7RxdlMXS35eYpAOW27iHIqeRYJiPBw6psCgnj
	 4hF5qsvrQv2+5u+14A65+vA8QnG+ElGODAj1A/wU9JMMT/TSDE0V6jdcA55TbyN2ZihwN
	 8mZjDc7i9k7O5ENlYG1X6wL/R/2OawPQwyf+tVzdDo4gqs/okDoRONRBbZSbX1NUVz21h
	 90vHDqlbBTn2Y+Erh1Wlg1DJTaQ+h95TgA9Tdz6++qOcoisxb/YqUu8WOVoqrq5G7wT82
	 Q+Mb5VTDY/S3jtUyGaG96XPU15ZteGY4IamoAUCKjgY2qinA1svEvtTGCkGywOEPmmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648018;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=xB81XYXiuhaT0ajgZ15W7h2GZg1QN5LGmgBIg2YG7p8=;
	b=yIkXRw8gNaJ6GsQ3a/paB/8XMhH1gJzGaaEr6uaF129NwXwUQUhlUjqj2bMqaoMUYUJC
	 LiJFVQosMru8O1Zg5/3L8tFj96VmHukL8v/rOAqRmcaFeXsWQQzGTPq+CngF4trDa/NfC
	 xxwgae3JWNCAKTeGq9aB+zMAaGP1400ju5+7iv2jwtOnbGzQZWQ4w/0dxM3gmgBbC5ZBa
	 LaW4ef5faQaX/XWvmBQnOO+uW4G+1CZsA0c1aL9kH7bjvNqt6AdbkrL+kOMA6QICAhBha
	 jVm6ikcT4S26LL9T39yaZt+6yr3SJ5wGrqBOGNwQ/CkPoanKCn6ng0idnxTopSXIpDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJdLoKKU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7821B606A31D;
	Mon,  7 Dec 2026 12:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJdLoKKU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68C741F00936;
	Mon,  7 Dec 2026 12:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648018;
	bh=xB81XYXiuhaT0ajgZ15W7h2GZg1QN5LGmgBIg2YG7p8=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bJdLoKKUUD7y1s2YwKucmu/xA/ab/Xcsdossvklq2OiwQwzebt/zyBJXDM7SHhGl9
	 JQRlXWS/pMvamVMpTvJJFX3rRv7F39atm7qubJSix7tjj0TrirO3XslceFPhyfiihJ
	 MI7Z2HSK7kUZSw/lVgSlt2nf+kYNPhRF2c4XrsoGdIIZWn5EPqRJVfkisviVA+8MmN
	 QzNgGxq8O0sKzF9X1dho+IfUATzkfnzO/oSyQV+Ok4w8l1fvelSVr27NF0hTgjkeb6
	 CA9gtlYDQnSbA80lCg5sWNsh8zRVKJFlnYyT88IsKQKUZOE4diEJrV+IZb1DD84yJ0
	 Ioed7nUor6yxw==
From: Mark Brown <broonie@kernel.org>
To: =?utf-8?q?Jonathan_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>, 
 openbmc@lists.ozlabs.org, linux-spi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Anton Protopopov <a.s.protopopov@gmail.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>
In-Reply-To: <20261201113408.342584-1-a.s.protopopov@gmail.com>
References: <20261201113408.342584-1-a.s.protopopov@gmail.com>
Subject: Re: [PATCH] spi: wpcm-fiu: Check the error of the SHM syscon
 lookup
Message-Id: <179640835307.164407.17361306395479120284.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:19:13 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1132; i=broonie@kernel.org;
 h=from:subject:message-id; bh=FJnUj6x76UuIsFmJ0Ak/sBHzusFzaNTpJwbvuUquiRY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1vhtqjiVzse7g9f7bN0vq+SNzReelbb9qVj/WjUyY
 TVvzd/pHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZhIdiTDP5vl93sPfHnM9Xb6
 yigZ89VnT0VKbFPy3ff/0fzdG6OsbdgYGY6KG+5rvHzjlG1+4dYH5Rv7xC2Z9ok2Pv/V3786w6e
 6hRMA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 11:34:05 +0000, Anton Protopopov wrote:
> spi: wpcm-fiu: Check the error of the SHM syscon lookup

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/1] spi: wpcm-fiu: Check the error of the SHM syscon lookup
      https://git.kernel.org/broonie/sound/c/91981e43cd70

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

