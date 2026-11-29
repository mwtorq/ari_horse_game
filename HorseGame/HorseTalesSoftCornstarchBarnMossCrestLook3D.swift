import SceneKit
import UIKit

/// Soft HT SoftCornstarchBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCornstarchBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTBBlooms(on: root)
        addFTBStems(on: root)
        addFTBLeaves(on: root)
        addFTBBees(on: root)
        addFTBDew(on: root)
        addFTBGrass(on: root)
        addFTBButterfly(on: root)
        addFTBStone(on: root)
        addFTBSoil(on: root)
        addFTBCloth(on: root)
        addFTBBase(on: root)
        addFTBShadow(on: root)
        polishSoftCornstarchBarnMossCrestMaterials(on: root)
    }

    private static func addFTBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTBBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softCornstarchBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTBStems(on root: SCNNode) {
        if root.childNode(withName: "htFTBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTBStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softCornstarchBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTBLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softCornstarchBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTBBees(on root: SCNNode) {
        if root.childNode(withName: "htFTBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTBBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softCornstarchBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTBDew(on root: SCNNode) {
        if root.childNode(withName: "htFTBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTBDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softCornstarchBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTBGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softCornstarchBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTBButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softCornstarchBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTBStone(on root: SCNNode) {
        if root.childNode(withName: "htFTBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTBStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softCornstarchBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTBSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCornstarchBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTBCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCornstarchBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTBBase(on root: SCNNode) {
        if root.childNode(withName: "htFTBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTBBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCornstarchBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTBShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softCornstarchBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCornstarchBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
