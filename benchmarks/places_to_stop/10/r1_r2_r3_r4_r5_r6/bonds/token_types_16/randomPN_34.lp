%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t1,a5).
ptarc(p3,t2,a0).
ptarc(p3,t2,a15).
ptarc(p3,t2,a12).
ptarc(p4,t0,a12).
ptarc(p5,t0,a0).
ptarcb(p5,t0,a13,a15).
ptarc(p6,t3,a5).
ptarc(p7,t4,a12).
ptarc(p8,t5,a13).
ptarc(p9,t4,a15).
tparcb(t0,p9,a13,a15).
tparcb(t0,p7,a0,a12).
tparc(t1,p6,a5).
tparcb(t2,p4,a12,a15).
tparc(t2,p5,a0).
tparc(t3,p3,a5).
tparcb(t4,p1,a12,a15).
tparc(t5,p2,a13).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a1,0).
holds(p0,a10,0).
holds(p0,a11,0).
holds(p0,a14,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a4,0).
holds(p0,a5,0).
holds(p0,a6,0).
holds(p0,a7,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p3,a0,0).
holds(p3,a12,0).
holdsbonds(p5,a13,a15,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
