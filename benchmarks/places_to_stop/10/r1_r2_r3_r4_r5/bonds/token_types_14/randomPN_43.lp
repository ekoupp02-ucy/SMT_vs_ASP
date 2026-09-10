%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t4,a11).
ptarc(p0,t4,a6).
ptarc(p2,t1,a0).
ptarc(p2,t1,a8).
ptarc(p2,t1,a3).
ptarc(p2,t1,a2).
ptarcb(p3,t2,a12,a2).
ptarc(p5,t3,a2).
ptarc(p5,t5,a8).
ptarc(p8,t6,a12).
ptarcb(p9,t0,a11,a6).
tparcb(t0,p6,a11,a6).
tparc(t1,p1,a3).
tparc(t1,p1,a0).
tparc(t1,p5,a2).
tparc(t1,p5,a8).
tparcb(t2,p8,a12,a2).
tparc(t3,p4,a2).
tparc(t4,p9,a11).
tparc(t4,p7,a6).
tparc(t5,p4,a8).
tparc(t6,p2,a12).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a13,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a7,0).
holds(p0,a9,0).
holds(p2,a0,0).
holds(p2,a3,0).
holds(p2,a8,0).
holdsbonds(p3,a12,a2,0).
holdsbonds(p9,a11,a6,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
