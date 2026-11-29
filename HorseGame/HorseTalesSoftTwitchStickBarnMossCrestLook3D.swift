import SceneKit
import UIKit

/// Soft HT SoftTwitchStickBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTwitchStickBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEMBlooms(on: root)
        addGEMStems(on: root)
        addGEMLeaves(on: root)
        addGEMBees(on: root)
        addGEMDew(on: root)
        addGEMGrass(on: root)
        addGEMButterfly(on: root)
        addGEMStone(on: root)
        addGEMSoil(on: root)
        addGEMCloth(on: root)
        addGEMBase(on: root)
        addGEMShadow(on: root)
        polishSoftTwitchStickBarnMossCrestMaterials(on: root)
    }

    private static func addGEMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTwitchStickBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEMStems(on root: SCNNode) {
        if root.childNode(withName: "htGEMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTwitchStickBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTwitchStickBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEMBees(on root: SCNNode) {
        if root.childNode(withName: "htGEMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTwitchStickBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEMDew(on root: SCNNode) {
        if root.childNode(withName: "htGEMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTwitchStickBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEMGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTwitchStickBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTwitchStickBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEMStone(on root: SCNNode) {
        if root.childNode(withName: "htGEMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTwitchStickBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEMSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTwitchStickBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEMCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTwitchStickBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEMBase(on root: SCNNode) {
        if root.childNode(withName: "htGEMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTwitchStickBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEMShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTwitchStickBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTwitchStickBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
