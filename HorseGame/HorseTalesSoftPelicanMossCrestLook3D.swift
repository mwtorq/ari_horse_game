import SceneKit
import UIKit

/// Soft HT SoftPelicanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPelicanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHauBlooms(on: root)
        addHauStems(on: root)
        addHauLeaves(on: root)
        addHauBees(on: root)
        addHauDew(on: root)
        addHauGrass(on: root)
        addHauButterfly(on: root)
        addHauStone(on: root)
        addHauSoil(on: root)
        addHauCloth(on: root)
        addHauBase(on: root)
        addHauShadow(on: root)
        polishSoftPelicanMossCrestMaterials(on: root)
    }

    private static func addHauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHauBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPelicanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHauStems(on root: SCNNode) {
        if root.childNode(withName: "htHauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHauStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPelicanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHauLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPelicanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHauBees(on root: SCNNode) {
        if root.childNode(withName: "htHauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHauBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPelicanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHauDew(on root: SCNNode) {
        if root.childNode(withName: "htHauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHauDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPelicanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHauGrass(on root: SCNNode) {
        if root.childNode(withName: "htHauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHauGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPelicanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHauButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPelicanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHauStone(on root: SCNNode) {
        if root.childNode(withName: "htHauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHauStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPelicanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHauSoil(on root: SCNNode) {
        if root.childNode(withName: "htHauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHauSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPelicanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHauCloth(on root: SCNNode) {
        if root.childNode(withName: "htHauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHauCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPelicanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHauBase(on root: SCNNode) {
        if root.childNode(withName: "htHauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHauBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPelicanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHauShadow(on root: SCNNode) {
        if root.childNode(withName: "htHauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHauShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPelicanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPelicanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
