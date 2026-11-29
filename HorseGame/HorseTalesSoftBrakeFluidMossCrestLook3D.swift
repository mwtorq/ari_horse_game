import SceneKit
import UIKit

/// Soft HT SoftBrakeFluidMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBrakeFluidMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEDQBlooms(on: root)
        addEDQStems(on: root)
        addEDQLeaves(on: root)
        addEDQBees(on: root)
        addEDQDew(on: root)
        addEDQGrass(on: root)
        addEDQButterfly(on: root)
        addEDQStone(on: root)
        addEDQSoil(on: root)
        addEDQCloth(on: root)
        addEDQBase(on: root)
        addEDQShadow(on: root)
        polishSoftBrakeFluidMossCrestMaterials(on: root)
    }

    private static func addEDQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEDQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBrakeFluidMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDQStems(on root: SCNNode) {
        if root.childNode(withName: "htEDQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBrakeFluidMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEDQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBrakeFluidMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEDQBees(on root: SCNNode) {
        if root.childNode(withName: "htEDQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBrakeFluidMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDQDew(on root: SCNNode) {
        if root.childNode(withName: "htEDQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBrakeFluidMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEDQGrass(on root: SCNNode) {
        if root.childNode(withName: "htEDQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBrakeFluidMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEDQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEDQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBrakeFluidMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEDQStone(on root: SCNNode) {
        if root.childNode(withName: "htEDQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBrakeFluidMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEDQSoil(on root: SCNNode) {
        if root.childNode(withName: "htEDQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrakeFluidMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDQCloth(on root: SCNNode) {
        if root.childNode(withName: "htEDQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrakeFluidMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDQBase(on root: SCNNode) {
        if root.childNode(withName: "htEDQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrakeFluidMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEDQShadow(on root: SCNNode) {
        if root.childNode(withName: "htEDQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEDQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBrakeFluidMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBrakeFluidMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
