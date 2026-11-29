import SceneKit
import UIKit

/// Soft HT SoftDogwoodBerryMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDogwoodBerryMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addUlwBlooms(on: root)
        addUlwStems(on: root)
        addUlwLeaves(on: root)
        addUlwBees(on: root)
        addUlwDew(on: root)
        addUlwGrass(on: root)
        addUlwButterfly(on: root)
        addUlwStone(on: root)
        addUlwSoil(on: root)
        addUlwCloth(on: root)
        addUlwBase(on: root)
        addUlwShadow(on: root)
        polishSoftDogwoodBerryMossCrestMaterials(on: root)
    }

    private static func addUlwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htUlwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUlwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDogwoodBerryMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUlwStems(on root: SCNNode) {
        if root.childNode(withName: "htUlwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUlwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDogwoodBerryMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUlwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htUlwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUlwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDogwoodBerryMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addUlwBees(on root: SCNNode) {
        if root.childNode(withName: "htUlwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUlwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDogwoodBerryMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUlwDew(on root: SCNNode) {
        if root.childNode(withName: "htUlwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUlwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDogwoodBerryMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addUlwGrass(on root: SCNNode) {
        if root.childNode(withName: "htUlwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUlwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDogwoodBerryMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addUlwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htUlwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUlwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDogwoodBerryMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addUlwStone(on root: SCNNode) {
        if root.childNode(withName: "htUlwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUlwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDogwoodBerryMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addUlwSoil(on root: SCNNode) {
        if root.childNode(withName: "htUlwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUlwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDogwoodBerryMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUlwCloth(on root: SCNNode) {
        if root.childNode(withName: "htUlwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUlwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDogwoodBerryMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUlwBase(on root: SCNNode) {
        if root.childNode(withName: "htUlwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUlwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDogwoodBerryMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addUlwShadow(on root: SCNNode) {
        if root.childNode(withName: "htUlwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htUlwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDogwoodBerryMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDogwoodBerryMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
