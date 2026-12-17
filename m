Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508715;
	b=cvzbz3IsnLHTZUz4tlnFJmuF/tdMqVbQQ9RZ83LvEQPwoGt7Cd/Tg3gFsVoANGIHmAbH
	 /EZhsBoIAM6LXPeJkm/Nx8okqldMiQhnCyiKsmfAcRevxHEtIirBo2g3LEuVzjpiqTkwB
	 k1TEHLnMj/uZCOqqopIzLbXh+zq7l/oOnOdd0dwhRNAjrvQr1zDpmoTDISzCIyXDa1Sq8
	 ZvyBEAyaIwvj3TwRBdzCo2zvyuMCkLpY0/qwyuNhUXwtfA90D+nQwXCsWVWHkgmNauPPA
	 14hkE8Ynh7eciNmPFTi/SEqY+tC8PX7ygKoC0qeUhifokbTPwu3gqHmm1AU9BoEhaGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508715;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=4Cdvk2ASPJaQB0RF+V1KSimMvH7IcRRtXFu3fZGMUwA=;
	b=vz/2x8X/3YDZ+e5C5t6FE12iUScF2xtkw2Bxgh70RCJ3kId7AZQD7dqrSJR63R79oW2U
	 go62h/sBxKrp34s3XCg2Vn5cjm9cnUgWwk+IYi9VnBCq4iAJN7GM5f0irLWqcAhjR9tpv
	 PbhzG09lZfZt3kg5E+AavvnUTr+L577d2x5Yar2Krt5qzE9xPtNnxbhh85RS+7+2s/Rw8
	 ya416FFtDiTXjtqr5j2DhOAzHt6O49C9UNnYX3I5HrwvyxlsvohWnZMo/8bJNY1NrnV96
	 p/IfZmaIt6r35/B5wm1v42SLmAw63tOx+e7lW0KREh2XQSyuqvf9lwQN+FtMv2yS6YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8Kexee0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8E9606A31D
	for <linux-spi@vger.kernel.org>; Thu, 17 Dec 2026 11:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8Kexee0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFB131F00936;
	Thu, 17 Dec 2026 11:58:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797508714;
	bh=4Cdvk2ASPJaQB0RF+V1KSimMvH7IcRRtXFu3fZGMUwA=;
	h=Subject:From:Date:To;
	b=l8Kexee0bqSO31Mecxibv7TYy5GGDiG45+DeLiScmdk+QyOkVBEwjJTnca40DhKO2
	 kePAqawy7V1kWG1+WEQlkh0xDM3pasoIfYPLtlfGm+y5YLvGmTo0xdrzqgqSmETYvK
	 U8szFaWqZxW6ud9XwYtXEqChLK9MXFVH72zcQ9Cfaf6FSB5BHiTBPdrVoOxzmqfyi8
	 sIFwcAlXQasZ5sdDef6uwsH+YJsdJptrXmnAyQI6JrF8sZjg9HuiROsvPSzTECcodM
	 ZjRr9UroIb3nxQXAUClbmipDRUhvYfjzpMEuxxvit4Zn0qMn1jlZNkwMC9JnArYMze
	 l5fr9DRyfLohw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3ECF380A97D;
	Thu, 17 Dec 2026 11:58:34 +0000 (UTC)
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
Subject: Patchwork housekeeping for: spi-devel-general
From: patchwork-bot+spi-devel-general@kernel.org
Message-Id: 
 <179750871336.2350121.11292223644137810701.git-patchwork-housekeeping@kernel.org>
Date: Thu, 17 Dec 2026 11:58:33 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v2] spi: ma35d1-qspi: Fix continuous reads (2026-12-17T11:44:29)
  Superseding: [v1] spi: ma35d1-qspi: Fix continuous reads (2026-11-18T13:54:54):
    [1/3] spi: ma35d1-qspi: Drop a pure software limitation
    [2/3] spi: ma35d1-qspi: reschedule during long PIO transfers
    [3/3] MAINTAINERS: Add myself as Nuvoton MA35D1 SPI controller driver maintainer

Checked 278 series in 3.02 seconds.
This project currently has 17447 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

