import SceneKit
import UIKit

/// Soft HT SoftHopperFeederMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHopperFeederMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDSMBlooms(on: root)
        addDSMStems(on: root)
        addDSMLeaves(on: root)
        addDSMBees(on: root)
        addDSMDew(on: root)
        addDSMGrass(on: root)
        addDSMButterfly(on: root)
        addDSMStone(on: root)
        addDSMSoil(on: root)
        addDSMCloth(on: root)
        addDSMBase(on: root)
        addDSMShadow(on: root)
        polishSoftHopperFeederMossCrestMaterials(on: root)
    }

    private static func addDSMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDSMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHopperFeederMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSMStems(on root: SCNNode) {
        if root.childNode(withName: "htDSMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHopperFeederMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDSMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHopperFeederMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDSMBees(on root: SCNNode) {
        if root.childNode(withName: "htDSMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHopperFeederMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSMDew(on root: SCNNode) {
        if root.childNode(withName: "htDSMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHopperFeederMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDSMGrass(on root: SCNNode) {
        if root.childNode(withName: "htDSMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHopperFeederMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDSMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDSMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHopperFeederMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDSMStone(on root: SCNNode) {
        if root.childNode(withName: "htDSMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHopperFeederMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDSMSoil(on root: SCNNode) {
        if root.childNode(withName: "htDSMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHopperFeederMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSMCloth(on root: SCNNode) {
        if root.childNode(withName: "htDSMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHopperFeederMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSMBase(on root: SCNNode) {
        if root.childNode(withName: "htDSMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHopperFeederMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDSMShadow(on root: SCNNode) {
        if root.childNode(withName: "htDSMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDSMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHopperFeederMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHopperFeederMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
