import SceneKit
import UIKit

/// Soft HT TrumpetVine accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesTrumpetVineLook3D {

    static func applyAll(on root: SCNNode) {
        addTruBlooms(on: root)
        addTruStems(on: root)
        addTruLeaves(on: root)
        addTruBees(on: root)
        addTruDew(on: root)
        addTruGrass(on: root)
        addTruButterfly(on: root)
        addTruStone(on: root)
        addTruSoil(on: root)
        addTruCloth(on: root)
        addTruBase(on: root)
        addTruShadow(on: root)
        polishTrumpetVineMaterials(on: root)
    }

    private static func addTruBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTruBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTruBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.trumpetVineBloom(index: i)
            b.position = SCNVector3(p.x + 1.1 + Float(i % 4) * 0.12, 0.3, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTruStems(on root: SCNNode) {
        if root.childNode(withName: "htTruStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTruStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let s = GeometryKit3D.trumpetVineStem(index: i)
            s.position = SCNVector3(p.x + 1.1 + Float(i % 4) * 0.12, 0.15, p.z + 0.5 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addTruLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTruLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTruLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.trumpetVineLeaf(index: i)
            l.position = SCNVector3(p.x + 1.05 + Float(i) * 0.12, 0.1, p.z + 0.45)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTruBees(on root: SCNNode) {
        if root.childNode(withName: "htTruBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTruBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.trumpetVineBee(index: i)
            b.position = SCNVector3(p.x + 1.2000000000000002 + Float(i) * 0.12, 0.45, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTruDew(on root: SCNNode) {
        if root.childNode(withName: "htTruDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTruDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.trumpetVineDew(index: i)
            d.position = SCNVector3(p.x + 1.1500000000000001 + Float(i) * 0.08, 0.24, p.z + 0.55)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTruGrass(on root: SCNNode) {
        if root.childNode(withName: "htTruGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTruGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.trumpetVineGrass(index: i)
            g.position = SCNVector3(p.x + 1.0 + Float(i) * 0.1, 0.1, p.z + 0.4)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTruButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTruButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTruButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.trumpetVineButterfly(index: i)
            b.position = SCNVector3(p.x + 1.25 + Float(i) * 0.2, 0.5, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTruStone(on root: SCNNode) {
        if root.childNode(withName: "htTruStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTruStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let s = GeometryKit3D.trumpetVineStone(index: i)
            s.position = SCNVector3(p.x + 0.9500000000000001 + Float(i) * 0.18, 0.05, p.z + 0.65)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addTruSoil(on root: SCNNode) {
        if root.childNode(withName: "htTruSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTruSoil"
        let p = WorldCoords3D.place(.barn)
        let s = GeometryKit3D.trumpetVineSoil()
        s.position = SCNVector3(p.x + 1.25, 0.03, p.z + 0.55)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addTruCloth(on root: SCNNode) {
        if root.childNode(withName: "htTruCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTruCloth"
        let p = WorldCoords3D.place(.barn)
        let c = GeometryKit3D.trumpetVineCloth()
        c.position = SCNVector3(p.x + 1.25, 0.04, p.z + 0.55)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addTruBase(on root: SCNNode) {
        if root.childNode(withName: "htTruBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTruBase"
        let p = WorldCoords3D.place(.barn)
        let b = GeometryKit3D.trumpetVineBase()
        b.position = SCNVector3(p.x + 1.25, 0.01, p.z + 0.55)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addTruShadow(on root: SCNNode) {
        if root.childNode(withName: "htTruShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTruShadow"
        let p = WorldCoords3D.place(.barn)
        let sh = GeometryKit3D.trumpetVineShadow()
        sh.position = SCNVector3(p.x + 1.25, 0.005, p.z + 0.55)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishTrumpetVineMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
