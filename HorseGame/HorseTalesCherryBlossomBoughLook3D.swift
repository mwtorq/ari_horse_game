import SceneKit
import UIKit

/// Soft HT CherryBlossomBough accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCherryBlossomBoughLook3D {

    static func applyAll(on root: SCNNode) {
        addCheBlooms(on: root)
        addCheStems(on: root)
        addCheLeaves(on: root)
        addCheBees(on: root)
        addCheDew(on: root)
        addCheGrass(on: root)
        addCheButterfly(on: root)
        addCheStone(on: root)
        addCheSoil(on: root)
        addCheCloth(on: root)
        addCheBase(on: root)
        addCheShadow(on: root)
        polishCherryBlossomBoughMaterials(on: root)
    }

    private static func addCheBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCheBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.cherryBlossomBoughBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.25, p.z + 1.0 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCheStems(on root: SCNNode) {
        if root.childNode(withName: "htCheStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let s = GeometryKit3D.cherryBlossomBoughStem(index: i)
            s.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.12, p.z + 1.0 + Float(i / 4) * 0.12)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCheLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCheLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.cherryBlossomBoughLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.08, p.z + 0.95)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCheBees(on root: SCNNode) {
        if root.childNode(withName: "htCheBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.cherryBlossomBoughBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.4, p.z + 1.1)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCheDew(on root: SCNNode) {
        if root.childNode(withName: "htCheDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.cherryBlossomBoughDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.2, p.z + 1.05)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCheGrass(on root: SCNNode) {
        if root.childNode(withName: "htCheGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.cherryBlossomBoughGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.1, p.z + 0.9)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCheButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCheButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.cherryBlossomBoughButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.45, p.z + 1.15)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCheStone(on root: SCNNode) {
        if root.childNode(withName: "htCheStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let s = GeometryKit3D.cherryBlossomBoughStone(index: i)
            s.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + 1.15)
            group.addChildNode(s)
        }
        root.addChildNode(group)
    }
    private static func addCheSoil(on root: SCNNode) {
        if root.childNode(withName: "htCheSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheSoil"
        let p = WorldCoords3D.place(.orchard)
        let s = GeometryKit3D.cherryBlossomBoughSoil()
        s.position = SCNVector3(p.x + -0.35, 0.03, p.z + 1.05)
        group.addChildNode(s)
        root.addChildNode(group)
    }
    private static func addCheCloth(on root: SCNNode) {
        if root.childNode(withName: "htCheCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheCloth"
        let p = WorldCoords3D.place(.orchard)
        let c = GeometryKit3D.cherryBlossomBoughCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + 1.05)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCheBase(on root: SCNNode) {
        if root.childNode(withName: "htCheBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheBase"
        let p = WorldCoords3D.place(.orchard)
        let b = GeometryKit3D.cherryBlossomBoughBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + 1.05)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCheShadow(on root: SCNNode) {
        if root.childNode(withName: "htCheShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCheShadow"
        let p = WorldCoords3D.place(.orchard)
        let sh = GeometryKit3D.cherryBlossomBoughShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + 1.05)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCherryBlossomBoughMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
