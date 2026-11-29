import SceneKit
import UIKit

/// Soft HT SoftDandelionLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDandelionLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addDllBlooms(on: root)
        addDllStems(on: root)
        addDllLeaves(on: root)
        addDllBees(on: root)
        addDllDew(on: root)
        addDllGrass(on: root)
        addDllButterfly(on: root)
        addDllStone(on: root)
        addDllSoil(on: root)
        addDllCloth(on: root)
        addDllBase(on: root)
        addDllShadow(on: root)
        polishSoftDandelionLeafMaterials(on: root)
    }

    private static func addDllBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDllBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDllBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softDandelionLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDllStems(on root: SCNNode) {
        if root.childNode(withName: "htDllStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDllStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softDandelionLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.47 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDllLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDllLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDllLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softDandelionLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.42)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDllBees(on root: SCNNode) {
        if root.childNode(withName: "htDllBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDllBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softDandelionLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.57)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDllDew(on root: SCNNode) {
        if root.childNode(withName: "htDllDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDllDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softDandelionLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.52)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDllGrass(on root: SCNNode) {
        if root.childNode(withName: "htDllGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDllGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softDandelionLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.37)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDllButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDllButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDllButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softDandelionLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.62)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDllStone(on root: SCNNode) {
        if root.childNode(withName: "htDllStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDllStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softDandelionLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.62)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDllSoil(on root: SCNNode) {
        if root.childNode(withName: "htDllSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDllSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandelionLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDllCloth(on root: SCNNode) {
        if root.childNode(withName: "htDllCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDllCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandelionLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDllBase(on root: SCNNode) {
        if root.childNode(withName: "htDllBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDllBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandelionLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDllShadow(on root: SCNNode) {
        if root.childNode(withName: "htDllShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDllShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softDandelionLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.52)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDandelionLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
