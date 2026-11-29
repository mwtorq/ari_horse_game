import SceneKit
import UIKit

/// Soft HT SoftRagweedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRagweedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addRglBlooms(on: root)
        addRglStems(on: root)
        addRglLeaves(on: root)
        addRglBees(on: root)
        addRglDew(on: root)
        addRglGrass(on: root)
        addRglButterfly(on: root)
        addRglStone(on: root)
        addRglSoil(on: root)
        addRglCloth(on: root)
        addRglBase(on: root)
        addRglShadow(on: root)
        polishSoftRagweedLeafMaterials(on: root)
    }

    private static func addRglBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRglBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRglBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRagweedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRglStems(on root: SCNNode) {
        if root.childNode(withName: "htRglStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRglStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRagweedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.57 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRglLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRglLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRglLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRagweedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.52)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRglBees(on root: SCNNode) {
        if root.childNode(withName: "htRglBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRglBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRagweedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.67)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRglDew(on root: SCNNode) {
        if root.childNode(withName: "htRglDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRglDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRagweedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.62)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRglGrass(on root: SCNNode) {
        if root.childNode(withName: "htRglGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRglGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRagweedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.47)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRglButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRglButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRglButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRagweedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRglStone(on root: SCNNode) {
        if root.childNode(withName: "htRglStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRglStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRagweedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.72)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRglSoil(on root: SCNNode) {
        if root.childNode(withName: "htRglSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRglSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRagweedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRglCloth(on root: SCNNode) {
        if root.childNode(withName: "htRglCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRglCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRagweedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRglBase(on root: SCNNode) {
        if root.childNode(withName: "htRglBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRglBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRagweedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRglShadow(on root: SCNNode) {
        if root.childNode(withName: "htRglShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRglShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softRagweedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.62)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRagweedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
