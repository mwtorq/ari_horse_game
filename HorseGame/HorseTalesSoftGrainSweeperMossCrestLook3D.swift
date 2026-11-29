import SceneKit
import UIKit

/// Soft HT SoftGrainSweeperMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainSweeperMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUMBlooms(on: root)
        addGUMStems(on: root)
        addGUMLeaves(on: root)
        addGUMBees(on: root)
        addGUMDew(on: root)
        addGUMGrass(on: root)
        addGUMButterfly(on: root)
        addGUMStone(on: root)
        addGUMSoil(on: root)
        addGUMCloth(on: root)
        addGUMBase(on: root)
        addGUMShadow(on: root)
        polishSoftGrainSweeperMossCrestMaterials(on: root)
    }

    private static func addGUMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainSweeperMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUMStems(on root: SCNNode) {
        if root.childNode(withName: "htGUMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainSweeperMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainSweeperMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUMBees(on root: SCNNode) {
        if root.childNode(withName: "htGUMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainSweeperMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUMDew(on root: SCNNode) {
        if root.childNode(withName: "htGUMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainSweeperMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainSweeperMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainSweeperMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUMStone(on root: SCNNode) {
        if root.childNode(withName: "htGUMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainSweeperMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainSweeperMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainSweeperMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUMBase(on root: SCNNode) {
        if root.childNode(withName: "htGUMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainSweeperMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainSweeperMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainSweeperMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
