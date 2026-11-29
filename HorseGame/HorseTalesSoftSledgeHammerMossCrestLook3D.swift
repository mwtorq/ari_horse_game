import SceneKit
import UIKit

/// Soft HT SoftSledgeHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSledgeHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDAHBlooms(on: root)
        addDAHStems(on: root)
        addDAHLeaves(on: root)
        addDAHBees(on: root)
        addDAHDew(on: root)
        addDAHGrass(on: root)
        addDAHButterfly(on: root)
        addDAHStone(on: root)
        addDAHSoil(on: root)
        addDAHCloth(on: root)
        addDAHBase(on: root)
        addDAHShadow(on: root)
        polishSoftSledgeHammerMossCrestMaterials(on: root)
    }

    private static func addDAHBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDAHBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAHBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSledgeHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAHStems(on root: SCNNode) {
        if root.childNode(withName: "htDAHStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAHStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSledgeHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAHLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDAHLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAHLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSledgeHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDAHBees(on root: SCNNode) {
        if root.childNode(withName: "htDAHBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAHBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSledgeHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAHDew(on root: SCNNode) {
        if root.childNode(withName: "htDAHDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAHDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSledgeHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDAHGrass(on root: SCNNode) {
        if root.childNode(withName: "htDAHGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAHGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSledgeHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDAHButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDAHButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAHButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSledgeHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDAHStone(on root: SCNNode) {
        if root.childNode(withName: "htDAHStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAHStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSledgeHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDAHSoil(on root: SCNNode) {
        if root.childNode(withName: "htDAHSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAHSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSledgeHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAHCloth(on root: SCNNode) {
        if root.childNode(withName: "htDAHCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAHCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSledgeHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAHBase(on root: SCNNode) {
        if root.childNode(withName: "htDAHBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAHBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSledgeHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDAHShadow(on root: SCNNode) {
        if root.childNode(withName: "htDAHShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDAHShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSledgeHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSledgeHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
