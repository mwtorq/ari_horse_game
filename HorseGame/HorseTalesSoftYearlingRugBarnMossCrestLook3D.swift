import SceneKit
import UIKit

/// Soft HT SoftYearlingRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftYearlingRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFZQBlooms(on: root)
        addFZQStems(on: root)
        addFZQLeaves(on: root)
        addFZQBees(on: root)
        addFZQDew(on: root)
        addFZQGrass(on: root)
        addFZQButterfly(on: root)
        addFZQStone(on: root)
        addFZQSoil(on: root)
        addFZQCloth(on: root)
        addFZQBase(on: root)
        addFZQShadow(on: root)
        polishSoftYearlingRugBarnMossCrestMaterials(on: root)
    }

    private static func addFZQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFZQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softYearlingRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZQStems(on root: SCNNode) {
        if root.childNode(withName: "htFZQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softYearlingRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFZQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softYearlingRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFZQBees(on root: SCNNode) {
        if root.childNode(withName: "htFZQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softYearlingRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZQDew(on root: SCNNode) {
        if root.childNode(withName: "htFZQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softYearlingRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFZQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFZQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softYearlingRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFZQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFZQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softYearlingRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFZQStone(on root: SCNNode) {
        if root.childNode(withName: "htFZQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softYearlingRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFZQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFZQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYearlingRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFZQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYearlingRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZQBase(on root: SCNNode) {
        if root.childNode(withName: "htFZQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYearlingRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFZQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFZQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFZQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softYearlingRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftYearlingRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
