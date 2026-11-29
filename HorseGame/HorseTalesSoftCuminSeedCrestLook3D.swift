import SceneKit
import UIKit

/// Soft HT SoftCuminSeedCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCuminSeedCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCmuBlooms(on: root)
        addCmuStems(on: root)
        addCmuLeaves(on: root)
        addCmuBees(on: root)
        addCmuDew(on: root)
        addCmuGrass(on: root)
        addCmuButterfly(on: root)
        addCmuStone(on: root)
        addCmuSoil(on: root)
        addCmuCloth(on: root)
        addCmuBase(on: root)
        addCmuShadow(on: root)
        polishSoftCuminSeedCrestMaterials(on: root)
    }

    private static func addCmuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCmuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCuminSeedCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmuStems(on root: SCNNode) {
        if root.childNode(withName: "htCmuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCuminSeedCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCmuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCuminSeedCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCmuBees(on root: SCNNode) {
        if root.childNode(withName: "htCmuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCuminSeedCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmuDew(on root: SCNNode) {
        if root.childNode(withName: "htCmuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCuminSeedCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCmuGrass(on root: SCNNode) {
        if root.childNode(withName: "htCmuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCuminSeedCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCmuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCmuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCuminSeedCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCmuStone(on root: SCNNode) {
        if root.childNode(withName: "htCmuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCuminSeedCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCmuSoil(on root: SCNNode) {
        if root.childNode(withName: "htCmuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCuminSeedCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmuCloth(on root: SCNNode) {
        if root.childNode(withName: "htCmuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCuminSeedCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmuBase(on root: SCNNode) {
        if root.childNode(withName: "htCmuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCuminSeedCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCmuShadow(on root: SCNNode) {
        if root.childNode(withName: "htCmuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCmuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCuminSeedCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCuminSeedCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
