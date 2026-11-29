import SceneKit
import UIKit

/// Soft HT SoftGrainChuteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainChuteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUCBlooms(on: root)
        addGUCStems(on: root)
        addGUCLeaves(on: root)
        addGUCBees(on: root)
        addGUCDew(on: root)
        addGUCGrass(on: root)
        addGUCButterfly(on: root)
        addGUCStone(on: root)
        addGUCSoil(on: root)
        addGUCCloth(on: root)
        addGUCBase(on: root)
        addGUCShadow(on: root)
        polishSoftGrainChuteMossCrestMaterials(on: root)
    }

    private static func addGUCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainChuteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUCStems(on root: SCNNode) {
        if root.childNode(withName: "htGUCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainChuteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainChuteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUCBees(on root: SCNNode) {
        if root.childNode(withName: "htGUCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainChuteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUCDew(on root: SCNNode) {
        if root.childNode(withName: "htGUCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainChuteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUCGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainChuteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainChuteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUCStone(on root: SCNNode) {
        if root.childNode(withName: "htGUCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainChuteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUCSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainChuteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUCCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainChuteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUCBase(on root: SCNNode) {
        if root.childNode(withName: "htGUCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainChuteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUCShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainChuteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainChuteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
