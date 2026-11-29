import SceneKit
import UIKit

/// Soft HT SoftFritillaryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFritillaryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWneBlooms(on: root)
        addWneStems(on: root)
        addWneLeaves(on: root)
        addWneBees(on: root)
        addWneDew(on: root)
        addWneGrass(on: root)
        addWneButterfly(on: root)
        addWneStone(on: root)
        addWneSoil(on: root)
        addWneCloth(on: root)
        addWneBase(on: root)
        addWneShadow(on: root)
        polishSoftFritillaryMossCrestMaterials(on: root)
    }

    private static func addWneBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWneBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWneBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFritillaryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWneStems(on root: SCNNode) {
        if root.childNode(withName: "htWneStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWneStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFritillaryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWneLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWneLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWneLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFritillaryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWneBees(on root: SCNNode) {
        if root.childNode(withName: "htWneBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWneBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFritillaryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWneDew(on root: SCNNode) {
        if root.childNode(withName: "htWneDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWneDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFritillaryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWneGrass(on root: SCNNode) {
        if root.childNode(withName: "htWneGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWneGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFritillaryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWneButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWneButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWneButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFritillaryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWneStone(on root: SCNNode) {
        if root.childNode(withName: "htWneStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWneStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFritillaryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWneSoil(on root: SCNNode) {
        if root.childNode(withName: "htWneSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWneSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFritillaryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWneCloth(on root: SCNNode) {
        if root.childNode(withName: "htWneCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWneCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFritillaryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWneBase(on root: SCNNode) {
        if root.childNode(withName: "htWneBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWneBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFritillaryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWneShadow(on root: SCNNode) {
        if root.childNode(withName: "htWneShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWneShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFritillaryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFritillaryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
