%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a11).
ptarc(p4,t2,a10).
ptarc(p4,t2,a0).
ptarcb(p4,t2,a7,a9).
ptarc(p5,t0,a7).
ptarc(p5,t0,a11).
ptarc(p7,t0,a4).
ptarc(p7,t0,a8).
ptarc(p8,t0,a10).
ptarcb(p8,t0,a3,a5).
ptarc(p9,t3,a8).
tparc(t0,p2,a7).
tparc(t0,p2,a11).
tparc(t0,p3,a10).
tparc(t0,p9,a4).
tparc(t0,p9,a8).
tparcb(t0,p9,a3,a5).
tparc(t1,p4,a11).
tparcb(t2,p5,a7,a9).
tparc(t2,p7,a0).
tparc(t2,p8,a10).
tparc(t3,p6,a8).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a6,0).
holds(p4,a0,0).
holds(p4,a10,0).
holds(p7,a4,0).
holds(p7,a8,0).
holdsbonds(p4,a7,a9,0).
holdsbonds(p8,a3,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
