%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%  TOKEN & BOND DISTRIBUTION %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            ARCS             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
ptarcb(p0,t0,a0,a1).
ptarcb(p0,t2,a0,a1).
ptarcb(p0,t4,a0,a1).
ptarc(p2,t5,a0).
ptarcb(p4,t1,a0,a1).
ptarc(p5,t3,a0).
ptarc(p7,t7,a1).
ptarc(p8,t6,a1).
ptarc(p9,t5,a1).
tparcb(t0,p7,a0,a1).
tparcb(t1,p1,a0,a1).
tparcb(t2,p9,a0,a1).
tparc(t3,p4,a0).
tparcb(t4,p3,a0,a1).
tparc(t5,p5,a1).
tparc(t5,p5,a0).
tparc(t6,p1,a1).
tparc(t7,p8,a1).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%       INITIAL MARKING       %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
holdsbonds(p0,a0,a1,0).
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%            TIME             %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
