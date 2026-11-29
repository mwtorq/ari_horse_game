import SceneKit
import UIKit

/// Soft HT SoftFenceWarningMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceWarningMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGVPBlooms(on: root)
        addGVPStems(on: root)
        addGVPLeaves(on: root)
        addGVPBees(on: root)
        addGVPDew(on: root)
        addGVPGrass(on: root)
        addGVPButterfly(on: root)
        addGVPStone(on: root)
        addGVPSoil(on: root)
        addGVPCloth(on: root)
        addGVPBase(on: root)
        addGVPShadow(on: root)
        polishSoftFenceWarningMossCrestMaterials(on: root)
    }

    private static func addGVPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGVPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVPBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceWarningMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVPStems(on root: SCNNode) {
        if root.childNode(withName: "htGVPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVPStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceWarningMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGVPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVPLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceWarningMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGVPBees(on root: SCNNode) {
        if root.childNode(withName: "htGVPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVPBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceWarningMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVPDew(on root: SCNNode) {
        if root.childNode(withName: "htGVPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVPDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceWarningMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGVPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGVPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVPGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceWarningMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGVPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGVPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVPButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceWarningMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGVPStone(on root: SCNNode) {
        if root.childNode(withName: "htGVPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVPStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceWarningMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGVPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGVPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVPSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceWarningMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGVPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVPCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceWarningMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVPBase(on root: SCNNode) {
        if root.childNode(withName: "htGVPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVPBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceWarningMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGVPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGVPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGVPShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFenceWarningMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceWarningMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
