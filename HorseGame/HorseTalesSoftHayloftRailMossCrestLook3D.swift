import SceneKit
import UIKit

/// Soft HT SoftHayloftRailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftRailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSWBlooms(on: root)
        addGSWStems(on: root)
        addGSWLeaves(on: root)
        addGSWBees(on: root)
        addGSWDew(on: root)
        addGSWGrass(on: root)
        addGSWButterfly(on: root)
        addGSWStone(on: root)
        addGSWSoil(on: root)
        addGSWCloth(on: root)
        addGSWBase(on: root)
        addGSWShadow(on: root)
        polishSoftHayloftRailMossCrestMaterials(on: root)
    }

    private static func addGSWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftRailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSWStems(on root: SCNNode) {
        if root.childNode(withName: "htGSWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftRailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftRailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSWBees(on root: SCNNode) {
        if root.childNode(withName: "htGSWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftRailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSWDew(on root: SCNNode) {
        if root.childNode(withName: "htGSWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftRailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSWGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftRailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftRailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSWStone(on root: SCNNode) {
        if root.childNode(withName: "htGSWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftRailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSWSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayloftRailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSWCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayloftRailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSWBase(on root: SCNNode) {
        if root.childNode(withName: "htGSWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayloftRailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSWShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softHayloftRailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftRailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
