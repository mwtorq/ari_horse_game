import SceneKit
import UIKit

/// Soft HT SoftSpongeWashBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpongeWashBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRWBlooms(on: root)
        addFRWStems(on: root)
        addFRWLeaves(on: root)
        addFRWBees(on: root)
        addFRWDew(on: root)
        addFRWGrass(on: root)
        addFRWButterfly(on: root)
        addFRWStone(on: root)
        addFRWSoil(on: root)
        addFRWCloth(on: root)
        addFRWBase(on: root)
        addFRWShadow(on: root)
        polishSoftSpongeWashBarnMossCrestMaterials(on: root)
    }

    private static func addFRWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRWBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpongeWashBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRWStems(on root: SCNNode) {
        if root.childNode(withName: "htFRWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRWStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpongeWashBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRWLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpongeWashBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRWBees(on root: SCNNode) {
        if root.childNode(withName: "htFRWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRWBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpongeWashBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRWDew(on root: SCNNode) {
        if root.childNode(withName: "htFRWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRWDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpongeWashBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRWGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpongeWashBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRWButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpongeWashBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRWStone(on root: SCNNode) {
        if root.childNode(withName: "htFRWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRWStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpongeWashBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRWSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpongeWashBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRWCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpongeWashBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRWBase(on root: SCNNode) {
        if root.childNode(withName: "htFRWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRWBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpongeWashBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRWShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSpongeWashBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpongeWashBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
