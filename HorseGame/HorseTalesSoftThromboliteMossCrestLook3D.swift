import SceneKit
import UIKit

/// Soft HT SoftThromboliteMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThromboliteMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNsjBlooms(on: root)
        addNsjStems(on: root)
        addNsjLeaves(on: root)
        addNsjBees(on: root)
        addNsjDew(on: root)
        addNsjGrass(on: root)
        addNsjButterfly(on: root)
        addNsjStone(on: root)
        addNsjSoil(on: root)
        addNsjCloth(on: root)
        addNsjBase(on: root)
        addNsjShadow(on: root)
        polishSoftThromboliteMossCrestMaterials(on: root)
    }

    private static func addNsjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNsjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softThromboliteMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNsjStems(on root: SCNNode) {
        if root.childNode(withName: "htNsjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softThromboliteMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNsjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNsjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softThromboliteMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNsjBees(on root: SCNNode) {
        if root.childNode(withName: "htNsjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softThromboliteMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNsjDew(on root: SCNNode) {
        if root.childNode(withName: "htNsjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softThromboliteMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNsjGrass(on root: SCNNode) {
        if root.childNode(withName: "htNsjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softThromboliteMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNsjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNsjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softThromboliteMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNsjStone(on root: SCNNode) {
        if root.childNode(withName: "htNsjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softThromboliteMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNsjSoil(on root: SCNNode) {
        if root.childNode(withName: "htNsjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThromboliteMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNsjCloth(on root: SCNNode) {
        if root.childNode(withName: "htNsjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThromboliteMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNsjBase(on root: SCNNode) {
        if root.childNode(withName: "htNsjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThromboliteMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNsjShadow(on root: SCNNode) {
        if root.childNode(withName: "htNsjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNsjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softThromboliteMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThromboliteMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
