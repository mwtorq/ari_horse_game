import SceneKit
import UIKit

/// Soft HT SoftDogwood accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDogwoodLook3D {

    static func applyAll(on root: SCNNode) {
        addSdwBlooms(on: root)
        addSdwStems(on: root)
        addSdwLeaves(on: root)
        addSdwBees(on: root)
        addSdwDew(on: root)
        addSdwGrass(on: root)
        addSdwButterfly(on: root)
        addSdwStone(on: root)
        addSdwSoil(on: root)
        addSdwCloth(on: root)
        addSdwBase(on: root)
        addSdwShadow(on: root)
        polishSoftDogwoodMaterials(on: root)
    }

    private static func addSdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htSdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdwBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softDogwoodBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdwStems(on root: SCNNode) {
        if root.childNode(withName: "htSdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdwStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softDogwoodStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htSdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdwLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softDogwoodLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addSdwBees(on root: SCNNode) {
        if root.childNode(withName: "htSdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdwBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softDogwoodBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdwDew(on root: SCNNode) {
        if root.childNode(withName: "htSdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdwDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softDogwoodDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addSdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htSdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdwGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softDogwoodGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addSdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htSdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdwButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softDogwoodButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addSdwStone(on root: SCNNode) {
        if root.childNode(withName: "htSdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdwStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softDogwoodStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addSdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htSdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdwSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDogwoodSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htSdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdwCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDogwoodCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdwBase(on root: SCNNode) {
        if root.childNode(withName: "htSdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdwBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDogwoodBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addSdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htSdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htSdwShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softDogwoodShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDogwoodMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
