Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993528;
	b=wEdkgjVmo0lgc3yf+7UHS+T2O84SvjS1Pi0jTey5D6TY1eHb0kVpWrcOcMEzbtlEXaqE
	 cvxem/4glqsP8OaVyaHbuASOp74XXePLcO0OSE8lsbEfTBrMnTfgJmJtrWErkD+wPMPQ1
	 QDrFa1Bo1RbvR6D0dj1vcuRIlonsaNkHpLLFWKD10XhiH8d8gjF1FttYr7uuM8ulyzVY2
	 oyCk3zTzxY66Q8a5t6xmDqyK5SQHl1011E9ldSWfvLZjKJsaT+2d6z6Yw/y/dVVkAkEy0
	 8MbY56kJisLmAWSSfe6kqWJiVbVFFSpUsGAauccKR+R7N+RQOqmtE2cJnkTsIJLiLXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993528;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oafN/LoNDiyBjdyIWZbkdxxZZ0CRHps4n0QdiWUFOHw=;
	b=FX+c0Vf7EO5c3hV9qMiwChaVKUfQ/nAXUIHsfuIS4l8eESeqP5XqyqcqAWXQ7j6mQ9Kd
	 8QWKN9H4LD0sFjB5GSFcC+EuDDTRWAa+CVojIz/y25877FV0DqNn2zTjcEGkgqmylbYuA
	 LUOauJFJkswIai8QC5qWmB1rMwX3HUTT216AbkVPvSA9keEVORMD2zopuT3FItabOiPhz
	 VHkGC2rNTRqc2QPrT7IOcgFGXJlRqmQv3MxbBkZq1XO0dHa3lJG+6G98ktmt43BqNF5Wj
	 AwTCBpgdsb+Z1ZWEVSVCIYJc9CHjYQAXql++HBRvNVyUG+ycisWsZ/xm8Pf/DHQghSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CaRO0M8S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrWd4MVK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F25606A325
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 12:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F25606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CaRO0M8S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrWd4MVK
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pS942956584
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 12:52:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=oafN/LoNDiyBjdyIWZbkdxxZZ0CRHps4n0Q
	diWUFOHw=; b=CaRO0M8Scenoe8c+aB7kMH02im/FTXtDythdtfNItirGrj1rNhj
	8pBn03W1m2VhzQueiQHggNfTGTBq+O3Y2FnHgKQTZJ3NxiWswuzXJMmaiuQ371U0
	6Bh0pqtqVelNw+BVdyPISO9ZIzDqWCjn+Xo5ihUW103iQoIHEcEv1iPPyPxwpx9f
	ON9pOZUQJgxPywALk67kpxCsdY6If/+ZgLtJRtrYVKJ08UhlO/X8EQfa84oxI+tj
	LjFFZgYt3Bm2ohXoM8EflG/M3Pl0AhHGKbDucFEts6Fycg0vT2kGAsrwq7Lks+xz
	nPdT/iBlEWNmAFTVnmQIVY7jbujnHI4QQhQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw30ux-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 12:52:07 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so14732655ad.2
        for <linux-spi@vger.kernel.org>; Fri, 11 Dec 2026 04:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993526; x=1797598326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oafN/LoNDiyBjdyIWZbkdxxZZ0CRHps4n0QdiWUFOHw=;
        b=UrWd4MVK9WR3zMP7x5l6Z6SFi0EjSHtcJja0duCqIrumcGbfRW8vu/DeAvNF58JQm9
         lRT3ySnp46YeJtO6UDQggHNqbg/0eLuCp9OxvB23eSot7ThyRXLujnzPzoS2ImxKyrn/
         REymFRl7/XqVLVOMyGMNhv3vsLJNWX0mXLYRJYvl8VbNmaNr7KI9yKzKETlWvbaJfqWZ
         r5Lpk70zuQNUMk0F8LGM+rvErVIAJFcVeH4oKb6bNGpI+wXrb7XMEkijXNJbu3FygZqF
         ArnwEtkgOdabM7Xc9RnatcBv7W0Z/M8Sb5iFujuqM1J8TxrRX4+xbd8d65nc3MJPkKe1
         0KKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993526; x=1797598326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oafN/LoNDiyBjdyIWZbkdxxZZ0CRHps4n0QdiWUFOHw=;
        b=RTcb4r9Z5E8HZ4U03Tw8Ot3URm5XW9fomlMWxz/CLvSj1mFxnwQyDS44r7iw5xofFI
         ESIcVw5uqjgjO5IEh+9hjando4/vIsyf7FC+jZB+HNvlbBD5UrqEtLLsw6udbpVytQq0
         7eZ3XGbIdzbq4ppU4XO8JpVMPNHKTcfcCwJ7f9l9/m+AIZESbg1joRqSDUoQmCnHy1vR
         dei0DNaYAnFLISwkn+EdX7BRJUv7nJSG6dLiRwr8x0K6RX4wAPM4SFIaKXQEWp3f599K
         7gjeccmTGbumlMEThi4DGS6ZYTev6wpSKWOFZRKQa52ML4ZX7blVrUqDU7dETbB3MtY3
         TIbA==
X-Forwarded-Encrypted: i=1; AL+hErF6cM3peOfZk5PgyYMpoZ+uzITTscwTrEGJFpKUtk1axGhaIwRhCV/7L7knQSn4Sy/uTSvA6NIdLQM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEi3CxtDpyx1UmjGuvbt3q6ac8g9L29TnBztSuURGhkAg/iO7q
	veM3BT7yc52h1FLFIiajM8chAFD+o3bBRK18kEcNBjsw1JH+AJ0rANci5EBCGpUV3cFCM/F+cdu
	Ydzbuy8vL+/68YnTCk1OQpT6v+er6sgoG3eKRDBC42aA85YIpwQuzmlWgcx6waDc=
X-Gm-Gg: AZFdTZe8cQzhF3we7BAVVMfN21qSYy1+B6jrA6ixDbC+FjBkySVEU4/8NF/zVDhfvc0
	avKzPUn/sPpW8ydx1DIEPOYYYUwyfQa5QC72JyvnmKDhSOzIhzOF1vx7XILo2DybHFxbJ6secJU
	0Zh6jOO0TMh2m8XAINKVB1BC5KrcAFefr5WPbrDqTzB19RyVDB3U+LOhXaVCnW2WBduKNPY4rx0
	B+6u06hrdbJn95VbjqtO2xLtyJ8iAadDiaXdzQfEEiMZqEkyVg0Z5gL628hIO+SgKTqCpDxGBhW
	H3mZJtAt6xcdtVa1uSdir4FHWrY+us2NCevjSl6DZ8i6+P/Vq4NFYj2ftXc7SxfVoRVf1ldBFid
	mEq5DkBVdEZhdGEBi0kYJI1aGTSoJG/RxoxzaoJfe1VHMtkVMMO6XOYNbWMUbEgcolYJZNVutUY
	BGMNPWBKw8XssRAz0nMTprHIYXx4nFfg7zsPv6RMDa7saVbwS4CbtEoDA=
X-Received: by 2002:a17:90b:4a03:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b8ba6d7c40mr2515200a91.14.1796993526019;
        Fri, 11 Dec 2026 04:52:06 -0800 (PST)
X-Received: by 2002:a17:90b:4a03:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b8ba6d7c40mr2515163a91.14.1796993525499;
        Fri, 11 Dec 2026 04:52:05 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm3627799a91.6.2026.12.11.04.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:52:05 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH] spi: dt-bindings: qcom,sa8255p-geni-spi: Rename Seca compatible to SA8787P
Date: Fri, 11 Dec 2026 18:21:58 +0530
Message-ID: <73c143e6ad6c724d1a7a27c7a40cba5f89cc9e0a.1796993518.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXw52tfDx+YJDM
 DNbLcwt8/wrs4YllHGvF6+6G9mjd9IHE1A+/Rnus8ccuF3iXjjg58ptKVRZrRg4Pf4mwwRpn0wj
 f3yJJoM4+6E16voyTXCZGhDx189anzLS5lu3T/Mf+3KyBPiZBPoCOqAgpaQvC/8hMXw15IewYj9
 3GWmPPLUjP7oxPIeXVxXRnqAk7hbbDTZUknfDZEZJGwuMT78q7NpYWuZmy/DsI6EDSf0JrVukcx
 1T7pCQIDqSPc6PqnJthcRsDyZt7c3GNrUcY6zudGD8adxYCocbpi30jfdocxb/Bsh6GOuo10GUS
 oqS+nsdZOqEbAKdkMWmGW0OVVpD8fzEdbpFsEW63pI+dN/iFJo4auQ0SO7ZUn2ixQV8EweryvaA
 WDb3R8GNdScCTXjNvG6Xbdai5MJ0RXbviotexnqNp8nixDDTbumN6bDukgZ9oD1VlawODTsbm3W
 0TsQAsJ2IUxJiZegDiA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bf1f7 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=mCTc0ofCtbTkP_OFR8AA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-ORIG-GUID: wU2EHRsM1y2xcj8syaa3FumOAdieN4x0
X-Proofpoint-GUID: wU2EHRsM1y2xcj8syaa3FumOAdieN4x0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX3zRW5r0I/poO
 I3DRadU007LD1LjpQ6YPbslQKbVPY9AHuHTe1kki9CWF2kvyMM/F1WEh1Pw0JCNZakF3dLEqApo
 V/XqcwHkPZnUBWTxwfABk+LmU0ZQO5Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

Commit bd27156d0b85 ("spi: dt-bindings: Add compatible for Qualcomm Seca
SoC") added the "qcom,secaau-geni-spi" compatible. However, the
automotive (GearVM), firmware-managed variant uses
"qcom,sa8787p-geni-spi" as compatible with a fallback to
"qcom,sa8255p-geni-spi". Replace it and fold it into the enum with
"qcom,sa8797p-geni-spi".

No devicetree or driver uses the old compatible.

Fixes: bd27156d0b85 ("spi: dt-bindings: Add compatible for Qualcomm Seca SoC")
Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
This replaces the v3 posting, which was sent as a full patch after v1
had already been applied:
https://lore.kernel.org/r/496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com

The Seca SoC and board device trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com
That series still uses the old qcom,secaau-* names; Bartosz will post
its v3 with this compatible.
---
 .../devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml     | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
index 7eb8b02253f1..af9ac24debe4 100644
--- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
@@ -14,10 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-spi
       - items:
-          - const: qcom,sa8797p-geni-spi
-          - const: qcom,sa8255p-geni-spi
-      - items:
-          - const: qcom,secaau-geni-spi
+          - enum:
+              - qcom,sa8787p-geni-spi
+              - qcom,sa8797p-geni-spi
           - const: qcom,sa8255p-geni-spi
 
   reg:

base-commit: e73827450243c9142d17aea3e806e45116e0f629
-- 
2.43.0

