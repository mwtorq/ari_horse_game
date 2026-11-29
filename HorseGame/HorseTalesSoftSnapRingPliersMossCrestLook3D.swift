import SceneKit
import UIKit

/// Soft HT SoftSnapRingPliersMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSnapRingPliersMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXCBlooms(on: root)
        addCXCStems(on: root)
        addCXCLeaves(on: root)
        addCXCBees(on: root)
        addCXCDew(on: root)
        addCXCGrass(on: root)
        addCXCButterfly(on: root)
        addCXCStone(on: root)
        addCXCSoil(on: root)
        addCXCCloth(on: root)
        addCXCBase(on: root)
        addCXCShadow(on: root)
        polishSoftSnapRingPliersMossCrestMaterials(on: root)
    }

    private static func addCXCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXCBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSnapRingPliersMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXCStems(on root: SCNNode) {
        if root.childNode(withName: "htCXCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXCStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSnapRingPliersMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXCLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSnapRingPliersMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXCBees(on root: SCNNode) {
        if root.childNode(withName: "htCXCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXCBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSnapRingPliersMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXCDew(on root: SCNNode) {
        if root.childNode(withName: "htCXCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXCDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSnapRingPliersMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXCGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSnapRingPliersMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXCButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSnapRingPliersMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXCStone(on root: SCNNode) {
        if root.childNode(withName: "htCXCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXCStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSnapRingPliersMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXCSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSnapRingPliersMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXCCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSnapRingPliersMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXCBase(on root: SCNNode) {
        if root.childNode(withName: "htCXCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXCBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSnapRingPliersMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXCShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSnapRingPliersMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSnapRingPliersMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
