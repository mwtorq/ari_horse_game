import SceneKit
import UIKit

/// Soft HT SoftEdgeTrayBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEdgeTrayBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKKTBlooms(on: root)
        addKKTStems(on: root)
        addKKTLeaves(on: root)
        addKKTBees(on: root)
        addKKTDew(on: root)
        addKKTGrass(on: root)
        addKKTButterfly(on: root)
        addKKTStone(on: root)
        addKKTSoil(on: root)
        addKKTCloth(on: root)
        addKKTBase(on: root)
        addKKTShadow(on: root)
        polishSoftEdgeTrayBarnMossCrestMaterials(on: root)
    }

    private static func addKKTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKKTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softEdgeTrayBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKTStems(on root: SCNNode) {
        if root.childNode(withName: "htKKTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softEdgeTrayBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKKTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softEdgeTrayBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKKTBees(on root: SCNNode) {
        if root.childNode(withName: "htKKTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softEdgeTrayBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKTDew(on root: SCNNode) {
        if root.childNode(withName: "htKKTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softEdgeTrayBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKKTGrass(on root: SCNNode) {
        if root.childNode(withName: "htKKTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softEdgeTrayBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKKTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKKTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softEdgeTrayBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKKTStone(on root: SCNNode) {
        if root.childNode(withName: "htKKTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softEdgeTrayBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKKTSoil(on root: SCNNode) {
        if root.childNode(withName: "htKKTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeTrayBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKTCloth(on root: SCNNode) {
        if root.childNode(withName: "htKKTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeTrayBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKTBase(on root: SCNNode) {
        if root.childNode(withName: "htKKTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeTrayBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKKTShadow(on root: SCNNode) {
        if root.childNode(withName: "htKKTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKKTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softEdgeTrayBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEdgeTrayBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
