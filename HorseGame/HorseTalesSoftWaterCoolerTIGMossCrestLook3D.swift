import SceneKit
import UIKit

/// Soft HT SoftWaterCoolerTIGMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWaterCoolerTIGMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEJXBlooms(on: root)
        addEJXStems(on: root)
        addEJXLeaves(on: root)
        addEJXBees(on: root)
        addEJXDew(on: root)
        addEJXGrass(on: root)
        addEJXButterfly(on: root)
        addEJXStone(on: root)
        addEJXSoil(on: root)
        addEJXCloth(on: root)
        addEJXBase(on: root)
        addEJXShadow(on: root)
        polishSoftWaterCoolerTIGMossCrestMaterials(on: root)
    }

    private static func addEJXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEJXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWaterCoolerTIGMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJXStems(on root: SCNNode) {
        if root.childNode(withName: "htEJXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWaterCoolerTIGMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEJXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWaterCoolerTIGMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEJXBees(on root: SCNNode) {
        if root.childNode(withName: "htEJXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWaterCoolerTIGMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJXDew(on root: SCNNode) {
        if root.childNode(withName: "htEJXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWaterCoolerTIGMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEJXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEJXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWaterCoolerTIGMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEJXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEJXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWaterCoolerTIGMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEJXStone(on root: SCNNode) {
        if root.childNode(withName: "htEJXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWaterCoolerTIGMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEJXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEJXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterCoolerTIGMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEJXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterCoolerTIGMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJXBase(on root: SCNNode) {
        if root.childNode(withName: "htEJXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterCoolerTIGMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEJXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEJXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEJXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWaterCoolerTIGMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWaterCoolerTIGMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
