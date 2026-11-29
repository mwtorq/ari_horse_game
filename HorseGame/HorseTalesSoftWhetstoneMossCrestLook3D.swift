import SceneKit
import UIKit

/// Soft HT SoftWhetstoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhetstoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEPBlooms(on: root)
        addCEPStems(on: root)
        addCEPLeaves(on: root)
        addCEPBees(on: root)
        addCEPDew(on: root)
        addCEPGrass(on: root)
        addCEPButterfly(on: root)
        addCEPStone(on: root)
        addCEPSoil(on: root)
        addCEPCloth(on: root)
        addCEPBase(on: root)
        addCEPShadow(on: root)
        polishSoftWhetstoneMossCrestMaterials(on: root)
    }

    private static func addCEPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEPBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhetstoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEPStems(on root: SCNNode) {
        if root.childNode(withName: "htCEPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEPStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhetstoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEPLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhetstoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEPBees(on root: SCNNode) {
        if root.childNode(withName: "htCEPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEPBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhetstoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEPDew(on root: SCNNode) {
        if root.childNode(withName: "htCEPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEPDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhetstoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEPGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEPGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhetstoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEPButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhetstoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEPStone(on root: SCNNode) {
        if root.childNode(withName: "htCEPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEPStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhetstoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEPSoil(on root: SCNNode) {
        if root.childNode(withName: "htCEPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEPSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhetstoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEPCloth(on root: SCNNode) {
        if root.childNode(withName: "htCEPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEPCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhetstoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEPBase(on root: SCNNode) {
        if root.childNode(withName: "htCEPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEPBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhetstoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEPShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEPShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softWhetstoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhetstoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
