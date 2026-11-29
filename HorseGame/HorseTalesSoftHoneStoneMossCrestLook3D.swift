import SceneKit
import UIKit

/// Soft HT SoftHoneStoneMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoneStoneMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUDBlooms(on: root)
        addCUDStems(on: root)
        addCUDLeaves(on: root)
        addCUDBees(on: root)
        addCUDDew(on: root)
        addCUDGrass(on: root)
        addCUDButterfly(on: root)
        addCUDStone(on: root)
        addCUDSoil(on: root)
        addCUDCloth(on: root)
        addCUDBase(on: root)
        addCUDShadow(on: root)
        polishSoftHoneStoneMossCrestMaterials(on: root)
    }

    private static func addCUDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoneStoneMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUDStems(on root: SCNNode) {
        if root.childNode(withName: "htCUDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoneStoneMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoneStoneMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUDBees(on root: SCNNode) {
        if root.childNode(withName: "htCUDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoneStoneMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUDDew(on root: SCNNode) {
        if root.childNode(withName: "htCUDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoneStoneMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoneStoneMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoneStoneMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUDStone(on root: SCNNode) {
        if root.childNode(withName: "htCUDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoneStoneMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoneStoneMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoneStoneMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUDBase(on root: SCNNode) {
        if root.childNode(withName: "htCUDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoneStoneMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softHoneStoneMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoneStoneMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
