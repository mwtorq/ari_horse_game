import SceneKit
import UIKit

/// Soft HT SoftLubeJugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLubeJugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGEWBlooms(on: root)
        addGEWStems(on: root)
        addGEWLeaves(on: root)
        addGEWBees(on: root)
        addGEWDew(on: root)
        addGEWGrass(on: root)
        addGEWButterfly(on: root)
        addGEWStone(on: root)
        addGEWSoil(on: root)
        addGEWCloth(on: root)
        addGEWBase(on: root)
        addGEWShadow(on: root)
        polishSoftLubeJugBarnMossCrestMaterials(on: root)
    }

    private static func addGEWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGEWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softLubeJugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEWStems(on root: SCNNode) {
        if root.childNode(withName: "htGEWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softLubeJugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGEWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softLubeJugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGEWBees(on root: SCNNode) {
        if root.childNode(withName: "htGEWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softLubeJugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEWDew(on root: SCNNode) {
        if root.childNode(withName: "htGEWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softLubeJugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGEWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGEWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softLubeJugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGEWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGEWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softLubeJugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGEWStone(on root: SCNNode) {
        if root.childNode(withName: "htGEWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softLubeJugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGEWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGEWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLubeJugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGEWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLubeJugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEWBase(on root: SCNNode) {
        if root.childNode(withName: "htGEWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLubeJugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGEWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGEWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGEWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softLubeJugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLubeJugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
