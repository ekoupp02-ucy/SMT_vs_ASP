%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarc(p0,t2,a15).
ptarc(p3,t1,a7).
ptarc(p4,t0,a11).
ptarc(p5,t3,a11).
ptarcb(p5,t3,a5,a7).
ptarc(p5,t5,a12).
ptarcb(p5,t5,a10,a4).
ptarc(p6,t4,a15).
ptarc(p7,t0,a10).
ptarc(p8,t6,a10).
ptarc(p9,t7,a11).
tparc(t0,p8,a10).
tparc(t0,p9,a11).
tparc(t1,p2,a7).
tparc(t2,p6,a15).
tparcb(t3,p4,a5,a7).
tparcb(t3,p4,a11,a7).
tparc(t4,p5,a15).
tparcb(t5,p7,a10,a4).
tparc(t5,p4,a12).
tparc(t6,p1,a10).
tparc(t7,p3,a11).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a1,0).
holds(p0,a13,0).
holds(p0,a14,0).
holds(p0,a15,0).
holds(p0,a2,0).
holds(p0,a3,0).
holds(p0,a6,0).
holds(p0,a8,0).
holds(p0,a9,0).
holds(p4,a11,0).
holds(p5,a12,0).
holdsbonds(p5,a10,a4,0).
holdsbonds(p5,a5,a7,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
