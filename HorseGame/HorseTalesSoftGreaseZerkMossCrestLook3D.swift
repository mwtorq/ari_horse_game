import SceneKit
import UIKit

/// Soft HT SoftGreaseZerkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGreaseZerkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCQPBlooms(on: root)
        addCQPStems(on: root)
        addCQPLeaves(on: root)
        addCQPBees(on: root)
        addCQPDew(on: root)
        addCQPGrass(on: root)
        addCQPButterfly(on: root)
        addCQPStone(on: root)
        addCQPSoil(on: root)
        addCQPCloth(on: root)
        addCQPBase(on: root)
        addCQPShadow(on: root)
        polishSoftGreaseZerkMossCrestMaterials(on: root)
    }

    private static func addCQPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCQPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQPBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGreaseZerkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQPStems(on root: SCNNode) {
        if root.childNode(withName: "htCQPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQPStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGreaseZerkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCQPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQPLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGreaseZerkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCQPBees(on root: SCNNode) {
        if root.childNode(withName: "htCQPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQPBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGreaseZerkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQPDew(on root: SCNNode) {
        if root.childNode(withName: "htCQPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQPDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGreaseZerkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCQPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCQPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQPGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGreaseZerkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCQPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCQPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQPButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGreaseZerkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCQPStone(on root: SCNNode) {
        if root.childNode(withName: "htCQPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQPStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGreaseZerkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCQPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCQPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQPSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGreaseZerkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCQPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQPCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGreaseZerkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQPBase(on root: SCNNode) {
        if root.childNode(withName: "htCQPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQPBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGreaseZerkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCQPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCQPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCQPShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGreaseZerkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGreaseZerkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
