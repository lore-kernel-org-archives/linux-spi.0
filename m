Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417323;
	b=TZrBjQLsw46v0bjNZLma1/TyppL4NdN+V+q9R4IHpVStOLBj7xGMaBT81HAc8upGTlop
	 MefYe3yZQQE5NUd2MZRTectq/6LttMBHCu23n4CXKdDxdeUAGE4ITJrpyWvex0Dw0ysK+
	 rgS2ZfNETxN9dpReW7KiwOnZzKEBkmpCzQzlPK/Rw+DXcTjyWrV9Eb3VgC+nC2NGya+3i
	 G/ocf6TxyaD/ZmiaDIVUz/NUBEuIjCRmta5hPXd2JBeDV+fpNt3H/iWsl4OlJTsC0q3av
	 SfuECjC5w6Ni+TdbWsSaXxcV0IuqnhKQoNLIXtn/VrsHUorxOK9T+0A6TDh074D3YxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417323;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MvW3BxAV9kiwHGbOZoBlmleAbqZBs/d2AbO4VNVyO9w=;
	b=CwedjGi2JwOVsIkAHDUKz82uauBqBQy1a33oEYRFIzfKePch36b+QSYK8TxfLpPtTEuE
	 bc9q79cztpbQ4Kwehg9t5P8tPTCbMDFoMm63xTa78yTQnvOSnrgYpDM/EEpaX5isxihta
	 kd8aVf23GKglkpJfYY9ax2TWvL9hwp7KUesDzml1RJ9Ohuv0YU9NO8WSqaEuOfKLVNt1d
	 /dRWd4TDl/VaQ62sK7i8deEOtWbLjcefsnDPkyq3jRUyN1wYbRvU7M0nhUWLP3DlSppfW
	 /dhgc+CXfKJGHYW18LYE/BoyGIpDsF4/S6fkn6vbVJIltBGXN9tNzsnlCNEgvN2FKMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obPHcASH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DBB606A339;
	Wed, 16 Dec 2026 10:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obPHcASH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 404191F01566;
	Wed, 16 Dec 2026 10:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417322;
	bh=MvW3BxAV9kiwHGbOZoBlmleAbqZBs/d2AbO4VNVyO9w=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=obPHcASHRFI7u1nIbFlsdxt5ittc8WC1KKIKBYK2myUy4vxWEvVpEDoKiNb1wnARq
	 SqiQJQWw7TcuEEy9Wn5DeZZChwyZQanTOUk6YUESfp7zEAfUG0yY2+jZ+9/WTo3xQJ
	 Xh7vQLvSrBmTdNRL+VScAYvIk4lv2KL0hswV6KVPWGtSIRtjwFJVx8A0N3Tmt1a15+
	 bpwxwbvHLCzB+bs2NkuYKjnKIQNMXSWbEgScSlkS+yk32nKyUvDnEJNxO0N6wrr+nM
	 hyWnfs7V8+6+Nv8cSdTwg5Q+r52O4K9GAcdoVRdunryTpwAU1l5Q/UA2S2OcbIxGGB
	 nr0Y9dbq57WLQ==
From: Mark Brown <broonie@kernel.org>
To: Karp Arabachyan <karpacho8@gmail.com>
Cc: linux-spi@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261215-spi-gpio-sck-idle-v1-1-6183fda950ef@gmail.com>
References: <20261215-spi-gpio-sck-idle-v1-1-6183fda950ef@gmail.com>
Subject: Re: [PATCH] spi: gpio: Move SCK to its idle level before chip
 select
Message-Id: <179735440927.5619.8179846974146580982.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:06:49 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1129; i=broonie@kernel.org;
 h=from:subject:message-id; bh=GAqvCzyr5ZLpEkEjt1nQiCiRfXUm596Zl9v+pK7LW1w=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVMjO2p/Jw8rRMnSbj+uSkwr7vewt3TG1WC5hzc8sql
 kbTSb9WdZSyMIhxMciKKbLEZXG/rC95vYbv4MI2mDmsTCBDGLg4BWAixVYM/xRPv7IQrUvV+Nqz
 KGryppldGst+LTGYy2XoEvz07T+V2X8YGVZr3DXYfOHsX7P1jKa6s1ona/z4svR1hf/Srzwvg44
 G7WYDAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Tue, 15 Dec 2026 02:15:01 +0300, Karp Arabachyan wrote:
> spi: gpio: Move SCK to its idle level before chip select

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: gpio: Move SCK to its idle level before chip select
      https://git.kernel.org/broonie/spi/c/3abac122d4a1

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

