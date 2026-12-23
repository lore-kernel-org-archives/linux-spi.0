Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798068005;
	b=kztddPF8MHOy0YLxfkiKkkWDjhQ3yc36bvR7mKkaLNFm+nmI/cQEj0VYkH3JE1kK4z4O
	 99wkVwqR+aKG/TiOJ58ZqL6YOe4lo5Se7Y5Uzzj80P8YuRlWQSSN2S9/9Hwg5xAN6JT+u
	 tcbJCwQKEDtfKP6OVqmDcS2wh7RPPChTGa6GfQ/tROAbgOnOjQtnMrEuNXihlWMEOjYCa
	 PUSL1CHO1PqgxuLzZ2F+d4TfvOycX8/+VumQqf9EPJ30Pd03h1YQyRgUCmE53YXTpq4hw
	 zbdbJdTl5F4mSn+96kFMHYhUw7D8kvKZuHDOKbeW42dAmCvBN6f0UN8UKgDX9cPAvuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798068005;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=XAE16TuTqp0LfiZurhA2eFc6rs5EcNfkSRx+TOuU4U8=;
	b=jscVIhJtAY0UUrpDIPTEWU3RzYYcz4j0MS4pbbadGJcTBxDMizUBvNVEK3JlZ4CROO2Q
	 aT+ADAgWyMdJvtjNPYLysOUMISfOHRvFlkSVzvFpPWpIvxKst5gIAD8i2g8/z24X3OmSX
	 Y4+U7EJZayumZ6QTJORND+6ckTpYatyZ6mMqRXjyk6fSDwLlP1Cr2OsKWh/LPgTj9uNm0
	 DJFP/RZLNWU9k3XaP5tpvf5JAqlIPTXUznRHw9pwrTU4xyTRiliY6jnB8ng2vvD/BdcfO
	 /b07o0dnww7vYQW8+RpSv48jiE7RbgXeutMo6+TNpzr34GJ0NKwFQtmtvdUNSF7UJ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+TDc2Nf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59936606A334
	for <linux-spi@vger.kernel.org>; Wed, 23 Dec 2026 23:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+TDc2Nf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC9181F000DA;
	Wed, 23 Dec 2026 23:20:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798068004;
	bh=XAE16TuTqp0LfiZurhA2eFc6rs5EcNfkSRx+TOuU4U8=;
	h=Subject:From:Date:To;
	b=i+TDc2NfQZ+vP4UQ0UvmlfxBnHX3m25YgbeaSTt+SSB6S5bjRvhDTER6jlyGjG5GZ
	 87sW3JhhXzw4TEf85d4Syx7m2eXk7Xixi/CwR7KVN1J1G8I00czPeiWpkb+6w8NPR0
	 ql1DZ97QQvWrrPea4A6kNbJmVn29DbLNZqZ/XrlJqJ8oaZFP3Ofzojni7iDqAxcPMe
	 QhPo4LF9k81SFdS8JUnruyHR67fZI9NfBuOYsbrP2VvKvLeO1GHBExE5EAAI6YwwBC
	 iNCWRSYKHkFu6S9OIt6tyibqRLZr89ZUGVTWvpX2H2LzO1WmCAD7nfZ2kd4aCnTohg
	 mV75cxgW6IdOw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AF3013808236;
	Wed, 23 Dec 2026 23:20:04 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Patchwork summary for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179806800327.2030605.157548454623205720.git-patchwork-summary@kernel.org>
Date: Wed, 23 Dec 2026 23:20:03 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Hello:

The following patches were marked "accepted", because they were applied to
broonie/spi.git (for-next):

Patch: [v3] spi: pxa2xx: Load idma64 before the controller drivers
  Submitter: Christoph Müllner <christophm30@gmail.com>
  Committer: Mark Brown <broonie@kernel.org>
  Patchwork: https://patchwork.kernel.org/series/1249324/
  Lore link: https://lore.kernel.org/r/20261220095647.660606-1-christophm30@gmail.com


Total patches: 1

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


