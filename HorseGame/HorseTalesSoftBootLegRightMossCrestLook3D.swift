import SceneKit
import UIKit

/// Soft HT SoftBootLegRightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootLegRightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHTPBlooms(on: root)
        addHTPStems(on: root)
        addHTPLeaves(on: root)
        addHTPBees(on: root)
        addHTPDew(on: root)
        addHTPGrass(on: root)
        addHTPButterfly(on: root)
        addHTPStone(on: root)
        addHTPSoil(on: root)
        addHTPCloth(on: root)
        addHTPBase(on: root)
        addHTPShadow(on: root)
        polishSoftBootLegRightMossCrestMaterials(on: root)
    }

    private static func addHTPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHTPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootLegRightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTPStems(on root: SCNNode) {
        if root.childNode(withName: "htHTPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootLegRightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHTPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootLegRightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHTPBees(on root: SCNNode) {
        if root.childNode(withName: "htHTPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootLegRightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTPDew(on root: SCNNode) {
        if root.childNode(withName: "htHTPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootLegRightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHTPGrass(on root: SCNNode) {
        if root.childNode(withName: "htHTPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootLegRightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHTPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHTPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootLegRightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHTPStone(on root: SCNNode) {
        if root.childNode(withName: "htHTPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootLegRightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHTPSoil(on root: SCNNode) {
        if root.childNode(withName: "htHTPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootLegRightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTPCloth(on root: SCNNode) {
        if root.childNode(withName: "htHTPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootLegRightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTPBase(on root: SCNNode) {
        if root.childNode(withName: "htHTPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootLegRightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHTPShadow(on root: SCNNode) {
        if root.childNode(withName: "htHTPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHTPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBootLegRightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootLegRightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
