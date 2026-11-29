import SceneKit
import UIKit

/// Soft HT SoftRolledToeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRolledToeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCGLBlooms(on: root)
        addCGLStems(on: root)
        addCGLLeaves(on: root)
        addCGLBees(on: root)
        addCGLDew(on: root)
        addCGLGrass(on: root)
        addCGLButterfly(on: root)
        addCGLStone(on: root)
        addCGLSoil(on: root)
        addCGLCloth(on: root)
        addCGLBase(on: root)
        addCGLShadow(on: root)
        polishSoftRolledToeMossCrestMaterials(on: root)
    }

    private static func addCGLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCGLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGLBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRolledToeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGLStems(on root: SCNNode) {
        if root.childNode(withName: "htCGLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGLStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRolledToeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCGLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGLLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRolledToeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCGLBees(on root: SCNNode) {
        if root.childNode(withName: "htCGLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGLBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRolledToeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGLDew(on root: SCNNode) {
        if root.childNode(withName: "htCGLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGLDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRolledToeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCGLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCGLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGLGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRolledToeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCGLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCGLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGLButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRolledToeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCGLStone(on root: SCNNode) {
        if root.childNode(withName: "htCGLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGLStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRolledToeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCGLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCGLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGLSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRolledToeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCGLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGLCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRolledToeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGLBase(on root: SCNNode) {
        if root.childNode(withName: "htCGLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGLBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRolledToeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCGLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCGLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCGLShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRolledToeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRolledToeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
