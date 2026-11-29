import SceneKit
import UIKit

/// Soft HT SoftPisoliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPisoliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addQsjBlooms(on: root)
        addQsjStems(on: root)
        addQsjLeaves(on: root)
        addQsjBees(on: root)
        addQsjDew(on: root)
        addQsjGrass(on: root)
        addQsjButterfly(on: root)
        addQsjStone(on: root)
        addQsjSoil(on: root)
        addQsjCloth(on: root)
        addQsjBase(on: root)
        addQsjShadow(on: root)
        polishSoftPisoliteMossCrestMaterials(on: root)
    }

    private static func addQsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htQsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsjBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPisoliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQsjStems(on root: SCNNode) {
        if root.childNode(withName: "htQsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsjStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPisoliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htQsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsjLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPisoliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addQsjBees(on root: SCNNode) {
        if root.childNode(withName: "htQsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsjBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPisoliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQsjDew(on root: SCNNode) {
        if root.childNode(withName: "htQsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsjDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPisoliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addQsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htQsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsjGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPisoliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addQsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htQsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsjButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPisoliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addQsjStone(on root: SCNNode) {
        if root.childNode(withName: "htQsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsjStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPisoliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addQsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htQsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsjSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPisoliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htQsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsjCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPisoliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQsjBase(on root: SCNNode) {
        if root.childNode(withName: "htQsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsjBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPisoliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addQsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htQsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htQsjShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPisoliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPisoliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
