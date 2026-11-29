import SceneKit
import UIKit

/// Soft HT SoftHoofOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBMBlooms(on: root)
        addBBMStems(on: root)
        addBBMLeaves(on: root)
        addBBMBees(on: root)
        addBBMDew(on: root)
        addBBMGrass(on: root)
        addBBMButterfly(on: root)
        addBBMStone(on: root)
        addBBMSoil(on: root)
        addBBMCloth(on: root)
        addBBMBase(on: root)
        addBBMShadow(on: root)
        polishSoftHoofOilMossCrestMaterials(on: root)
    }

    private static func addBBMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBMStems(on root: SCNNode) {
        if root.childNode(withName: "htBBMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBMBees(on root: SCNNode) {
        if root.childNode(withName: "htBBMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBMDew(on root: SCNNode) {
        if root.childNode(withName: "htBBMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBMGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBMStone(on root: SCNNode) {
        if root.childNode(withName: "htBBMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBMSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBMCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBMBase(on root: SCNNode) {
        if root.childNode(withName: "htBBMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBMShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softHoofOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
