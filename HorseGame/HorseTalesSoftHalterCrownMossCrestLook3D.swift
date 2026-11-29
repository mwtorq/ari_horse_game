import SceneKit
import UIKit

/// Soft HT SoftHalterCrownMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHalterCrownMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHRMBlooms(on: root)
        addHRMStems(on: root)
        addHRMLeaves(on: root)
        addHRMBees(on: root)
        addHRMDew(on: root)
        addHRMGrass(on: root)
        addHRMButterfly(on: root)
        addHRMStone(on: root)
        addHRMSoil(on: root)
        addHRMCloth(on: root)
        addHRMBase(on: root)
        addHRMShadow(on: root)
        polishSoftHalterCrownMossCrestMaterials(on: root)
    }

    private static func addHRMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHRMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHalterCrownMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRMStems(on root: SCNNode) {
        if root.childNode(withName: "htHRMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHalterCrownMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHRMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHalterCrownMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHRMBees(on root: SCNNode) {
        if root.childNode(withName: "htHRMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHalterCrownMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRMDew(on root: SCNNode) {
        if root.childNode(withName: "htHRMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHalterCrownMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHRMGrass(on root: SCNNode) {
        if root.childNode(withName: "htHRMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHalterCrownMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHRMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHRMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHalterCrownMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHRMStone(on root: SCNNode) {
        if root.childNode(withName: "htHRMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHalterCrownMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHRMSoil(on root: SCNNode) {
        if root.childNode(withName: "htHRMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalterCrownMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRMCloth(on root: SCNNode) {
        if root.childNode(withName: "htHRMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalterCrownMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRMBase(on root: SCNNode) {
        if root.childNode(withName: "htHRMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalterCrownMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHRMShadow(on root: SCNNode) {
        if root.childNode(withName: "htHRMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHRMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHalterCrownMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHalterCrownMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
