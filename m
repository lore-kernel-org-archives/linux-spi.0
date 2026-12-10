Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796883310;
	b=1AwshxmAFHF4ccysCJ2JeB72L1qsLVrTHgkArpkM0LYKef6do2esDN5mR9qJ4as3jXi+
	 jGnt/idUnFoXHi2RxnARZNeuYMaoe/XlDlYaWk0MfJfVbWSyPzDub2NUkCvT9z/sFts6J
	 yDVib9YWHjd2dNk1H9Twvutp4p7jActNArwLp0dugLSpmGkXlx2TJ2YZtyS6RYlZ1XGtm
	 9n+331Lv4AvRTFVA7mk/mBpaoPlFQB6ZwhFYMnYd1YzCe9JjDZiC2tMS3pLqY5m1EpMNO
	 vlEVZfZD7IU7z79ME3xrLQi7v+qJ82Thi7gBEJ6asw09ILtEpIyuHjWOkLxvUPb9CFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796883310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3zS/wAa971Q7JqVd3NudkKuTN8hGIjUBetV4wIB9D7E=;
	b=34mpQDvMJRdVDNr9sO6XGd+ZlH1yvhmFNhaaj8tK0N030f4CMe/0by2nfFeXeWl8wCTA
	 qi+baWycfOHH6pVrPaqARCiKwpSCYv9/PaPJJQ9+t+AA6qnuNoa38mLrSsKYOxY+Ff4Ng
	 8VfCnBgNXVVcAiybO3ywCseqaEQvcMHaXLazAw2yKXAs8FKgT8Sfs0ADeOw2scpqZocpZ
	 BCIw9mjfBt16+W5jqLAcicgYOrv54YX/Yz0BF97nYp0iRrqnucFW5vYNkRIw9zYn4EaEM
	 F3wZrf4qKj7iM8pbL8Rv7NlJyQrM29e1N3bN6fck2odhu5okNOdnioj4qrC/Qjy58PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NonrQIaK;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45112606A325
	for <linux-spi@vger.kernel.org>; Thu, 10 Dec 2026 06:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45112606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NonrQIaK
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso327140b3a.1
        for <linux-spi@vger.kernel.org>; Wed, 09 Dec 2026 22:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796883310; x=1797488110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zS/wAa971Q7JqVd3NudkKuTN8hGIjUBetV4wIB9D7E=;
        b=NonrQIaKxOeULnOxZNzxAdUV6rIM/TOt5m5nvoQizG/mBJEvHBtZAhyAt7vDVA1crz
         /Vrf0/SWAZpfTSK+Y47o9aygpICDZAo6ECBy+vNmvaejoBXHTrRNP37WD/zlAVPgxqy/
         UGlSmF6sFzd+guRaN3O4AbwTtZmQumiZOoXycOIW47yfNz+fFhaIwDrBgBssE3hAV1b3
         2YRoHHs/qxKFAZOdJAYiMsjdvkKVZFlMFb5dBfex3Z5qCN/OrszxD/aa43L7sy2WIA4X
         Y7Glh6YRSjcxlZJgAV3YgefQc3XslrKSkrNXLH5mXZml1t7PK3IDDLDnEV6GW6rtlKGh
         v/dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796883310; x=1797488110;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3zS/wAa971Q7JqVd3NudkKuTN8hGIjUBetV4wIB9D7E=;
        b=V0uKdx3MkH++0X1AgjUfvLqJ2l7GF+2jo8twfwQz/2lRIby8CoyqH2P3q8lFe/WTt9
         qsWjzYDGjaZx0zUVI1qoYYAU1tc5cEQi0RARWPO2Qc67Bb5rNWHiM6jscnJOHGQ5VQMG
         ea/CoT9idxOOgfeIQ2A57yMBqO2DQyEAjC6RI8z2Ff3DAlYGdcMyk9ejPlmK6UZmlo7J
         Mgek/naqWB+yOkP0W5GdhKXXFQSB6vC+3PyCdpnhKg77KcSxXN0o7cSGgy170OE79nNn
         fHs0+DLVi1f9Qhx1fLww8bXSC5PHCfMxXY0DNHILo1aJYWbtw5+V2yY8Jd4222QqqLba
         cTFg==
X-Forwarded-Encrypted: i=1; AL+hErEei373HCyaiS1ryqSj+FwWAJ91uiRtbyFnd0IdBPA7Z+n5QP+17GUUG/A+865UJoYOnip6Ap/K1zc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4/cbpNbomzP2ubuLZ6+9XVdrbBZkyBHme1ILnnh5mF1VqD5Mm
	CnNtglOZsYfVbYRDxKRtUGA6vH1rwEB9cv37/5Zs4TjqiflNYymIN2tt04H1jg==
X-Gm-Gg: AZFdTZfg9xH1tiDa7rPXyELOF08r/aK3jgIYo6Zw0Nupivj2jKqJ1sT7iWahxAYHiPM
	vIKUENYE4dGjibe+LSAgM27Nr355GlK7L+lIiyO2ehrkt5nwB0MHAC7IowNzYonf0YFT7z0TcG8
	YvDyxXRESZOMGnZZzG4TBBzcUIb4LvAK6aZGk+qtfeJ3xaw14mR+gEtTE+IQyGx7mdMUyTJebtS
	IHikRZrKYtu508wp+6G3w1432qJkxCS5eMtexXiomkecs1sqSJo6d7GFa6e5b1g/DAbG2BthrGi
	TZDEOft/KEcacb+p/bD0ZUjByNfy7lxKCd+BaM4gEuQvQZ4y6Uj0AHzkVH81iCnj9lmbA1s0dgY
	tCjGotKdhg7WWEHONqUUr9i0oXnHz4PKeGzAm32vxngY9Uq4OdbXW2hu8w2DYhJCPOqOzGCl5M4
	PzOm8qWhgCUxjEQhdUEAZf3zP7kyeUdh0uivAR8suFGrVPMHABHGcsdYFqu0z7YygxZzNdlOdTf
	Qy57PZyVXa3nLX60sOs4JwWTMlkk/8LAt0AaYT6gG6uOjTbpBvMC+N4r23p05HIH4aiUQht9Q6h
	2YIa02hz/f9HL/HUBriumjFMWRb4U1OEOk2NpUNrrEANZ03CkVnKue8gfJs98ghwYG4d0X4j92Y
	n+7QOHypH2Q==
X-Received: by 2002:a17:90b:4d12:b0:3b5:8c3d:85b7 with SMTP id 98e67ed59e1d1-3b89d2dac49mr1211357a91.55.1796883309345;
        Wed, 09 Dec 2026 22:15:09 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e5fa5f1ee6sm1792580b3a.24.2026.12.09.22.15.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:15:08 -0800 (PST)
Message-ID: <d0724476-c94b-4685-86bd-444d73050c14@gmail.com>
Date: Thu, 10 Dec 2026 14:15:05 +0800
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] spi: ma35d1-qspi: reschedule during long PIO
 transfers
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Mark Brown <broonie@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <stlin2@winbond.com>, linux-spi@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-0-e5066ad2efe3@bootlin.com>
 <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261118-winbond-upstreaming-ma35d1-qspi-cont-read-fix-v1-2-e5066ad2efe3@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


> On Wed, Nov 18, 2026, Miquel Raynal wrote:The driver performs every transfer byte by byte in PIO mode, polling the
> FIFO status between each byte. Since spi-mem operations can span over an
> entire block (128 or 256 kiB), the CPU may be kept in this loop for a
> long time.
>

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>

Best regards,
Jacky Huang



