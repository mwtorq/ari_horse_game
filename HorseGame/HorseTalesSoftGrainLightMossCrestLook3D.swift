import SceneKit
import UIKit

/// Soft HT SoftGrainLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGrainLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGUWBlooms(on: root)
        addGUWStems(on: root)
        addGUWLeaves(on: root)
        addGUWBees(on: root)
        addGUWDew(on: root)
        addGUWGrass(on: root)
        addGUWButterfly(on: root)
        addGUWStone(on: root)
        addGUWSoil(on: root)
        addGUWCloth(on: root)
        addGUWBase(on: root)
        addGUWShadow(on: root)
        polishSoftGrainLightMossCrestMaterials(on: root)
    }

    private static func addGUWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGUWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGrainLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUWStems(on root: SCNNode) {
        if root.childNode(withName: "htGUWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGrainLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGUWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGrainLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGUWBees(on root: SCNNode) {
        if root.childNode(withName: "htGUWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGrainLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUWDew(on root: SCNNode) {
        if root.childNode(withName: "htGUWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGrainLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGUWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGUWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGrainLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGUWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGUWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGrainLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGUWStone(on root: SCNNode) {
        if root.childNode(withName: "htGUWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGrainLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGUWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGUWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGUWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUWBase(on root: SCNNode) {
        if root.childNode(withName: "htGUWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGUWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGUWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGUWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGrainLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGrainLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
