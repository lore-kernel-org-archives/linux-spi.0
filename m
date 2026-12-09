Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843616;
	b=GY2uLmGb6Hs8TNS2tQ2J+Lru/RgeGa9GeQTDJVPqpNm6nFw+Bv2cL+8iyC9bzfDN1Cv6
	 1wPm7vZBGEehYrhRaZD07o68pIyrqK7fsBankn1ufKrCpcEy/sOwsTAXPCxyJvgfOiSOM
	 sdqM7GdktuDvHUmxlyOSWE/zUE3m2vjNyzLo+1aLjafh+94zYN6VJ4sEp1v4I2UJIOsqR
	 zVuKjwXKQDvF8DL5RlcVh6DYwvu8yXM2bTQ7xBv6MtJI70P1cBRl4r4pMjBAN+WsNjB2N
	 300VQ3Qgdg0VKbEBPoi4zgPnINNghoo0oexyik90a6ObpO9j+Se4XBaFVOWFWPyLmRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/GARz+kHbmkjE6oGwYqw4Ea1hNBPvhPiGSJmsd39w4s=;
	b=gh4zocC/WWsnYdUq4f1gQz/MeqLYWHuIG3g0ZhZlEp4fgqifztk4jut4ZDqaH+AG7JaM
	 lzwbwRVIEQUdWrHps7KQP7k4QS1qcWhEuTaHV/fc9iGYSdFqWNN6+mXEN81Ap4Cez56Os
	 exDp87vS2NzvBvTJJeuGIBGDSuVa9TO8r3pyxKFm4Rm1i1QJWJm1ojf0GVH+X6qIoRx6e
	 R40arK3lGg3D7Ki6cDRv98iKbNdUfrP30C/C6B/077Ex1KzeHppRHekkM/f3f7vH17eWM
	 iVLD4WMz7IjXhuYWUGVAzYSIp5rfHULDkseM5n7/wb1MU3PM3t3d43WdIq6lFiv75dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQAEn00m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00304606A329;
	Wed,  9 Dec 2026 19:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQAEn00m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BACC1F00A14;
	Wed,  9 Dec 2026 19:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843615;
	bh=/GARz+kHbmkjE6oGwYqw4Ea1hNBPvhPiGSJmsd39w4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZQAEn00mcI7nB0j5bw8d+KYiW+oCGKxefidpfjZg0/CB9n9bL7Q8XokuGMSiEhpGP
	 pzPYeWVBvcm94Sl1/X4PwwGk734LR95jFtfJ6S7YsoQhzg/WiPBAY95TuKaAoDqZEi
	 9x3o0FOe/NB9SBqFP8rRz3Dzb3ohebw+Ks3YsAytW+/ZM1uP5HjzSLGYi6rveWVoLS
	 HU9HGAxI+mQ0CIOT/I/5iA2u2seEX8bVIcNmcDn+7xLU3RVt+BjC2ItZypC8Ft/Ca3
	 81zoDk2JTjh0WlY3FAEOvD8Y4pOVcqAeNDOmMXfXA6tEwi0ilk30w5w0TyUHccpAl2
	 7zDIZF6FQ/p6g==
From: Bjorn Andersson <andersson@kernel.org>
To: Mark Brown <broonie@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Cc: mukesh.savaliya@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-spi@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: (subset) [PATCH v2 0/2] qcom: Silence expected GENI firmware load messages
Date: Wed,  9 Dec 2026 13:13:21 -0600
Message-ID: <179684360143.665079.2482054770010486196.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
References: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit


On Wed, 09 Dec 2026 16:01:10 +0530, Viken Dadhaniya wrote:
> GENI firmware loading is shared by I2C, SPI, and UART drivers. I2C and
> SPI request firmware during probe, while UART can request it during port
> startup.
> 
> Use dev_err_probe() in the SPI probe path to retain a deferred-probe
> reason without repeated normal-level messages. Then use
> firmware_request_nowarn() in the shared helper and return -EPROBE_DEFER
> directly for absent firmware. This avoids deferred-probe bookkeeping from
> the UART startup path, where it is not a real probe.
> 
> [...]

Applied, thanks!

[2/2] soc: qcom: geni-se: Silence firmware load warnings during probe
      commit: d9e7e79f8cc9ad67380f7ff89f2f17472495d6e8

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
