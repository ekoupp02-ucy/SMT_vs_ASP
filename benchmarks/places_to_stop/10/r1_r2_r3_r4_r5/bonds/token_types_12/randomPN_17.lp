%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t1,a4,a8).
ptarc(p2,t2,a8).
ptarc(p4,t0,a7).
ptarcb(p4,t0,a5,a8).
ptarc(p5,t5,a7).
ptarc(p6,t4,a8).
ptarc(p7,t2,a4).
ptarc(p8,t3,a6).
ptarc(p9,t6,a6).
tparcb(t0,p3,a5,a8).
tparc(t0,p5,a7).
tparcb(t1,p7,a4,a8).
tparcb(t2,p6,a4,a8).
tparc(t3,p9,a6).
tparc(t4,p4,a8).
tparc(t5,p8,a7).
tparc(t6,p1,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a9,0).
holds(p4,a7,0).
holds(p8,a6,0).
holdsbonds(p4,a5,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
