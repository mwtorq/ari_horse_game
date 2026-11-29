import SceneKit
import UIKit

/// Soft HT SoftTreeClubmossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTreeClubmossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addYaaBlooms(on: root)
        addYaaStems(on: root)
        addYaaLeaves(on: root)
        addYaaBees(on: root)
        addYaaDew(on: root)
        addYaaGrass(on: root)
        addYaaButterfly(on: root)
        addYaaStone(on: root)
        addYaaSoil(on: root)
        addYaaCloth(on: root)
        addYaaBase(on: root)
        addYaaShadow(on: root)
        polishSoftTreeClubmossCrestMaterials(on: root)
    }

    private static func addYaaBlooms(on root: SCNNode) {
        if root.childNode(withName: "htYaaBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaaBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTreeClubmossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYaaStems(on root: SCNNode) {
        if root.childNode(withName: "htYaaStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaaStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTreeClubmossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYaaLeaves(on root: SCNNode) {
        if root.childNode(withName: "htYaaLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaaLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTreeClubmossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addYaaBees(on root: SCNNode) {
        if root.childNode(withName: "htYaaBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaaBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTreeClubmossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYaaDew(on root: SCNNode) {
        if root.childNode(withName: "htYaaDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaaDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTreeClubmossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addYaaGrass(on root: SCNNode) {
        if root.childNode(withName: "htYaaGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaaGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTreeClubmossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addYaaButterfly(on root: SCNNode) {
        if root.childNode(withName: "htYaaButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaaButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTreeClubmossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addYaaStone(on root: SCNNode) {
        if root.childNode(withName: "htYaaStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaaStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTreeClubmossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addYaaSoil(on root: SCNNode) {
        if root.childNode(withName: "htYaaSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaaSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreeClubmossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYaaCloth(on root: SCNNode) {
        if root.childNode(withName: "htYaaCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaaCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreeClubmossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYaaBase(on root: SCNNode) {
        if root.childNode(withName: "htYaaBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaaBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreeClubmossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addYaaShadow(on root: SCNNode) {
        if root.childNode(withName: "htYaaShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htYaaShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTreeClubmossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTreeClubmossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
