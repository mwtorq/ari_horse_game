import SceneKit
import UIKit

/// Soft HT SoftAwardGreenBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAwardGreenBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJABBlooms(on: root)
        addJABStems(on: root)
        addJABLeaves(on: root)
        addJABBees(on: root)
        addJABDew(on: root)
        addJABGrass(on: root)
        addJABButterfly(on: root)
        addJABStone(on: root)
        addJABSoil(on: root)
        addJABCloth(on: root)
        addJABBase(on: root)
        addJABShadow(on: root)
        polishSoftAwardGreenBarnMossCrestMaterials(on: root)
    }

    private static func addJABBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJABBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJABBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAwardGreenBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJABStems(on root: SCNNode) {
        if root.childNode(withName: "htJABStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJABStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAwardGreenBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJABLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJABLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJABLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAwardGreenBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJABBees(on root: SCNNode) {
        if root.childNode(withName: "htJABBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJABBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAwardGreenBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJABDew(on root: SCNNode) {
        if root.childNode(withName: "htJABDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJABDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAwardGreenBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJABGrass(on root: SCNNode) {
        if root.childNode(withName: "htJABGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJABGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAwardGreenBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJABButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJABButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJABButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAwardGreenBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJABStone(on root: SCNNode) {
        if root.childNode(withName: "htJABStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJABStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAwardGreenBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJABSoil(on root: SCNNode) {
        if root.childNode(withName: "htJABSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJABSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAwardGreenBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJABCloth(on root: SCNNode) {
        if root.childNode(withName: "htJABCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJABCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAwardGreenBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJABBase(on root: SCNNode) {
        if root.childNode(withName: "htJABBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJABBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAwardGreenBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJABShadow(on root: SCNNode) {
        if root.childNode(withName: "htJABShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJABShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAwardGreenBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAwardGreenBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
