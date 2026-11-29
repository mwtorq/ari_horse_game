import SceneKit
import UIKit

/// Soft HT SoftGrainScoopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainScoopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addATPBlooms(on: root)
        addATPStems(on: root)
        addATPLeaves(on: root)
        addATPBees(on: root)
        addATPDew(on: root)
        addATPGrass(on: root)
        addATPButterfly(on: root)
        addATPStone(on: root)
        addATPSoil(on: root)
        addATPCloth(on: root)
        addATPBase(on: root)
        addATPShadow(on: root)
        polishSoftGrainScoopMossCrestMaterials(on: root)
    }

    private static func addATPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htATPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATPBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainScoopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATPStems(on root: SCNNode) {
        if root.childNode(withName: "htATPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATPStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainScoopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htATPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATPLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainScoopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addATPBees(on root: SCNNode) {
        if root.childNode(withName: "htATPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATPBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainScoopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATPDew(on root: SCNNode) {
        if root.childNode(withName: "htATPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATPDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainScoopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addATPGrass(on root: SCNNode) {
        if root.childNode(withName: "htATPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATPGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainScoopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addATPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htATPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATPButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainScoopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addATPStone(on root: SCNNode) {
        if root.childNode(withName: "htATPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATPStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainScoopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addATPSoil(on root: SCNNode) {
        if root.childNode(withName: "htATPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATPSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainScoopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATPCloth(on root: SCNNode) {
        if root.childNode(withName: "htATPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATPCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainScoopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATPBase(on root: SCNNode) {
        if root.childNode(withName: "htATPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATPBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainScoopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addATPShadow(on root: SCNNode) {
        if root.childNode(withName: "htATPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htATPShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainScoopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainScoopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
