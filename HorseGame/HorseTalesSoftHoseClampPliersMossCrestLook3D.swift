import SceneKit
import UIKit

/// Soft HT SoftHoseClampPliersMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoseClampPliersMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXDBlooms(on: root)
        addCXDStems(on: root)
        addCXDLeaves(on: root)
        addCXDBees(on: root)
        addCXDDew(on: root)
        addCXDGrass(on: root)
        addCXDButterfly(on: root)
        addCXDStone(on: root)
        addCXDSoil(on: root)
        addCXDCloth(on: root)
        addCXDBase(on: root)
        addCXDShadow(on: root)
        polishSoftHoseClampPliersMossCrestMaterials(on: root)
    }

    private static func addCXDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXDBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoseClampPliersMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXDStems(on root: SCNNode) {
        if root.childNode(withName: "htCXDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXDStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoseClampPliersMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXDLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoseClampPliersMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXDBees(on root: SCNNode) {
        if root.childNode(withName: "htCXDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXDBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoseClampPliersMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXDDew(on root: SCNNode) {
        if root.childNode(withName: "htCXDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXDDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoseClampPliersMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXDGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoseClampPliersMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXDButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoseClampPliersMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXDStone(on root: SCNNode) {
        if root.childNode(withName: "htCXDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXDStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoseClampPliersMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXDSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoseClampPliersMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXDCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoseClampPliersMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXDBase(on root: SCNNode) {
        if root.childNode(withName: "htCXDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXDBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoseClampPliersMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXDShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoseClampPliersMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoseClampPliersMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
