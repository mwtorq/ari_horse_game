import SceneKit
import UIKit

/// Soft HT SoftBootShoeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBootShoeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGEBlooms(on: root)
        addCGEStems(on: root)
        addCGELeaves(on: root)
        addCGEBees(on: root)
        addCGEDew(on: root)
        addCGEGrass(on: root)
        addCGEButterfly(on: root)
        addCGEStone(on: root)
        addCGESoil(on: root)
        addCGECloth(on: root)
        addCGEBase(on: root)
        addCGEShadow(on: root)
        polishSoftBootShoeMossCrestMaterials(on: root)
    }

    private static func addCGEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBootShoeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGEStems(on root: SCNNode) {
        if root.childNode(withName: "htCGEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBootShoeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGELeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBootShoeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGEBees(on root: SCNNode) {
        if root.childNode(withName: "htCGEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBootShoeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGEDew(on root: SCNNode) {
        if root.childNode(withName: "htCGEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBootShoeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGEGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBootShoeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBootShoeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGEStone(on root: SCNNode) {
        if root.childNode(withName: "htCGEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBootShoeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGESoil(on root: SCNNode) {
        if root.childNode(withName: "htCGESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootShoeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGECloth(on root: SCNNode) {
        if root.childNode(withName: "htCGECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootShoeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGEBase(on root: SCNNode) {
        if root.childNode(withName: "htCGEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootShoeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGEShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBootShoeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBootShoeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
