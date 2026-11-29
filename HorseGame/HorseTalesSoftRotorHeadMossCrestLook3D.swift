import SceneKit
import UIKit

/// Soft HT SoftRotorHeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRotorHeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDNQBlooms(on: root)
        addDNQStems(on: root)
        addDNQLeaves(on: root)
        addDNQBees(on: root)
        addDNQDew(on: root)
        addDNQGrass(on: root)
        addDNQButterfly(on: root)
        addDNQStone(on: root)
        addDNQSoil(on: root)
        addDNQCloth(on: root)
        addDNQBase(on: root)
        addDNQShadow(on: root)
        polishSoftRotorHeadMossCrestMaterials(on: root)
    }

    private static func addDNQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDNQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRotorHeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNQStems(on root: SCNNode) {
        if root.childNode(withName: "htDNQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRotorHeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDNQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRotorHeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDNQBees(on root: SCNNode) {
        if root.childNode(withName: "htDNQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRotorHeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNQDew(on root: SCNNode) {
        if root.childNode(withName: "htDNQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRotorHeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDNQGrass(on root: SCNNode) {
        if root.childNode(withName: "htDNQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRotorHeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDNQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDNQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRotorHeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDNQStone(on root: SCNNode) {
        if root.childNode(withName: "htDNQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRotorHeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDNQSoil(on root: SCNNode) {
        if root.childNode(withName: "htDNQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRotorHeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNQCloth(on root: SCNNode) {
        if root.childNode(withName: "htDNQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRotorHeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNQBase(on root: SCNNode) {
        if root.childNode(withName: "htDNQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRotorHeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDNQShadow(on root: SCNNode) {
        if root.childNode(withName: "htDNQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDNQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRotorHeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRotorHeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
