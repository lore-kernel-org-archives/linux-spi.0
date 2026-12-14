Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238702;
	b=X8cofz0lzbiM8QtXWrxZFGHBR6mZpbpLM4fllzYgjlDJGqYFxxULDn1vy+uzZsyca4Na
	 PivNCpslOZDYjFRnBQvhJQlyXF+zdjVyfb75u7qG7TT2jBFthKfa+VYKpIR9cEXTSCAwi
	 v408pdr03YxLut3jK1D/77/UE1QoIa4tk6UXcQvuhxRhKqTdolV4v3//pT/vzpuNr5+xy
	 MtloyBEGEgYsSyNB+u6Gk3YRcADBFBp8nxQxCJagdj+GG8OzSCELjjswbOYd83S8oV/eQ
	 pvb5vVQmo2OpfypdfC3h+nLxMyNO7tZuQtSNuacFbdSFYVlqPG4hic1iAGB2POXoUsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238702;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:To;
	bh=pqMlONtOEIrv8qBG8y/pU9V0iPYGnES9pxTzJuh3/Us=;
	b=NVWeQ/MqOWx0tz15tJKMyi1z9kTRrlQY8FFJqzE5hWGDeM5VQZ0fZQmuIVkIyV9hjM0P
	 9Ga4YD6Gnjn3ve2RKuU0mEp/5HEZ9PuDbk8SYC4z7VAf+zGqeA90G+Gt/E2Y/UAwHLwFw
	 K9qH2PavyFw8IJQJMcny9HFq30IMSZe+smOAT50iJa3SeXtR0LrvdrbCqUCaobW0Cv8So
	 R0do0Pb4qYK6ePJ8Yc/Suhrxk3P8bRBq80JplTyXJyXIjaVmWE0TJHO1hCYwgerXQJmj+
	 ipOs4Kuj/1yQ0TUkQh5TAOT4NS6xEoLP71tfQwTPaxS9J8SfwvXcOgBHIWzYnXBBTNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D95Kslns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7392606A31D
	for <linux-spi@vger.kernel.org>; Mon, 14 Dec 2026 08:58:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D95Kslns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FD051F00936;
	Mon, 14 Dec 2026 08:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797238702;
	bh=pqMlONtOEIrv8qBG8y/pU9V0iPYGnES9pxTzJuh3/Us=;
	h=Subject:From:Date:To;
	b=D95Kslns2y9kVkjEs7f6kjvQojzZL6Tgk2J5us6huk6Mv3jELQmTaq8au8Guwt6kO
	 i/pYKr/dTB+ECFjDSyNXcHQEJm/KQUU+CZ+Ow79GY3Lji/WJ7jCdRxOlMM85SuMKaH
	 6W9NkvfcklPy22VO2Sm0lgM9SZn1sgkujjVILbnjDjH8KNBHpJ87VsCPcv3YmJ8586
	 yGftiQHP21FR8dC7BAUEVuC41CeDLiWfpRPHUsbTA+JCTw8tELHmH9tEe7x6jcc//k
	 87VNafYklxz2c1bfpWr2FITSwTqnKb0Kx9j80Al44i6oVt0oUROH/TibauQ37yvUNw
	 uFhYQiFqVIjoA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B483808236;
	Mon, 14 Dec 2026 08:58:22 +0000 (UTC)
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
 <179723870112.2749066.2326989755522378323.git-patchwork-housekeeping@kernel.org>
Date: Mon, 14 Dec 2026 08:58:21 +0000
To: linux-spi@vger.kernel.org, broonie@kernel.org

Latest series: [v3] spi: dw: add Ambarella CV75 quirks (2026-12-14T08:11:23)
  Superseding: [v2] spi: dw: add Ambarella CV75 quirks (2026-12-10T04:46:32):
    [v2,1/2] dt-bindings: spi: add ambarella,cv75-spi
    [v2,2/2] spi: dw: add Ambarella CV75 quirks

Checked 272 series in 2.93 seconds.
This project currently has 17423 active patches.


-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html

