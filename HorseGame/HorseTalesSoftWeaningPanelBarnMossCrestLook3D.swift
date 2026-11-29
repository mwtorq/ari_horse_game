import SceneKit
import UIKit

/// Soft HT SoftWeaningPanelBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWeaningPanelBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGCWBlooms(on: root)
        addGCWStems(on: root)
        addGCWLeaves(on: root)
        addGCWBees(on: root)
        addGCWDew(on: root)
        addGCWGrass(on: root)
        addGCWButterfly(on: root)
        addGCWStone(on: root)
        addGCWSoil(on: root)
        addGCWCloth(on: root)
        addGCWBase(on: root)
        addGCWShadow(on: root)
        polishSoftWeaningPanelBarnMossCrestMaterials(on: root)
    }

    private static func addGCWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGCWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softWeaningPanelBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCWStems(on root: SCNNode) {
        if root.childNode(withName: "htGCWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softWeaningPanelBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGCWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softWeaningPanelBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGCWBees(on root: SCNNode) {
        if root.childNode(withName: "htGCWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softWeaningPanelBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCWDew(on root: SCNNode) {
        if root.childNode(withName: "htGCWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softWeaningPanelBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGCWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGCWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softWeaningPanelBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGCWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGCWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softWeaningPanelBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGCWStone(on root: SCNNode) {
        if root.childNode(withName: "htGCWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softWeaningPanelBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGCWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGCWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWeaningPanelBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGCWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWeaningPanelBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCWBase(on root: SCNNode) {
        if root.childNode(withName: "htGCWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWeaningPanelBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGCWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGCWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGCWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softWeaningPanelBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWeaningPanelBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
