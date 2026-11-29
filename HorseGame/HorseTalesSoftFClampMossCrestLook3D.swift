import SceneKit
import UIKit

/// Soft HT SoftFClampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFClampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUPBlooms(on: root)
        addCUPStems(on: root)
        addCUPLeaves(on: root)
        addCUPBees(on: root)
        addCUPDew(on: root)
        addCUPGrass(on: root)
        addCUPButterfly(on: root)
        addCUPStone(on: root)
        addCUPSoil(on: root)
        addCUPCloth(on: root)
        addCUPBase(on: root)
        addCUPShadow(on: root)
        polishSoftFClampMossCrestMaterials(on: root)
    }

    private static func addCUPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUPBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFClampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUPStems(on root: SCNNode) {
        if root.childNode(withName: "htCUPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUPStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFClampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUPLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFClampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUPBees(on root: SCNNode) {
        if root.childNode(withName: "htCUPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUPBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFClampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUPDew(on root: SCNNode) {
        if root.childNode(withName: "htCUPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUPDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFClampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUPGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFClampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUPButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFClampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUPStone(on root: SCNNode) {
        if root.childNode(withName: "htCUPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUPStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFClampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUPSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFClampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUPCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFClampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUPBase(on root: SCNNode) {
        if root.childNode(withName: "htCUPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUPBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFClampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUPShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFClampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFClampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
