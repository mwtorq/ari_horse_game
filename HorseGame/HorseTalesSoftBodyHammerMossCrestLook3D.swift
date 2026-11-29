import SceneKit
import UIKit

/// Soft HT SoftBodyHammerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBodyHammerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETPBlooms(on: root)
        addETPStems(on: root)
        addETPLeaves(on: root)
        addETPBees(on: root)
        addETPDew(on: root)
        addETPGrass(on: root)
        addETPButterfly(on: root)
        addETPStone(on: root)
        addETPSoil(on: root)
        addETPCloth(on: root)
        addETPBase(on: root)
        addETPShadow(on: root)
        polishSoftBodyHammerMossCrestMaterials(on: root)
    }

    private static func addETPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETPBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softBodyHammerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETPStems(on root: SCNNode) {
        if root.childNode(withName: "htETPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETPStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softBodyHammerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETPLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softBodyHammerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETPBees(on root: SCNNode) {
        if root.childNode(withName: "htETPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETPBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softBodyHammerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETPDew(on root: SCNNode) {
        if root.childNode(withName: "htETPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETPDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softBodyHammerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETPGrass(on root: SCNNode) {
        if root.childNode(withName: "htETPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETPGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softBodyHammerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETPButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softBodyHammerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETPStone(on root: SCNNode) {
        if root.childNode(withName: "htETPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETPStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softBodyHammerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETPSoil(on root: SCNNode) {
        if root.childNode(withName: "htETPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETPSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBodyHammerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETPCloth(on root: SCNNode) {
        if root.childNode(withName: "htETPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETPCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBodyHammerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETPBase(on root: SCNNode) {
        if root.childNode(withName: "htETPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETPBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBodyHammerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETPShadow(on root: SCNNode) {
        if root.childNode(withName: "htETPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETPShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softBodyHammerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBodyHammerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
