import SceneKit
import UIKit

/// Soft HT SoftScoreboardBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftScoreboardBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFOMBlooms(on: root)
        addFOMStems(on: root)
        addFOMLeaves(on: root)
        addFOMBees(on: root)
        addFOMDew(on: root)
        addFOMGrass(on: root)
        addFOMButterfly(on: root)
        addFOMStone(on: root)
        addFOMSoil(on: root)
        addFOMCloth(on: root)
        addFOMBase(on: root)
        addFOMShadow(on: root)
        polishSoftScoreboardBarnMossCrestMaterials(on: root)
    }

    private static func addFOMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFOMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOMBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softScoreboardBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOMStems(on root: SCNNode) {
        if root.childNode(withName: "htFOMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOMStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softScoreboardBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFOMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOMLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softScoreboardBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFOMBees(on root: SCNNode) {
        if root.childNode(withName: "htFOMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOMBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softScoreboardBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOMDew(on root: SCNNode) {
        if root.childNode(withName: "htFOMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOMDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softScoreboardBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFOMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFOMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOMGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softScoreboardBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFOMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFOMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOMButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softScoreboardBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFOMStone(on root: SCNNode) {
        if root.childNode(withName: "htFOMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOMStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softScoreboardBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFOMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFOMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOMSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScoreboardBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFOMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOMCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScoreboardBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOMBase(on root: SCNNode) {
        if root.childNode(withName: "htFOMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOMBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScoreboardBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFOMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFOMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFOMShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softScoreboardBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftScoreboardBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
