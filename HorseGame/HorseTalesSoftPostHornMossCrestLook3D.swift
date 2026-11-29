import SceneKit
import UIKit

/// Soft HT SoftPostHornMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPostHornMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addLfqBlooms(on: root)
        addLfqStems(on: root)
        addLfqLeaves(on: root)
        addLfqBees(on: root)
        addLfqDew(on: root)
        addLfqGrass(on: root)
        addLfqButterfly(on: root)
        addLfqStone(on: root)
        addLfqSoil(on: root)
        addLfqCloth(on: root)
        addLfqBase(on: root)
        addLfqShadow(on: root)
        polishSoftPostHornMossCrestMaterials(on: root)
    }

    private static func addLfqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htLfqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLfqBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPostHornMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLfqStems(on root: SCNNode) {
        if root.childNode(withName: "htLfqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLfqStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPostHornMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLfqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htLfqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLfqLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPostHornMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addLfqBees(on root: SCNNode) {
        if root.childNode(withName: "htLfqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLfqBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPostHornMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLfqDew(on root: SCNNode) {
        if root.childNode(withName: "htLfqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLfqDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPostHornMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addLfqGrass(on root: SCNNode) {
        if root.childNode(withName: "htLfqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLfqGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPostHornMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addLfqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htLfqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLfqButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPostHornMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addLfqStone(on root: SCNNode) {
        if root.childNode(withName: "htLfqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLfqStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPostHornMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addLfqSoil(on root: SCNNode) {
        if root.childNode(withName: "htLfqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLfqSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPostHornMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLfqCloth(on root: SCNNode) {
        if root.childNode(withName: "htLfqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLfqCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPostHornMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLfqBase(on root: SCNNode) {
        if root.childNode(withName: "htLfqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLfqBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPostHornMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addLfqShadow(on root: SCNNode) {
        if root.childNode(withName: "htLfqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htLfqShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPostHornMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPostHornMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
