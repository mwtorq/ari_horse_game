import SceneKit
import UIKit

/// Soft HT SoftChainFileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChainFileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKDBlooms(on: root)
        addDKDStems(on: root)
        addDKDLeaves(on: root)
        addDKDBees(on: root)
        addDKDDew(on: root)
        addDKDGrass(on: root)
        addDKDButterfly(on: root)
        addDKDStone(on: root)
        addDKDSoil(on: root)
        addDKDCloth(on: root)
        addDKDBase(on: root)
        addDKDShadow(on: root)
        polishSoftChainFileMossCrestMaterials(on: root)
    }

    private static func addDKDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChainFileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKDStems(on root: SCNNode) {
        if root.childNode(withName: "htDKDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChainFileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChainFileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKDBees(on root: SCNNode) {
        if root.childNode(withName: "htDKDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChainFileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKDDew(on root: SCNNode) {
        if root.childNode(withName: "htDKDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChainFileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKDGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChainFileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChainFileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKDStone(on root: SCNNode) {
        if root.childNode(withName: "htDKDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChainFileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKDSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChainFileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKDCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChainFileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKDBase(on root: SCNNode) {
        if root.childNode(withName: "htDKDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChainFileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKDShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softChainFileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChainFileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
