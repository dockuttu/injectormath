# injectormath.com

InjectorMath: dosing math for licensed injectors. Free toxin mixing calculator now; Pro ($1.99/mo or $19.99/yr) adds units by area, GLP-1 mg-to-syringe units, sermorelin/NAD+ and peptides with FDA compounding status, clinic protocols.

- Static site in `bundle/site/`, served by nginx behind Traefik on the Hostinger VPS (srv1114812, 31.97.135.220).
- One-time VPS setup: `git clone https://github.com/dockuttu/injectormath.git /root/injectormath-src && cd /root/injectormath-src && ./deploy.sh`, then add `/root/injectormath-src` to the `for src in …` line of `/root/autodeploy.sh`.
- DNS: `A @ 31.97.135.220` and `A www 31.97.135.220`.
- Separate brand from Serene Med Spa on purpose (keeps Serene's LegitScript peptide statements clean).
