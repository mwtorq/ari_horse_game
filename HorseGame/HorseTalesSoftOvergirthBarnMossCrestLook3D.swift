import SceneKit
import UIKit

/// Soft HT SoftOvergirthBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOvergirthBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJQBlooms(on: root)
        addFJQStems(on: root)
        addFJQLeaves(on: root)
        addFJQBees(on: root)
        addFJQDew(on: root)
        addFJQGrass(on: root)
        addFJQButterfly(on: root)
        addFJQStone(on: root)
        addFJQSoil(on: root)
        addFJQCloth(on: root)
        addFJQBase(on: root)
        addFJQShadow(on: root)
        polishSoftOvergirthBarnMossCrestMaterials(on: root)
    }

    private static func addFJQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softOvergirthBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJQStems(on root: SCNNode) {
        if root.childNode(withName: "htFJQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softOvergirthBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softOvergirthBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJQBees(on root: SCNNode) {
        if root.childNode(withName: "htFJQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softOvergirthBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJQDew(on root: SCNNode) {
        if root.childNode(withName: "htFJQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softOvergirthBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softOvergirthBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softOvergirthBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJQStone(on root: SCNNode) {
        if root.childNode(withName: "htFJQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softOvergirthBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOvergirthBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOvergirthBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJQBase(on root: SCNNode) {
        if root.childNode(withName: "htFJQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOvergirthBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softOvergirthBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOvergirthBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
