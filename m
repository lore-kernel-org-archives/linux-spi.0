Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117888;
	b=ecjLatJFLWbzb1JS0wNj3422nZKR1meXRBSa2Emywk//S15sojz+XtBiueyFG8tUtx3r
	 DbQr0+GmoWfQPOzcfR1wlPk/dUg9m4S+3u5nPplyF0C5iq0cMi9wEqgsOFLWLdc00+oDa
	 IBAX3IaQLQkZ7DfX5pRUe4CmfsrZ6h3vjNWOyLiVWNZnjjHZ0R631oTOlyrMdG3UNUEIC
	 ZUCm3lcqmdvMgd96XJFPs4xY3Kq6zUYv8znVg5f30S17Bs05O29rFlV21qU0CAH0mfga/
	 86a4yCBISm5NIccqefxurg3ebKsdlZ1lscG4FeqVEiN00pp94F/pfHdIJkkOwJSXE1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117888;
	h=Received:DKIM-Signature:Received:From:To:Cc:In-Reply-To:References:
	 Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=eF4l28P20jnbWN27Wg4Yejs+F4m9wQJLBi3GSeli55M=;
	b=JrhbpZwqTyh5YeX/0E0xW4+zw4mcmESX2pIe8Tp1hR6i2bTobLtOLSwhvLv1rzbwVnel
	 7H39viMKCXiJoTnOnV+F3wyUCKehFhXLpFyG5OTsG90ITZUzwiQvti5AKuJwdfYavzMZS
	 urbH3ZrZd2GsYCh394+FMDW0qM6kprjcRxgJL502vIszXYq6JOESqnWsN/OzAnJmd1c8d
	 4Lq5vB+kEblIFiQJyGd4Gn26wuD+fwEIvwDzL0ipkfZUCpsUgZ3T7MV4CgYybLeTiYaGU
	 5wuav8Jm57UZ02lvvfEhYKmU6WIij3WCZgdzL/ORL9nsEiblHP6de5afwWkC+WJaG/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmxaONbg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7F9606A331;
	Sat, 12 Dec 2026 23:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bmxaONbg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE9211F01564;
	Sat, 12 Dec 2026 23:24:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797117887;
	bh=eF4l28P20jnbWN27Wg4Yejs+F4m9wQJLBi3GSeli55M=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bmxaONbgnevEVCe/68b5ZMCOAxtFnjB4MHuO2MbaBwAjHKwlR/cYMiBB6OzkaBueD
	 7Uo1hxXmG9K/4jt3z2lnDmn/jcPpDavWyV+qpq4S/uL60EhqrLKfQqSImOmj8RKWKP
	 ujypD23U28oY7IH1+aJL5Eo3/hPs0cAiH/ZspejwTYTz/r8F/xZi8xTki4+Clcs7hc
	 lkODfyO1dvD0vQrRpbyhjZljyjRdLxsYqG02Gd6Xntly9SAMAg+6id3K3V4dpIwlWn
	 kcZO1UtS7D71OZ480sZ8eY0+48WC7b6fpGry0eeCt2oQ6fh3PAczfkFXRvbuTF3O7l
	 r8jC/rzZJC6QQ==
Received: from traversing.sirena.org.uk (localhost [IPv6:::1])
	by traversing.sirena.org.uk (Postfix) with ESMTP id C801E37CB40E;
	Sat, 12 Dec 2026 23:24:45 +0000 (GMT)
From: Mark Brown <broonie@kernel.org>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Praveen Talari <praveen.talari@oss.qualcomm.com>, 
 Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org, 
 devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
In-Reply-To: <73c143e6ad6c724d1a7a27c7a40cba5f89cc9e0a.1796993518.git.yadu.mg@oss.qualcomm.com>
References: <73c143e6ad6c724d1a7a27c7a40cba5f89cc9e0a.1796993518.git.yadu.mg@oss.qualcomm.com>
Subject: Re: [PATCH] spi: dt-bindings: qcom,sa8255p-geni-spi: Rename Seca
 compatible to SA8787P
Message-Id: <179701182589.1909172.15494468378856596319.b4-ty@b4>
Date: Fri, 11 Dec 2026 17:57:05 +0000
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1158; i=broonie@kernel.org;
 h=from:subject:message-id; bh=NTTyHtlDdq1myXtT6r7YBywl61LrBc2SPBcrZzsxUGU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJlr++9czZoRmz2z9MbbqvKM61cur/4x46Tb5glm4qXP
 lu28sHX7o5SFgYxLgZZMUWWuCzul/Ulr9fwHVzYBjOHlQlkCAMXpwBMZIo6w/8A8erSrT9WC/Ts
 92VZ9ls9vemcUEC8d2Lx6rO3pSZzT9ZkZGjJfr5rfff+2zlrhW1CGtepf/XSeLje0N7HzWrn+eb
 0tVwA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Fri, 11 Dec 2026 18:21:58 +0530, Yadu M G wrote:
> spi: dt-bindings: qcom,sa8255p-geni-spi: Rename Seca compatible to SA8787P

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/1] spi: dt-bindings: qcom,sa8255p-geni-spi: Rename Seca compatible to SA8787P
      https://git.kernel.org/broonie/spi/c/da1fe9c4c94a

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

