import SceneKit
import UIKit

/// Soft HT SoftFoalToyBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoalToyBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCZBlooms(on: root)
        addGCZStems(on: root)
        addGCZLeaves(on: root)
        addGCZBees(on: root)
        addGCZDew(on: root)
        addGCZGrass(on: root)
        addGCZButterfly(on: root)
        addGCZStone(on: root)
        addGCZSoil(on: root)
        addGCZCloth(on: root)
        addGCZBase(on: root)
        addGCZShadow(on: root)
        polishSoftFoalToyBarnMossCrestMaterials(on: root)
    }

    private static func addGCZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoalToyBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCZStems(on root: SCNNode) {
        if root.childNode(withName: "htGCZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoalToyBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoalToyBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCZBees(on root: SCNNode) {
        if root.childNode(withName: "htGCZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoalToyBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCZDew(on root: SCNNode) {
        if root.childNode(withName: "htGCZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoalToyBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCZGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoalToyBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoalToyBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCZStone(on root: SCNNode) {
        if root.childNode(withName: "htGCZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoalToyBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCZSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFoalToyBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCZCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFoalToyBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCZBase(on root: SCNNode) {
        if root.childNode(withName: "htGCZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFoalToyBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCZShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFoalToyBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoalToyBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
