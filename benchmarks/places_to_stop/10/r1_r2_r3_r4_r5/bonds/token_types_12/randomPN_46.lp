%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a9).
ptarc(p2,t0,a7).
ptarc(p2,t0,a1).
ptarc(p2,t0,a4).
ptarc(p2,t0,a0).
ptarc(p3,t2,a5).
ptarc(p3,t2,a2).
ptarcb(p3,t2,a1,a7).
ptarc(p5,t0,a2).
ptarc(p5,t0,a10).
ptarc(p6,t1,a4).
ptarcb(p8,t3,a2,a5).
ptarcb(p8,t4,a1,a7).
tparc(t0,p1,a7).
tparc(t0,p1,a1).
tparc(t0,p7,a2).
tparc(t0,p7,a0).
tparc(t0,p9,a4).
tparc(t0,p9,a10).
tparc(t1,p3,a4).
tparc(t2,p4,a2).
tparcb(t2,p8,a1,a7).
tparcb(t2,p8,a1,a5).
tparcb(t3,p5,a2,a5).
tparcb(t4,p5,a1,a7).
tparc(t5,p6,a9).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a11,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p2,a0,0).
holds(p2,a4,0).
holds(p5,a10,0).
holdsbonds(p3,a1,a7,0).
holdsbonds(p8,a2,a5,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
