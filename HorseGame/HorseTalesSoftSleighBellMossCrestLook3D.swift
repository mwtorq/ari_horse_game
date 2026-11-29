import SceneKit
import UIKit

/// Soft HT SoftSleighBellMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSleighBellMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIdwBlooms(on: root)
        addIdwStems(on: root)
        addIdwLeaves(on: root)
        addIdwBees(on: root)
        addIdwDew(on: root)
        addIdwGrass(on: root)
        addIdwButterfly(on: root)
        addIdwStone(on: root)
        addIdwSoil(on: root)
        addIdwCloth(on: root)
        addIdwBase(on: root)
        addIdwShadow(on: root)
        polishSoftSleighBellMossCrestMaterials(on: root)
    }

    private static func addIdwBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIdwBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdwBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softSleighBellMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIdwStems(on root: SCNNode) {
        if root.childNode(withName: "htIdwStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdwStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softSleighBellMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIdwLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIdwLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdwLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softSleighBellMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIdwBees(on root: SCNNode) {
        if root.childNode(withName: "htIdwBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdwBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softSleighBellMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIdwDew(on root: SCNNode) {
        if root.childNode(withName: "htIdwDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdwDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softSleighBellMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIdwGrass(on root: SCNNode) {
        if root.childNode(withName: "htIdwGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdwGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softSleighBellMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIdwButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIdwButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdwButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softSleighBellMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIdwStone(on root: SCNNode) {
        if root.childNode(withName: "htIdwStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdwStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softSleighBellMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIdwSoil(on root: SCNNode) {
        if root.childNode(withName: "htIdwSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdwSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSleighBellMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIdwCloth(on root: SCNNode) {
        if root.childNode(withName: "htIdwCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdwCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSleighBellMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIdwBase(on root: SCNNode) {
        if root.childNode(withName: "htIdwBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdwBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSleighBellMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIdwShadow(on root: SCNNode) {
        if root.childNode(withName: "htIdwShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIdwShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softSleighBellMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSleighBellMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
