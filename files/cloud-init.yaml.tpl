#cloud-config

# Install Azure CLI and Packer from their vendors' signed apt repositories.
# The signing keys are embedded below; cloud-init writes them to a per-source keyring
# under /etc/apt/keyrings/ and substitutes the path into 'signed-by=$KEY_FILE'.
#
# Microsoft (Release signing) key fingerprint:
#   BC52 8686 B50D 79E3 39D3 721C EB3E 94AD BE12 29CF
# HashiCorp Security (Package Signing) key fingerprint:
#   D55C 0D1A C78A 8D81 26CB 631C FC9C A96A CA02 6560
apt:
  sources:
    azure-cli.list:
      source: "deb [arch=amd64 signed-by=$KEY_FILE] https://packages.microsoft.com/repos/azure-cli/ jammy main"
      key: |
        -----BEGIN PGP PUBLIC KEY BLOCK-----
        Version: BSN Pgp v1.1.0.0

        mQENBFYxWIwBCADAKoZhZlJxGNGWzqV+1OG1xiQeoowKhssGAKvd+buXCGISZJwT
        LXZqIcIiLP7pqdcZWtE9bSc7yBY2MalDp9Liu0KekywQ6VVX1T72NPf5Ev6x6DLV
        7aVWsCzUAF+eb7DC9fPuFLEdxmOEYoPjzrQ7cCnSV4JQxAqhU4T6OjbvRazGl3ag
        OeizPXmRljMtUUttHQZnRhtlzkmwIrUivbfFPD+fEoHJ1+uIdfOzZX8/oKHKLe2j
        H632kvsNzJFlROVvGLYAk2WRcLu+RjjggixhwiB+Mu/A8Tf4V6b+YppS44q8EvVr
        M+QvY7LNSOffSO6Slsy9oisGTdfE39nC7pVRABEBAAG0N01pY3Jvc29mdCAoUmVs
        ZWFzZSBzaWduaW5nKSA8Z3Bnc2VjdXJpdHlAbWljcm9zb2Z0LmNvbT6JATQEEwEI
        AB4FAlYxWIwCGwMGCwkIBwMCAxUIAwMWAgECHgECF4AACgkQ6z6Urb4SKc+P9gf/
        diY2900wvWEgV7iMgrtGzx79W/PbwWiOkKoD9sdzhARXWiP8Q5teL/t5TUH6TZ3B
        ENboDjwr705jLLPwuEDtPI9jz4kvdT86JwwG6N8gnWM8Ldi56SdJEtXrzwtlB/Fe
        6tyfMT1E/PrJfgALUG9MWTIJkc0GhRJoyPpGZ6YWSLGXnk4c0HltYKDFR7q4wtI8
        4cBu4mjZHZbxIO6r8Cci+xxuJkpOTIpr4pdpQKpECM6x5SaT2gVnscbN0PE19KK9
        nPsBxyK4wW0AvAhed2qldBPTipgzPhqB2gu0jSryil95bKrSmlYJd1Y1XfNHno5D
        xfn5JwgySBIdWWvtOI05gw==
        =zPfd
        -----END PGP PUBLIC KEY BLOCK-----
    hashicorp.list:
      source: "deb [arch=amd64 signed-by=$KEY_FILE] https://apt.releases.hashicorp.com jammy main"
      key: |
        -----BEGIN PGP PUBLIC KEY BLOCK-----

        mQINBGqhlcwBEADubhwNBCbVb1vOPAQc4gHCtHgRtN2ncY18+6Ec34SBTd1yyyQo
        brMy3BwLR+njoQXmJ6jhzFmm7rwlUsi5G5YP/h1fbwEsSWfKqqINlnclblymyHPj
        LXUj/wV70r7BZyzizanRf/D2eYMooB65nf4NYkF4nYHdL9FLsgD1G3Sed3VGj6YG
        fmCpjj4Dcg6B6QN9KwqNd5/j9ZZxwAHB5umeS6OBC82IAe3iiVCPORnkfi+yNinD
        I+pGkLQqlWc84z3sq2h5R15wXXDBWtLXGWfnfIaajkdO5434IWmZVspmGDArd592
        zkkzVusgueCMZSysi1wr68Is6Jsb6INmDwrQKeW31pCWTHneSeassvvxBdCvhn+o
        S2qJLJA3FkZpP2mRbSrkb3Vbce1HDETMTF5yARcwkXjS3pN8nuI/v03ChJ8WXwOZ
        hjhnk1hfOhY+Zylc7F2w10m0C2w94vjI0C1zpjVq15LOsDzUOVvRF76SmqcV6kwG
        de4AD+ut7pif9yfHwltltPySooO/5aHNu96XId4lYCInxnMzIqceFIqKyUwj1Mwg
        WbUozXl7RrSM++MOZpsNF3Zv1TIHMJZUXnBpB3krZLitWuX1wvpjK1BW1PVAODYl
        Pb/qQHrWq1jxJ2Mv4541b28lKiYZHJLmyErvB2sbB2iSd/sr7UVHdV3QMQARAQAB
        tFFIYXNoaUNvcnAgU2VjdXJpdHkgKEhhc2hpQ29ycCBQYWNrYWdlIFNpZ25pbmcp
        IDxzZWN1cml0eStwYWNrYWdpbmdAaGFzaGljb3JwLmNvbT6JAlcEEwEIAEEWIQTV
        XA0ax4qNgSbLYxz8nKlqygJlYAUCaqGVzAIbAwUJCWYBgAULCQgHAgIiAgYVCgkI
        CwIEFgIDAQIeBwIXgAAKCRD8nKlqygJlYFupD/9Xd3ANw9z9A0JX+XFF3z+G3zVm
        Azsa7p2uiGbAl8/ORSRb8hXocET6D1CIxhsJIB06rc2kM8bFaW6IvQU1H8TBrpeb
        /TXTp+QKWml4RX7p6GSbM4LkPoq8FBTv3TgcxdbK9H8KuJMGxtrOq6CFz7L5Mk/s
        K3Ujo+ibP30pChz3ShVl4Qg43zCeKm/RGtpl4fAeZO4y2Uczx7pd5YRRhCxh9fPB
        MXRrksbUIt4upLQyTNm6aYi5m2dxGLzKu3SWjgM1HKWhu33/aSUfqPloABenYJ64
        IFvnsOjmk2zwbiMqI2ZjWZ8nkRW9Q0xc6FsB2JjK146p9pwDQv9wdZ/uOza4MGgx
        Ycpbbvh/7dBpA/TvmCvKAdN/IosLzXQsPm6ZyhgixKOtjyt67JaF6XfeMItK/4Fa
        5l+YbASxcAI7LBkuFkPtyNlPuk45KRTmv70JicVvJ9R/Ah/bkLMrafFGVgJWQfk8
        bLeXTm9Qz2D+btJQFYVELnhH2P0587Ph48MzB7NersKsLak6jeAz3O1My7vj4UtV
        TnVyqyyGcFJj464oI3kHk0zUdHyCli+C9nF6Ve7aJtK1b72qzClBBgf4bJ9lZ/sV
        0jmVDnOq01r0dZDw6GlzA1c56YyzlbWbefQ21eJCQb9X8nwI14DFqCcosEePXKq4
        BBXOb1kpqJkeDgnxOQ==
        =Hh8I
        -----END PGP PUBLIC KEY BLOCK-----

package_update: true
package_upgrade: false

packages:
  - curl
  - unzip
  - jq
  - python3-pip
  - sshpass
  - azure-cli
  - [packer, "1.13.1-1"]

runcmd:
  - apt-mark hold packer
  - python3 -m pip install --upgrade "ansible==6.7.0" "ansible-core>=2.13.7" "pywinrm>=0.4.3" "pypsrp>=0.5.0"
  - ansible --version
  - az --version
  - packer version
  - az login --identity
  - az storage blob download --account-name "${storage_account_name}" --container-name "${container_name}" --name "${file_name}" --file "/home/${vm_admin_user}/${file_name}" --auth-mode login
  - su - ${vm_admin_user} -c 'cd ~ && unzip "${file_name}" -d PAMonCloud_BYOI && rm -f "${file_name}"'
  - echo "Setup complete!"
