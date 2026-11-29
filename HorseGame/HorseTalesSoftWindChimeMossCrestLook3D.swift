import SceneKit
import UIKit

/// Soft HT SoftWindChimeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWindChimeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRaeBlooms(on: root)
        addRaeStems(on: root)
        addRaeLeaves(on: root)
        addRaeBees(on: root)
        addRaeDew(on: root)
        addRaeGrass(on: root)
        addRaeButterfly(on: root)
        addRaeStone(on: root)
        addRaeSoil(on: root)
        addRaeCloth(on: root)
        addRaeBase(on: root)
        addRaeShadow(on: root)
        polishSoftWindChimeMossCrestMaterials(on: root)
    }

    private static func addRaeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRaeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaeBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softWindChimeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRaeStems(on root: SCNNode) {
        if root.childNode(withName: "htRaeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaeStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softWindChimeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRaeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRaeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaeLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softWindChimeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRaeBees(on root: SCNNode) {
        if root.childNode(withName: "htRaeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaeBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softWindChimeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRaeDew(on root: SCNNode) {
        if root.childNode(withName: "htRaeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaeDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softWindChimeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRaeGrass(on root: SCNNode) {
        if root.childNode(withName: "htRaeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaeGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softWindChimeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRaeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRaeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaeButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softWindChimeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRaeStone(on root: SCNNode) {
        if root.childNode(withName: "htRaeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaeStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softWindChimeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRaeSoil(on root: SCNNode) {
        if root.childNode(withName: "htRaeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaeSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindChimeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRaeCloth(on root: SCNNode) {
        if root.childNode(withName: "htRaeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaeCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindChimeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRaeBase(on root: SCNNode) {
        if root.childNode(withName: "htRaeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaeBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindChimeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRaeShadow(on root: SCNNode) {
        if root.childNode(withName: "htRaeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRaeShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softWindChimeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWindChimeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
