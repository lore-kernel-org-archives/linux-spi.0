Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117887;
	b=wRvji83Bldl6hvn4Ql4SfZ2Kgk8GuLTKoimB6AK03A18jLgf5cgqo31QbWPYBhDCJhXr
	 wqDbB7Ueu92ri4wLciLNuIebD3hWoYP+L30sCnjI0eh32Q2F0E9Q/JxY80YxPgY2kF47B
	 wNXMSWd8/VoaYyhwZx6gQMd06OrFTZ2dv9N2WIJCjWlhZlhVkHXA/IgWlh0iCP4lA6W+5
	 IQPOwb2MRyz7k6yDitW4ncmNT+shcqBJGd6tZGQkCUfZ/Wv+9eEBUxS8WsK7uKDnGmH36
	 3Rg84FJlt/y5nVKwriMcB/2usrufguJx7aapMQi4S3w+VWbJqsdMQxYZM05WWmf4bTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117887;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=900GxOUaDLoY98Fa+rPHpl818x/uJYi1wzXxoPZxH9g=;
	b=piNbgjjVgZDVRa7+6LkrRzqYKIUqS1NWdcXzF2pXY+rj2OAsydHFZN9fSAtQAYuAs9tR
	 Hvh6ikV98wi6jckjGahZyg5t+AZm6ArVpitfFHIp6iayQfZRrEIKvHnYNfl0S+hiy2dK5
	 KMqz+ek2sd7aRZZizriiF5gXhCfCK0HsSE42JPlAi3RFdqZ11xXEPkK3DJEQZpZZIxVSX
	 HGrl5WtGGIgmD32l4vIhnIa8aulTymPi8c1GXkVWPyCB4mf3JyUSS45YIYjnw857+2uTc
	 CvLKtsy+4qEOzOToO9mS0cAa5Fb31Cldg6elH+VkT74cZtnDUEwShNCBZ0xWq0/wSgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiMvhBDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90540606A31D;
	Sat, 12 Dec 2026 23:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OiMvhBDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A6241F01562;
	Sat, 12 Dec 2026 23:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797117887;
	bh=900GxOUaDLoY98Fa+rPHpl818x/uJYi1wzXxoPZxH9g=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OiMvhBDbNMrPUbD1kEasV6argp7Cm86W0xHHCzIIUQXciJPMCZGGOoVSfwLKAdVlS
	 LhSCPzNTzsm/7zSFvSi9tO+wWK2ZmxTOiEhuCzGgfbB2022DVXHZNQIhRj9laYzZjq
	 ePj7u4g+1i6CdfadNTZOMeAsEARz9DEEnI/RaNCyalARV6NGC2fuaIDTIrfxceORwJ
	 vZdvC9ZSC1vp0x4VdU5BkTgqh5o8DsYflwqbhYnNG5nxKYhE8ACuHBZ4LnRlyCvXIQ
	 ZQ5cSN8t8JvA5uKI5esq4yGpo5LY7yc66jBQeU9Mdb1Cag82Cbn7nyfU/pNHSTtMjr
	 NJ0/9G27VXrcQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id 2949537CB403;
	Sat, 12 Dec 2026 23:24:45 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: linux-spi@vger.kernel.org, Kamal Dasu <kamal.dasu@broadcom.com>, 
 Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: bcm-kernel-feedback-list@broadcom.com, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261211091746.554464-1-yuanfuxie@stu.pku.edu.cn>
References: <20261211091746.554464-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] spi: bcm-qspi: initialize completions and dev_ids
 before requesting IRQs
Message-Id: <179701094587.1909172.6760073581343647419.b4-ty@b4>
Date: Fri, 11 Dec 2026 17:42:25 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1156; i=broonie@kernel.org;
 h=from:subject:message-id; bh=C0jB52WTaygI8G3HkVkbicY7N0K3JcvQsRMC+Bf3bdY=;
 b=kA0DAAoWL+9zsLPQOIkByyZiAGsd173IqizPgT1PkyhVQ1IYX77i2uooSJvkaJkxbInli52TQ
 Ih1BAAWCgAdFiEEXmoL6X9066wOwaGGL+9zsLPQOIkFAmsd170ACgkQL+9zsLPQOIliBAD+IBDR
 zH6TTryXXbWhvYvktrsOcDRKaPKHHlg7i2JKaAkBAMddQCH8kENP2Iw7a0wgP/umnWelcAPB1wQ
 I6uVCAsMB
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 11 Dec 2026 17:17:45 +0800, Yuanfu Xie wrote:
> spi: bcm-qspi: initialize completions and dev_ids before requesting IRQs

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: bcm-qspi: initialize completions and dev_ids before requesting IRQs
      https://git.kernel.org/broonie/spi/c/3f3df7f4d96b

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

