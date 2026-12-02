Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225769;
	b=XjtQO843L0YbHmN0hZCT7JikhHyjJ3GQPkatGPpCzBTltX0KOpJ7f+iHWPj18Go7cRF9
	 7RamrlnquME8benNnU4ZnH3iZvVxPlCFbOjlQEvqkd82FqweLcGSBB/F6b0Zap90CoJF2
	 C1chPiDbqjk2LuxB856ZlSDGVJr/dzQqLTAGfwUIlC/U0L9IXvCh8N1whuciK7rzvYXzb
	 maBdJTcuPmxXVrP1M5Vr2CQS02+DsjKFq5KGHysI2JObwO+2WEXRJOKRuNiZRoonI1OI4
	 yWeHxaAdiOMOzSePYzEpp0XKfKfDrHOrwNSWrdhp/ReCBJM5g46uta5VzCT2V/lIilw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225769;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=K8KmfNa8Q3gnV2Z2uENKJbPDXfp9ylsKnbPoBzGIrro=;
	b=dJ7RtL+PccGXE77h7qx+xjWboiNejiM/T8bF6b/LTKJod9D/ALZ2XzybY4A26rkc6xWX
	 I2xngIqcYrhkIke/mjXlGnJBBcV1knjBDm8MBo8nIrTVechb+SRkjiqtOhWFxIbA6pbXo
	 M7OSMCl4rTENCRPq1JZ11dry0fNmXJ6LOL29Y8pPKowQT17CZ9jwOhihCkHmu7sk/Zjau
	 zKcuKOgH4OYNgtR5FNL8F89VvNQup8dGl4YIvE/74b9e36PWDsEv3U2AAmZgKAoz8Lwku
	 sa5S85CbNIaQ15XaRSmH1rWGlLA8jwdkRKNLX2HjAyOMJVfKQHZo0QxgnnGFp20tY5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdeiFS0h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 786B3606A31A;
	Wed,  2 Dec 2026 15:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jdeiFS0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D701F00919;
	Wed,  2 Dec 2026 15:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796225769;
	bh=K8KmfNa8Q3gnV2Z2uENKJbPDXfp9ylsKnbPoBzGIrro=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jdeiFS0hL0iuTkWfUsqxP7lUroObQmsOR02vE2YPlTMbAc+A+NBG26RbnG15WttuO
	 rEWdv/uAuP2ytBjDH71fDvzvsvMXywEtOY9SPTpfItq77xei8IR54MsO8kLvJwzfhy
	 xp8BDK9c2jcYkC8Nmz+7sn8bcllgu9k/StdRG+CwiwqGzSvHvIjP7lwgKwB1FWF1g0
	 4raqPLdgRTa5onGBT2p5HvnmdxtEIGPakHEJIrQTCnxQqa2uOt7YGVg8t6U0X3SQM5
	 YPfmjYZRAsKsT1+EwPRW1Us94T/5PtydbzDf84oLrq+C7vOSDhTburNQvnPXu6TmSx
	 aNe5XnkWjAi9g==
From: Mark Brown <broonie@kernel.org>
To: Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-spi@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261201-spi-swnode-name-v1-1-7eafe51b0d0a@gmail.com>
References: <20261201-spi-swnode-name-v1-1-7eafe51b0d0a@gmail.com>
Subject: Re: [PATCH] spi: Only use software node name when explicitly
 provided
Message-Id: <179621711522.5852.12561302910476761614.b4-ty@b4>
Date: Wed, 02 Dec 2026 13:11:55 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1131; i=broonie@kernel.org;
 h=from:subject:message-id; bh=xCT6g1RVVA3Cg5wtSqdNaaFSgnpgkLVdfmYpqrmx4ds=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIFrJ6d66qzmuc057fesj0f9eZEf9GTK11/KUg75B2Xx
 tH2IxtOdpSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAihT6MDE2cfJzcrBqmbVv2
 2u9l2jlXMfG+uhOf6xfP96GHIpcyqDP8lXwfzGnNxfG6+8R09y1vans3VoeGek0SiquMOJ/3efI
 RTgA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 01 Dec 2026 22:07:33 -0800, Dmitry Torokhov wrote:
> spi: Only use software node name when explicitly provided

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: Only use software node name when explicitly provided
      https://git.kernel.org/broonie/spi/c/1ce9be23c0e4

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

