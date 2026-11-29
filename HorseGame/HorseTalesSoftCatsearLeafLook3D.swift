import SceneKit
import UIKit

/// Soft HT SoftCatsearLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCatsearLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCsrBlooms(on: root)
        addCsrStems(on: root)
        addCsrLeaves(on: root)
        addCsrBees(on: root)
        addCsrDew(on: root)
        addCsrGrass(on: root)
        addCsrButterfly(on: root)
        addCsrStone(on: root)
        addCsrSoil(on: root)
        addCsrCloth(on: root)
        addCsrBase(on: root)
        addCsrShadow(on: root)
        polishSoftCatsearLeafMaterials(on: root)
    }

    private static func addCsrBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCsrBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsrBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCatsearLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsrStems(on root: SCNNode) {
        if root.childNode(withName: "htCsrStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsrStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCatsearLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.53 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCsrLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCsrLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsrLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCatsearLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.48)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCsrBees(on root: SCNNode) {
        if root.childNode(withName: "htCsrBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsrBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCatsearLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsrDew(on root: SCNNode) {
        if root.childNode(withName: "htCsrDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsrDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCatsearLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.58)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCsrGrass(on root: SCNNode) {
        if root.childNode(withName: "htCsrGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsrGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCatsearLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.43)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCsrButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCsrButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsrButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCatsearLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.68)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCsrStone(on root: SCNNode) {
        if root.childNode(withName: "htCsrStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsrStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCatsearLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.68)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCsrSoil(on root: SCNNode) {
        if root.childNode(withName: "htCsrSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsrSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatsearLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCsrCloth(on root: SCNNode) {
        if root.childNode(withName: "htCsrCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsrCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatsearLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCsrBase(on root: SCNNode) {
        if root.childNode(withName: "htCsrBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsrBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatsearLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCsrShadow(on root: SCNNode) {
        if root.childNode(withName: "htCsrShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCsrShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softCatsearLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.58)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCatsearLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
