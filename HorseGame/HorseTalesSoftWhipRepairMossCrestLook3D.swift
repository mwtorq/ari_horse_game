import SceneKit
import UIKit

/// Soft HT SoftWhipRepairMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhipRepairMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEKCBlooms(on: root)
        addEKCStems(on: root)
        addEKCLeaves(on: root)
        addEKCBees(on: root)
        addEKCDew(on: root)
        addEKCGrass(on: root)
        addEKCButterfly(on: root)
        addEKCStone(on: root)
        addEKCSoil(on: root)
        addEKCCloth(on: root)
        addEKCBase(on: root)
        addEKCShadow(on: root)
        polishSoftWhipRepairMossCrestMaterials(on: root)
    }

    private static func addEKCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEKCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhipRepairMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKCStems(on root: SCNNode) {
        if root.childNode(withName: "htEKCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhipRepairMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEKCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhipRepairMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEKCBees(on root: SCNNode) {
        if root.childNode(withName: "htEKCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhipRepairMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKCDew(on root: SCNNode) {
        if root.childNode(withName: "htEKCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhipRepairMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEKCGrass(on root: SCNNode) {
        if root.childNode(withName: "htEKCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhipRepairMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEKCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEKCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhipRepairMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEKCStone(on root: SCNNode) {
        if root.childNode(withName: "htEKCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhipRepairMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEKCSoil(on root: SCNNode) {
        if root.childNode(withName: "htEKCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWhipRepairMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKCCloth(on root: SCNNode) {
        if root.childNode(withName: "htEKCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWhipRepairMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKCBase(on root: SCNNode) {
        if root.childNode(withName: "htEKCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWhipRepairMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEKCShadow(on root: SCNNode) {
        if root.childNode(withName: "htEKCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEKCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWhipRepairMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhipRepairMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
