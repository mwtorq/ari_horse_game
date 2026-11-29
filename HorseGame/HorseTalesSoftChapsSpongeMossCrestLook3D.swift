import SceneKit
import UIKit

/// Soft HT SoftChapsSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGRBlooms(on: root)
        addIGRStems(on: root)
        addIGRLeaves(on: root)
        addIGRBees(on: root)
        addIGRDew(on: root)
        addIGRGrass(on: root)
        addIGRButterfly(on: root)
        addIGRStone(on: root)
        addIGRSoil(on: root)
        addIGRCloth(on: root)
        addIGRBase(on: root)
        addIGRShadow(on: root)
        polishSoftChapsSpongeMossCrestMaterials(on: root)
    }

    private static func addIGRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGRBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGRStems(on root: SCNNode) {
        if root.childNode(withName: "htIGRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGRStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGRLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGRBees(on root: SCNNode) {
        if root.childNode(withName: "htIGRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGRBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGRDew(on root: SCNNode) {
        if root.childNode(withName: "htIGRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGRDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGRGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGRGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGRButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGRStone(on root: SCNNode) {
        if root.childNode(withName: "htIGRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGRStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGRSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGRSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChapsSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGRCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGRCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChapsSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGRBase(on root: SCNNode) {
        if root.childNode(withName: "htIGRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGRBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChapsSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGRShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGRShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softChapsSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
