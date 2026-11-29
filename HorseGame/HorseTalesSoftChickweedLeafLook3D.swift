import SceneKit
import UIKit

/// Soft HT SoftChickweedLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChickweedLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addCwdBlooms(on: root)
        addCwdStems(on: root)
        addCwdLeaves(on: root)
        addCwdBees(on: root)
        addCwdDew(on: root)
        addCwdGrass(on: root)
        addCwdButterfly(on: root)
        addCwdStone(on: root)
        addCwdSoil(on: root)
        addCwdCloth(on: root)
        addCwdBase(on: root)
        addCwdShadow(on: root)
        polishSoftChickweedLeafMaterials(on: root)
    }

    private static func addCwdBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCwdBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwdBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChickweedLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwdStems(on root: SCNNode) {
        if root.childNode(withName: "htCwdStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwdStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChickweedLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.48 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwdLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCwdLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwdLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChickweedLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.43)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCwdBees(on root: SCNNode) {
        if root.childNode(withName: "htCwdBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwdBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChickweedLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.58)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwdDew(on root: SCNNode) {
        if root.childNode(withName: "htCwdDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwdDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChickweedLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.53)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCwdGrass(on root: SCNNode) {
        if root.childNode(withName: "htCwdGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwdGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChickweedLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.38)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCwdButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCwdButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwdButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChickweedLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.63)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwdStone(on root: SCNNode) {
        if root.childNode(withName: "htCwdStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwdStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChickweedLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.63)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwdSoil(on root: SCNNode) {
        if root.childNode(withName: "htCwdSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwdSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickweedLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwdCloth(on root: SCNNode) {
        if root.childNode(withName: "htCwdCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwdCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickweedLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwdBase(on root: SCNNode) {
        if root.childNode(withName: "htCwdBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwdBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickweedLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwdShadow(on root: SCNNode) {
        if root.childNode(withName: "htCwdShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwdShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChickweedLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.53)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChickweedLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
