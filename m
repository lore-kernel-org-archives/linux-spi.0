Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796774273;
	b=1BAnaa0CiwgqkDQaH00d6bN7cubspNdVwRZmnbedKGCBxcEt/p+45RESeE0m0rihkmqy
	 giq0DnqLMf7X2XDUsaWiRmvthwVjx4jCT3NnuP6IoLYHF8YNiF20jeY7+YPgN2o1fH6i4
	 0yLKZmjkrIs4BY5fnKQdhZrCOd2OomSWebQen0uSZTDPwkK8mdF+MprHn5i17uQMg31zU
	 bTKggwOlQZ5f4x6lvEzJ6uneRNXF7ZZ0wJiydXNIaRmUiw9Fq8PssEtTME1F8LNiKZ2JQ
	 j6CkI+oOu71O73cT+IiEiy5HSlZSxxoP3gNgbc2VnRVKXV6TPFN9ZNiljP5YNZNkHGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=63Y/0valVivMKEXdN9XN0WSh4eOsgxUTiQMpYX3TLsg=;
	b=JjT2jBIlt0LSmmnziLDl+VR2WHrjUR1Rf6+6AmQk4DogQXNm61q6h86u3U/S0F3UWqES
	 Jb3aDo3JW17COLFpsTjy3jRgSTgZeP7hFgqGBZYyQ75SgdPej3zMLA2RTV8YUwvh0egVI
	 kZ9BNW11QiZOVdh3vBuj49GOJF+4cXD95SR3Qfja8DxyxnsJATd1gAcMi67U2yyB67oyq
	 gtHABJBU24+1OrKFAEigA5AArBdEHyt9r8apXc2Ic8qT1cebyZ+8KpQVqQ4oJ3mja+DsT
	 Q7+QGIBskOPqCfKzFmVZ3A096KNsb0YpkiTocgXpupV37Ulb0dz+ELACVAGc+JOfIwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbHiVl12;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B71606A31D
	for <linux-spi@vger.kernel.org>; Tue,  8 Dec 2026 23:57:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PbHiVl12
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso414855a12.2
        for <linux-spi@vger.kernel.org>; Tue, 08 Dec 2026 15:57:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796774271; cv=none;
        d=google.com; s=arc-20260327;
        b=GrCLOqIxp/Mp2EOZHejlAF8aeaOopMK5GJAKeXuv/mZ9hVkq6zWN2Q0K02YTABnJec
         RSjIhccwHRC5pLMDPX8aUIUzM7CGTk6xN5tMKHlMm/IGP/LjGkYZsjkzkmnPnuVQnbM0
         Lq6+eYvH0QJZNDdztgzfhtznFS645MVVysBk2KcssHfXKqyViTs8BskIMj1hYe99QHOa
         YpFzprPQOABtpnDN8rIUKNWvqc/rqETx4HBCIIH33pv3lxEYCLWbx7O7oSQnCzUHb2uJ
         rD3la00Tz1euYHaAViTUiGJlAsv0KKttMDbB/7YvJIEZZ2oDOE09oSjR/eK4hXEumpxs
         HvWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=63Y/0valVivMKEXdN9XN0WSh4eOsgxUTiQMpYX3TLsg=;
        fh=a9f4JrhE2K7rmEPqRZEZ+WGeHKSt+133PEtvd+7ggpU=;
        b=BtCzswzmFQfqlTN20CeNJGMQqAG/4bOgTVIyiXP6gqdHTqpEKP0iYuYwN5Gs7ZhVF0
         hd6Sc8bL80RS2iR4bIVbSL2gg0tU2mq8JFGBumFLyEb7n1XdftTOFKiOpZQHtc+uDUml
         C0owDCEwdkCqUlOTxHiR1dkPP22dLtVDeK1HnHn7HIqZhOlrZHaeE0MR8P00E+1xbSxc
         JRFz7y3IURkmHoAygcjMj/TQ60Dwm05NMXut3Zm85Q5mEp67PYJ3cHiHeHOOQ4QdXCbA
         Du8qMt66JzsGN4vsEmyNskyWxd5UTTNlbLf3f2gog3G4zi7x3DCNgnhbOdV+LATot0vR
         Mt2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796774271; x=1797379071; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=63Y/0valVivMKEXdN9XN0WSh4eOsgxUTiQMpYX3TLsg=;
        b=PbHiVl12HC6ztYQ6jl90sxBXmIiiXqiOW23TNLsbGUpPg4XJtnxUbz9sy9HU/pmLJy
         Axd1Xgs8JKSiSB6EWfiX7EO/CjIeX8Hi8ZWOlwJP0DmCPkFxBEpPro+hkX3WX3aXLmxl
         nzeZZCpbO8oJoVAGGo0MwgRTV+FiEHVZBjH1xbHhNEmqfwkjK9mZ9fqpQUQ5Eg4/WugI
         JbcD/fYm6bcZ3izaSpN8sxBEyDgLcnJ46huRiEhPZXOnZWErcd/CZgAS2H3cTijrDEop
         yZ/jSqmZDcOreZcpy4zeyURma/ollk6JLnkaFrK5ISFoLLErMbAwqVFYETLQeAWraiK/
         LOBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774271; x=1797379071;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=63Y/0valVivMKEXdN9XN0WSh4eOsgxUTiQMpYX3TLsg=;
        b=Yo16ce/NNgUkAnZSakdDqHNZi8zqn01zrIZFD7AJXgvJzzt/XeRlTVtMN+iCwI7dqW
         Mgt2XG+XXA3NrGOe+HMwJ6WdPfKddexiDv7mkB9X8oDaTeFc7j8xMs6b1F57iJxm6SuZ
         M4AHM343n7uFbiWiTmIw8YhXp7W75SEAHrefDUrDfjK4Y6F/X/h/VLZM4HgkmHI2NCmV
         nEVSlb8Q9oWO7kbSYJBfQzoZIkdY8uBLsD/ADxVx5faEyWENgjnQ+lC4WMpWyyJX5kjP
         7q3zI6PX7ygVcoAPDyRisx+jdlhD6nWOCcb8Xl0ovwQKMMMuVd2vel4pBeAvGGHUsq3Q
         v7eg==
X-Forwarded-Encrypted: i=1; AL+hErGyxd6A188b7SzN1SjIHBhkTi3em9zWCV0EeFL7F9UzFRiWTaKSjCmpY9L4DftjsJXQsZCfa39gfqI=@vger.kernel.org
X-Gm-Message-State: APuU4Z85ZwnYFQIJ0sxsk1l56jlHjimeUgUwEkGSATA/KyVYTYTs/JP0
	x9hALRJNovcHjJbzqXuh0kUCDn17UhQjhLq/DBLajDOmssn5s39yYSevJC//CNHO233nw+YhPYH
	K81bZgiDOTAsAlRyqu38cXckc+TguPgPfbd59kcU=
X-Gm-Gg: AZFdTZd21NgIdH5mlcFYfagKC1ofBJ5irUBQbs9fpvZAX1u6FM8liZLToQfOCjL3gin
	w6xgHz+pZWAu1E8andIDPqFAQ3uBH3Ai8mtOeNHDvatnpqU5cFRwwkKZpmMAcAfW7J96VE44M5w
	SDbUcPPlj08RdKrJTFAG4jkB/QttYu2ifBqXCmtFAn8couHAG6EjIoIa97ryhrzm3c7d5gJaACg
	KyQiPBNT03a43SOElR/HkOPCJBqLL9xEtR/xv2x7jhRNJIsNzCf+FmDQGYjRpC9z1ybG9/MTxKb
	3t78l/yLwp50FizxayIs0xhCl5k5g0ohqC4GG/ivIwd4O7gjSzra/yHtsfrByj+hZcEQXlyOQb9
	cubRYJT10O5qizd+wuuVszHValBJLXHo2XTMDTmUMpOQhuKV0dNWMbJa9IA==
X-Received: by 2002:a17:907:c22:b0:c52:5592:14c1 with SMTP id
 a640c23a62f3a-c559661ded5mr74709966b.46.1796774270751; Tue, 08 Dec 2026
 15:57:50 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:57:50 -0800
X-Mailing-List: linux-spi@vger.kernel.org
List-Id: <linux-spi.vger.kernel.org>
List-Post: <mailto:linux-spi@vger.kernel.org>
List-Help: <mailto:linux-spi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-spi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-spi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-spi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: geocausa@gmail.com
Date: Tue, 8 Dec 2026 15:57:50 -0800
X-Gm-Features: Aa3M54p59gCDA-WK_R2ru7hyTkfGerD61JHPdb5rJeobcClrN7Vzt0YK7xquZlo
Message-ID: <CA+7Hbh+N6Q8m4KAft44Bm1NRzBj8jMbttw89kRcOjE8Nqc+0cA@mail.gmail.com>
Subject: [TEST] Surface Pro 11 touchscreen: QSPI header read on GENI v2
To: jyothi.seerapu@oss.qualcomm.com
Cc: broonie@kernel.org, linux-spi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jyothi,

I tested the GENI QSPI v2 series on a Snapdragon Surface Pro 11 OLED
(Denali), in a local integration with the Romulus13 HID-over-SPI RFC
and a Denali board profile. This is a test report on that combination,
not a result against v2 by itself.

=E2=80=A2 The first boot stopped before touchscreen probe: a88000.spi repor=
ted
=E2=80=9CQSPI is not supported in FIFO mode=E2=80=9D (-95). The board had a=
lready
loaded the QSPI firmware; I didn't reload it.
=E2=80=A2 With a small local change to select GPI DMA explicitly for QSPI,
spi_hid_of bound at spi0.0. The next blocker was the input header: two
reads completed with status 0 and returned 5a 03 00 00. The parser
expects version 03 at the start and sync 5a at the end. My working
kernel's cached header in normal operation was 03 01 40 5a, not a
matched reset-time sample.

The quad read in the test used spi_mem_exec_op (1-bit opcode, 4-bit
address/dummy/data); the working driver submits the command as an
explicit paired transfer. I don't have a wire trace, so I can't tell
yet whether this is phase timing or how GENI groups the transfers.

Is there a recommended way to submit this 1-4-4 read with the v2
series, or a newer revision you'd prefer me to test?

Thanks,
George
