import SceneKit
import UIKit

/// Soft HT SoftPotatoForkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPotatoForkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMABlooms(on: root)
        addDMAStems(on: root)
        addDMALeaves(on: root)
        addDMABees(on: root)
        addDMADew(on: root)
        addDMAGrass(on: root)
        addDMAButterfly(on: root)
        addDMAStone(on: root)
        addDMASoil(on: root)
        addDMACloth(on: root)
        addDMABase(on: root)
        addDMAShadow(on: root)
        polishSoftPotatoForkMossCrestMaterials(on: root)
    }

    private static func addDMABlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMABlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPotatoForkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMAStems(on root: SCNNode) {
        if root.childNode(withName: "htDMAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMAStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPotatoForkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMALeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMALeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPotatoForkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMABees(on root: SCNNode) {
        if root.childNode(withName: "htDMABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMABees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPotatoForkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMADew(on root: SCNNode) {
        if root.childNode(withName: "htDMADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMADew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPotatoForkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMAGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMAGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPotatoForkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMAButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPotatoForkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMAStone(on root: SCNNode) {
        if root.childNode(withName: "htDMAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMAStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPotatoForkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMASoil(on root: SCNNode) {
        if root.childNode(withName: "htDMASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMASoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPotatoForkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMACloth(on root: SCNNode) {
        if root.childNode(withName: "htDMACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMACloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPotatoForkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMABase(on root: SCNNode) {
        if root.childNode(withName: "htDMABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMABase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPotatoForkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMAShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMAShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPotatoForkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPotatoForkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
