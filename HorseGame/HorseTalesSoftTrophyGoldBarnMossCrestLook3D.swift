import SceneKit
import UIKit

/// Soft HT SoftTrophyGoldBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyGoldBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPRBlooms(on: root)
        addIPRStems(on: root)
        addIPRLeaves(on: root)
        addIPRBees(on: root)
        addIPRDew(on: root)
        addIPRGrass(on: root)
        addIPRButterfly(on: root)
        addIPRStone(on: root)
        addIPRSoil(on: root)
        addIPRCloth(on: root)
        addIPRBase(on: root)
        addIPRShadow(on: root)
        polishSoftTrophyGoldBarnMossCrestMaterials(on: root)
    }

    private static func addIPRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyGoldBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPRStems(on root: SCNNode) {
        if root.childNode(withName: "htIPRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyGoldBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyGoldBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPRBees(on root: SCNNode) {
        if root.childNode(withName: "htIPRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyGoldBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPRDew(on root: SCNNode) {
        if root.childNode(withName: "htIPRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyGoldBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyGoldBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyGoldBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPRStone(on root: SCNNode) {
        if root.childNode(withName: "htIPRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyGoldBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIPRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyGoldBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIPRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyGoldBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPRBase(on root: SCNNode) {
        if root.childNode(withName: "htIPRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyGoldBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softTrophyGoldBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyGoldBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
