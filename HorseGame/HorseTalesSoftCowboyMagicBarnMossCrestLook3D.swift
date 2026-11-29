import SceneKit
import UIKit

/// Soft HT SoftCowboyMagicBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCowboyMagicBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGBBlooms(on: root)
        addFGBStems(on: root)
        addFGBLeaves(on: root)
        addFGBBees(on: root)
        addFGBDew(on: root)
        addFGBGrass(on: root)
        addFGBButterfly(on: root)
        addFGBStone(on: root)
        addFGBSoil(on: root)
        addFGBCloth(on: root)
        addFGBBase(on: root)
        addFGBShadow(on: root)
        polishSoftCowboyMagicBarnMossCrestMaterials(on: root)
    }

    private static func addFGBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGBBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softCowboyMagicBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGBStems(on root: SCNNode) {
        if root.childNode(withName: "htFGBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGBStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softCowboyMagicBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGBLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softCowboyMagicBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGBBees(on root: SCNNode) {
        if root.childNode(withName: "htFGBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGBBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softCowboyMagicBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGBDew(on root: SCNNode) {
        if root.childNode(withName: "htFGBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGBDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softCowboyMagicBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGBGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGBGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softCowboyMagicBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGBButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softCowboyMagicBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGBStone(on root: SCNNode) {
        if root.childNode(withName: "htFGBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGBStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softCowboyMagicBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGBSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGBSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCowboyMagicBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGBCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGBCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCowboyMagicBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGBBase(on root: SCNNode) {
        if root.childNode(withName: "htFGBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGBBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCowboyMagicBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGBShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGBShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softCowboyMagicBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCowboyMagicBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
