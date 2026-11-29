import SceneKit
import UIKit

/// Soft HT SoftBarnAEDCabinetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnAEDCabinetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGPQBlooms(on: root)
        addGPQStems(on: root)
        addGPQLeaves(on: root)
        addGPQBees(on: root)
        addGPQDew(on: root)
        addGPQGrass(on: root)
        addGPQButterfly(on: root)
        addGPQStone(on: root)
        addGPQSoil(on: root)
        addGPQCloth(on: root)
        addGPQBase(on: root)
        addGPQShadow(on: root)
        polishSoftBarnAEDCabinetMossCrestMaterials(on: root)
    }

    private static func addGPQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGPQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPQBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnAEDCabinetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPQStems(on root: SCNNode) {
        if root.childNode(withName: "htGPQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPQStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnAEDCabinetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGPQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPQLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnAEDCabinetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGPQBees(on root: SCNNode) {
        if root.childNode(withName: "htGPQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPQBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnAEDCabinetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPQDew(on root: SCNNode) {
        if root.childNode(withName: "htGPQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPQDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnAEDCabinetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGPQGrass(on root: SCNNode) {
        if root.childNode(withName: "htGPQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPQGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnAEDCabinetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGPQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGPQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPQButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnAEDCabinetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGPQStone(on root: SCNNode) {
        if root.childNode(withName: "htGPQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPQStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnAEDCabinetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGPQSoil(on root: SCNNode) {
        if root.childNode(withName: "htGPQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPQSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnAEDCabinetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPQCloth(on root: SCNNode) {
        if root.childNode(withName: "htGPQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPQCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnAEDCabinetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPQBase(on root: SCNNode) {
        if root.childNode(withName: "htGPQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPQBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnAEDCabinetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGPQShadow(on root: SCNNode) {
        if root.childNode(withName: "htGPQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGPQShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBarnAEDCabinetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnAEDCabinetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
