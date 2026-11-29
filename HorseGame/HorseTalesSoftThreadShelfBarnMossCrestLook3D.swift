import SceneKit
import UIKit

/// Soft HT SoftThreadShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThreadShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJZBBlooms(on: root)
        addJZBStems(on: root)
        addJZBLeaves(on: root)
        addJZBBees(on: root)
        addJZBDew(on: root)
        addJZBGrass(on: root)
        addJZBButterfly(on: root)
        addJZBStone(on: root)
        addJZBSoil(on: root)
        addJZBCloth(on: root)
        addJZBBase(on: root)
        addJZBShadow(on: root)
        polishSoftThreadShelfBarnMossCrestMaterials(on: root)
    }

    private static func addJZBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJZBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThreadShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZBStems(on root: SCNNode) {
        if root.childNode(withName: "htJZBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThreadShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJZBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThreadShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJZBBees(on root: SCNNode) {
        if root.childNode(withName: "htJZBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThreadShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZBDew(on root: SCNNode) {
        if root.childNode(withName: "htJZBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThreadShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJZBGrass(on root: SCNNode) {
        if root.childNode(withName: "htJZBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThreadShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJZBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJZBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThreadShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJZBStone(on root: SCNNode) {
        if root.childNode(withName: "htJZBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThreadShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJZBSoil(on root: SCNNode) {
        if root.childNode(withName: "htJZBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThreadShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZBCloth(on root: SCNNode) {
        if root.childNode(withName: "htJZBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThreadShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZBBase(on root: SCNNode) {
        if root.childNode(withName: "htJZBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThreadShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJZBShadow(on root: SCNNode) {
        if root.childNode(withName: "htJZBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJZBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThreadShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThreadShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
