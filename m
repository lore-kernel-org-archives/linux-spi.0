Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126812;
	b=bpjDRRsxWU7mGWPWEHVnTzNg3Abj9O/3oKbSyXj4WKIORXnpdIc4gWZwShtYA5OcQumM
	 q30xpBHQI69HaL5srxjzvnrSIi/aOinc8CwV+5+vc/L7HMy10r1eNR3EP4QKKCM143y3L
	 bhTVd1XfXBY38HBlNJX/AiAcQWQVX3dnIqVJcOL8Bg7gEKDcTxwtEllrbfUw3VZvkV38o
	 jux0OjXexzhtUIfgCh2inXaTiaovWVR2500T5dUHYhPOnOrFEF7LeCqe8Mzkf5asTi4Su
	 mA7PDowKHHIMDo8r4FBCx5oK/JBiCBzPmn57qoFrZWTXxIffTspfoLRn+l0dVEqUIng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126812;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3D/VKUdkCoDm0Emg3ax4FoeeE6wRavmCMabkKR/guu0=;
	b=EJJqJCDLxYcjSMHhxaCzoNRqwfigogAPyVuSxOrJWxyvCIcScbvcDPe4eMrYbrRQkdgF
	 DvufOpVKMamHOsLw/QNoUCd4Hn/OxJXXeuqzfbUf2kPUqMNtgmDw4uOgjWoGGsvD5rXQ3
	 PrnMYHK4yOjXYs2VMxw1tvPTmOV6/Lt8R3oGCo8zR5Y70+Jcto+1z8EwAwcoWtOwDRiBp
	 t2wMR2BpaVMGPbeUi1SKYXTMOoEFEWWeQ+DyeN2nruGRgxEjzdEDLGMYE0yD6bZ10+eOd
	 yHr9ox6OgB7UM9GpnfrMFdkms8RkxQEqhsquA4sZUGWsVbc3fuiDCfHMbugPXwV+8wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBLXE1ec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70A15606A335
	for <linux-spi@vger.kernel.org>; Tue,  1 Dec 2026 12:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBLXE1ec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2B411F00929;
	Tue,  1 Dec 2026 12:06:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126811;
	bh=3D/VKUdkCoDm0Emg3ax4FoeeE6wRavmCMabkKR/guu0=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=FBLXE1ec7/cKzoa3xyO105GPRZzLTSU9nTq5i2EmsgRpwCbaenRSI3E1afeo68Du6
	 GC6ph7ufo0tWsZ8vBSqthPTe5GKr0munLnt5qOj8ujyvHLlcxaT0M7mPknMbDhqvVP
	 9y2OpUnVQ8KA3416W6rXxvNPdGYaZrkVpiRP7hvP6XhIWRBSWPTjVcncgX8sRPYf6w
	 JxzS3Ib+V4FpKoIoITnvb4jzX+aLSK40COPEgf4oZlwuLJF2D9p/FvnbUyZtQiNkq5
	 VCl+2Rtp2cq2YogfrfMMsYDD/C4sL4zO6A13/T4btRUcrsREU9jPhpnuQ4qyDrmQjM
	 4G7dQraDjaozw==
From: Mark Brown <broonie@kernel.org>
To: Liang Yang <liang.yang@amlogic.com>, Feng Chen <feng.chen@amlogic.com>, 
 Xianwei Zhao <xianwei.zhao@amlogic.com>, Gabor Juhos <j4g8y7@gmail.com>
Cc: linux-spi@vger.kernel.org, linux-amlogic@lists.infradead.org
In-Reply-To: <20261130-amlogic-spifc-a4-fix-typo-v1-1-4b869f6e68e0@gmail.com>
References: <20261130-amlogic-spifc-a4-fix-typo-v1-1-4b869f6e68e0@gmail.com>
Subject: Re: [PATCH] spi: amlogic: spifc-a4: fix typo in a constant name
Message-Id: <179606214582.253439.16406287816363617342.b4-ty@b4>
Date: Mon, 30 Nov 2026 18:09:05 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1115; i=broonie@kernel.org;
 h=from:subject:message-id; bh=xkFAK1MoftPmMr0JIRtFI+mvuKuPZ13XEMsGsyKwSRA=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLL5dkQ+SjedXVWyX1DAS8wge6mNrkncab7V8w5N2HMzN
 6XmEot+RykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACaiz8HI8G/qjZNXRdVyA+4p
 Jgbvyb5fwLczoceJiS27R78r6hvnNYZ/2uf/B5wUuur4JnTS78QMlaNbJs39/TT3zH3Hwlvm1l1
 7uAE=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Mon, 30 Nov 2026 18:58:36 +0100, Gabor Juhos wrote:
> spi: amlogic: spifc-a4: fix typo in a constant name

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: amlogic: spifc-a4: fix typo in a constant name
      https://git.kernel.org/broonie/spi/c/4409f6869f11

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

