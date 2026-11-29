import SceneKit
import UIKit

/// Soft HT SoftHarnessHelmetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHarnessHelmetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNMBlooms(on: root)
        addGNMStems(on: root)
        addGNMLeaves(on: root)
        addGNMBees(on: root)
        addGNMDew(on: root)
        addGNMGrass(on: root)
        addGNMButterfly(on: root)
        addGNMStone(on: root)
        addGNMSoil(on: root)
        addGNMCloth(on: root)
        addGNMBase(on: root)
        addGNMShadow(on: root)
        polishSoftHarnessHelmetMossCrestMaterials(on: root)
    }

    private static func addGNMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHarnessHelmetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNMStems(on root: SCNNode) {
        if root.childNode(withName: "htGNMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHarnessHelmetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHarnessHelmetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNMBees(on root: SCNNode) {
        if root.childNode(withName: "htGNMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHarnessHelmetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNMDew(on root: SCNNode) {
        if root.childNode(withName: "htGNMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHarnessHelmetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHarnessHelmetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHarnessHelmetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNMStone(on root: SCNNode) {
        if root.childNode(withName: "htGNMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHarnessHelmetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHarnessHelmetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHarnessHelmetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNMBase(on root: SCNNode) {
        if root.childNode(withName: "htGNMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHarnessHelmetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHarnessHelmetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHarnessHelmetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
