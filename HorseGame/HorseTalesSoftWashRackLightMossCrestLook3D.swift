import SceneKit
import UIKit

/// Soft HT SoftWashRackLightMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackLightMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFQBlooms(on: root)
        addHFQStems(on: root)
        addHFQLeaves(on: root)
        addHFQBees(on: root)
        addHFQDew(on: root)
        addHFQGrass(on: root)
        addHFQButterfly(on: root)
        addHFQStone(on: root)
        addHFQSoil(on: root)
        addHFQCloth(on: root)
        addHFQBase(on: root)
        addHFQShadow(on: root)
        polishSoftWashRackLightMossCrestMaterials(on: root)
    }

    private static func addHFQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackLightMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFQStems(on root: SCNNode) {
        if root.childNode(withName: "htHFQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackLightMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackLightMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFQBees(on root: SCNNode) {
        if root.childNode(withName: "htHFQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackLightMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFQDew(on root: SCNNode) {
        if root.childNode(withName: "htHFQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackLightMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFQGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackLightMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackLightMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFQStone(on root: SCNNode) {
        if root.childNode(withName: "htHFQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackLightMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFQSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashRackLightMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFQCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashRackLightMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFQBase(on root: SCNNode) {
        if root.childNode(withName: "htHFQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashRackLightMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFQShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softWashRackLightMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackLightMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
