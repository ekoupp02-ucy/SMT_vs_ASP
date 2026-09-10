%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t4,a11,a9).
ptarc(p2,t5,a7).
ptarc(p3,t0,a8).
ptarcb(p3,t0,a6,a7).
ptarc(p4,t2,a9).
ptarc(p5,t2,a11).
ptarcb(p6,t3,a3,a5).
ptarcb(p8,t1,a4,a8).
ptarc(p8,t5,a1).
ptarc(p9,t6,a6).
tparc(t0,p2,a8).
tparcb(t0,p9,a6,a7).
tparcb(t1,p1,a4,a8).
tparc(t2,p3,a9).
tparc(t2,p3,a11).
tparcb(t3,p7,a3,a5).
tparcb(t4,p5,a11,a9).
tparcb(t5,p6,a1,a7).
tparc(t6,p8,a6).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holds(p0,a0,0).
holds(p0,a10,0).
holds(p0,a2,0).
holds(p8,a1,0).
holdsbonds(p0,a11,a9,0).
holdsbonds(p3,a6,a7,0).
holdsbonds(p6,a3,a5,0).
holdsbonds(p8,a4,a8,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
