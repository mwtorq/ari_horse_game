import SceneKit
import UIKit

/// Soft HT SoftTackTrunkBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTackTrunkBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRABlooms(on: root)
        addFRAStems(on: root)
        addFRALeaves(on: root)
        addFRABees(on: root)
        addFRADew(on: root)
        addFRAGrass(on: root)
        addFRAButterfly(on: root)
        addFRAStone(on: root)
        addFRASoil(on: root)
        addFRACloth(on: root)
        addFRABase(on: root)
        addFRAShadow(on: root)
        polishSoftTackTrunkBarnMossCrestMaterials(on: root)
    }

    private static func addFRABlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softTackTrunkBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRAStems(on root: SCNNode) {
        if root.childNode(withName: "htFRAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softTackTrunkBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRALeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softTackTrunkBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRABees(on root: SCNNode) {
        if root.childNode(withName: "htFRABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softTackTrunkBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRADew(on root: SCNNode) {
        if root.childNode(withName: "htFRADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softTackTrunkBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRAGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softTackTrunkBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softTackTrunkBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRAStone(on root: SCNNode) {
        if root.childNode(withName: "htFRAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softTackTrunkBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRASoil(on root: SCNNode) {
        if root.childNode(withName: "htFRASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackTrunkBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRACloth(on root: SCNNode) {
        if root.childNode(withName: "htFRACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackTrunkBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRABase(on root: SCNNode) {
        if root.childNode(withName: "htFRABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackTrunkBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRAShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softTackTrunkBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTackTrunkBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
