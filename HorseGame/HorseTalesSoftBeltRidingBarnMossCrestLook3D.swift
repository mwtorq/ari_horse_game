import SceneKit
import UIKit

/// Soft HT SoftBeltRidingBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBeltRidingBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFKWBlooms(on: root)
        addFKWStems(on: root)
        addFKWLeaves(on: root)
        addFKWBees(on: root)
        addFKWDew(on: root)
        addFKWGrass(on: root)
        addFKWButterfly(on: root)
        addFKWStone(on: root)
        addFKWSoil(on: root)
        addFKWCloth(on: root)
        addFKWBase(on: root)
        addFKWShadow(on: root)
        polishSoftBeltRidingBarnMossCrestMaterials(on: root)
    }

    private static func addFKWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFKWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBeltRidingBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKWStems(on root: SCNNode) {
        if root.childNode(withName: "htFKWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBeltRidingBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFKWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBeltRidingBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFKWBees(on root: SCNNode) {
        if root.childNode(withName: "htFKWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBeltRidingBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKWDew(on root: SCNNode) {
        if root.childNode(withName: "htFKWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBeltRidingBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFKWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFKWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBeltRidingBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFKWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFKWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBeltRidingBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFKWStone(on root: SCNNode) {
        if root.childNode(withName: "htFKWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBeltRidingBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFKWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFKWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeltRidingBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFKWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeltRidingBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKWBase(on root: SCNNode) {
        if root.childNode(withName: "htFKWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeltRidingBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFKWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFKWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFKWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBeltRidingBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBeltRidingBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
