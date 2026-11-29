import SceneKit
import UIKit

/// Soft HT SoftHackamoreMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHackamoreMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAWMBlooms(on: root)
        addAWMStems(on: root)
        addAWMLeaves(on: root)
        addAWMBees(on: root)
        addAWMDew(on: root)
        addAWMGrass(on: root)
        addAWMButterfly(on: root)
        addAWMStone(on: root)
        addAWMSoil(on: root)
        addAWMCloth(on: root)
        addAWMBase(on: root)
        addAWMShadow(on: root)
        polishSoftHackamoreMossCrestMaterials(on: root)
    }

    private static func addAWMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAWMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softHackamoreMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWMStems(on root: SCNNode) {
        if root.childNode(withName: "htAWMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softHackamoreMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAWMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softHackamoreMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAWMBees(on root: SCNNode) {
        if root.childNode(withName: "htAWMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softHackamoreMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWMDew(on root: SCNNode) {
        if root.childNode(withName: "htAWMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softHackamoreMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAWMGrass(on root: SCNNode) {
        if root.childNode(withName: "htAWMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softHackamoreMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAWMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAWMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softHackamoreMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAWMStone(on root: SCNNode) {
        if root.childNode(withName: "htAWMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softHackamoreMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAWMSoil(on root: SCNNode) {
        if root.childNode(withName: "htAWMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHackamoreMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWMCloth(on root: SCNNode) {
        if root.childNode(withName: "htAWMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHackamoreMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWMBase(on root: SCNNode) {
        if root.childNode(withName: "htAWMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHackamoreMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAWMShadow(on root: SCNNode) {
        if root.childNode(withName: "htAWMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAWMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softHackamoreMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHackamoreMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
