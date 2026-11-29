import SceneKit
import UIKit

/// Soft HT SoftBobbinTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBobbinTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKDWBlooms(on: root)
        addKDWStems(on: root)
        addKDWLeaves(on: root)
        addKDWBees(on: root)
        addKDWDew(on: root)
        addKDWGrass(on: root)
        addKDWButterfly(on: root)
        addKDWStone(on: root)
        addKDWSoil(on: root)
        addKDWCloth(on: root)
        addKDWBase(on: root)
        addKDWShadow(on: root)
        polishSoftBobbinTagBarnMossCrestMaterials(on: root)
    }

    private static func addKDWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKDWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDWBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBobbinTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDWStems(on root: SCNNode) {
        if root.childNode(withName: "htKDWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDWStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBobbinTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKDWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDWLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBobbinTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKDWBees(on root: SCNNode) {
        if root.childNode(withName: "htKDWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDWBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBobbinTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDWDew(on root: SCNNode) {
        if root.childNode(withName: "htKDWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDWDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBobbinTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKDWGrass(on root: SCNNode) {
        if root.childNode(withName: "htKDWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDWGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBobbinTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKDWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKDWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDWButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBobbinTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKDWStone(on root: SCNNode) {
        if root.childNode(withName: "htKDWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDWStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBobbinTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKDWSoil(on root: SCNNode) {
        if root.childNode(withName: "htKDWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDWSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBobbinTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDWCloth(on root: SCNNode) {
        if root.childNode(withName: "htKDWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDWCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBobbinTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDWBase(on root: SCNNode) {
        if root.childNode(withName: "htKDWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDWBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBobbinTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKDWShadow(on root: SCNNode) {
        if root.childNode(withName: "htKDWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKDWShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBobbinTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBobbinTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
