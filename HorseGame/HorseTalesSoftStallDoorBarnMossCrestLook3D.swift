import SceneKit
import UIKit

/// Soft HT SoftStallDoorBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStallDoorBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFQQBlooms(on: root)
        addFQQStems(on: root)
        addFQQLeaves(on: root)
        addFQQBees(on: root)
        addFQQDew(on: root)
        addFQQGrass(on: root)
        addFQQButterfly(on: root)
        addFQQStone(on: root)
        addFQQSoil(on: root)
        addFQQCloth(on: root)
        addFQQBase(on: root)
        addFQQShadow(on: root)
        polishSoftStallDoorBarnMossCrestMaterials(on: root)
    }

    private static func addFQQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFQQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softStallDoorBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQQStems(on root: SCNNode) {
        if root.childNode(withName: "htFQQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softStallDoorBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFQQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softStallDoorBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFQQBees(on root: SCNNode) {
        if root.childNode(withName: "htFQQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softStallDoorBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQQDew(on root: SCNNode) {
        if root.childNode(withName: "htFQQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softStallDoorBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFQQGrass(on root: SCNNode) {
        if root.childNode(withName: "htFQQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softStallDoorBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFQQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFQQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softStallDoorBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFQQStone(on root: SCNNode) {
        if root.childNode(withName: "htFQQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softStallDoorBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFQQSoil(on root: SCNNode) {
        if root.childNode(withName: "htFQQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallDoorBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQQCloth(on root: SCNNode) {
        if root.childNode(withName: "htFQQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallDoorBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQQBase(on root: SCNNode) {
        if root.childNode(withName: "htFQQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallDoorBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFQQShadow(on root: SCNNode) {
        if root.childNode(withName: "htFQQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFQQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softStallDoorBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStallDoorBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
