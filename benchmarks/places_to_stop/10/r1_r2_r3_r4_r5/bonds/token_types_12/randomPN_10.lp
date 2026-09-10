%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t5,a11).
ptarcb(p0,t5,a7,a9).
ptarc(p2,t2,a7).
ptarc(p4,t0,a10).
ptarcb(p4,t0,a0,a3).
ptarc(p5,t3,a10).
ptarc(p5,t3,a3).
ptarc(p5,t4,a6).
ptarc(p5,t4,a7).
ptarc(p7,t1,a11).
ptarc(p8,t6,a7).
ptarc(p9,t1,a7).
tparcb(t0,p5,a0,a3).
tparcb(t0,p5,a0,a10).
tparc(t1,p2,a11).
tparc(t1,p2,a7).
tparc(t2,p4,a7).
tparc(t3,p6,a10).
tparc(t3,p8,a3).
tparc(t4,p6,a6).
tparc(t4,p8,a7).
tparc(t5,p7,a11).
tparcb(t5,p9,a7,a9).
tparc(t6,p3,a7).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a11,0).
holds(p0,a2,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a8,0).
holds(p4,a10,0).
holds(p5,a6,0).
holdsbonds(p0,a7,a9,0).
holdsbonds(p4,a0,a3,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
