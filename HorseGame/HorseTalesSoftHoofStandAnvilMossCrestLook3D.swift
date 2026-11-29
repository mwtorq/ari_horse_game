import SceneKit
import UIKit

/// Soft HT SoftHoofStandAnvilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofStandAnvilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYWBlooms(on: root)
        addEYWStems(on: root)
        addEYWLeaves(on: root)
        addEYWBees(on: root)
        addEYWDew(on: root)
        addEYWGrass(on: root)
        addEYWButterfly(on: root)
        addEYWStone(on: root)
        addEYWSoil(on: root)
        addEYWCloth(on: root)
        addEYWBase(on: root)
        addEYWShadow(on: root)
        polishSoftHoofStandAnvilMossCrestMaterials(on: root)
    }

    private static func addEYWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofStandAnvilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYWStems(on root: SCNNode) {
        if root.childNode(withName: "htEYWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofStandAnvilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofStandAnvilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYWBees(on root: SCNNode) {
        if root.childNode(withName: "htEYWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofStandAnvilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYWDew(on root: SCNNode) {
        if root.childNode(withName: "htEYWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofStandAnvilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYWGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofStandAnvilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofStandAnvilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYWStone(on root: SCNNode) {
        if root.childNode(withName: "htEYWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofStandAnvilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYWSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoofStandAnvilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYWCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoofStandAnvilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYWBase(on root: SCNNode) {
        if root.childNode(withName: "htEYWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoofStandAnvilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYWShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHoofStandAnvilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofStandAnvilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
