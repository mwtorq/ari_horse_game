import SceneKit
import UIKit

/// Soft HT SoftFenceWarningSignMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFenceWarningSignMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXPBlooms(on: root)
        addFXPStems(on: root)
        addFXPLeaves(on: root)
        addFXPBees(on: root)
        addFXPDew(on: root)
        addFXPGrass(on: root)
        addFXPButterfly(on: root)
        addFXPStone(on: root)
        addFXPSoil(on: root)
        addFXPCloth(on: root)
        addFXPBase(on: root)
        addFXPShadow(on: root)
        polishSoftFenceWarningSignMossCrestMaterials(on: root)
    }

    private static func addFXPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFenceWarningSignMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXPStems(on root: SCNNode) {
        if root.childNode(withName: "htFXPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFenceWarningSignMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFenceWarningSignMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXPBees(on root: SCNNode) {
        if root.childNode(withName: "htFXPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFenceWarningSignMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXPDew(on root: SCNNode) {
        if root.childNode(withName: "htFXPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFenceWarningSignMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFenceWarningSignMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFenceWarningSignMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXPStone(on root: SCNNode) {
        if root.childNode(withName: "htFXPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFenceWarningSignMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceWarningSignMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceWarningSignMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXPBase(on root: SCNNode) {
        if root.childNode(withName: "htFXPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceWarningSignMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFenceWarningSignMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFenceWarningSignMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
