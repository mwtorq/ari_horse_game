import SceneKit
import UIKit

/// Soft HT SoftSoftSnowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoftSnowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRauBlooms(on: root)
        addRauStems(on: root)
        addRauLeaves(on: root)
        addRauBees(on: root)
        addRauDew(on: root)
        addRauGrass(on: root)
        addRauButterfly(on: root)
        addRauStone(on: root)
        addRauSoil(on: root)
        addRauCloth(on: root)
        addRauBase(on: root)
        addRauShadow(on: root)
        polishSoftSoftSnowMossCrestMaterials(on: root)
    }

    private static func addRauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRauBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoftSnowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRauStems(on root: SCNNode) {
        if root.childNode(withName: "htRauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRauStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoftSnowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRauLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoftSnowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRauBees(on root: SCNNode) {
        if root.childNode(withName: "htRauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRauBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoftSnowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRauDew(on root: SCNNode) {
        if root.childNode(withName: "htRauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRauDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoftSnowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRauGrass(on root: SCNNode) {
        if root.childNode(withName: "htRauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRauGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoftSnowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRauButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoftSnowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRauStone(on root: SCNNode) {
        if root.childNode(withName: "htRauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRauStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoftSnowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRauSoil(on root: SCNNode) {
        if root.childNode(withName: "htRauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRauSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoftSnowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRauCloth(on root: SCNNode) {
        if root.childNode(withName: "htRauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRauCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoftSnowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRauBase(on root: SCNNode) {
        if root.childNode(withName: "htRauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRauBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoftSnowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRauShadow(on root: SCNNode) {
        if root.childNode(withName: "htRauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRauShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoftSnowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoftSnowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
