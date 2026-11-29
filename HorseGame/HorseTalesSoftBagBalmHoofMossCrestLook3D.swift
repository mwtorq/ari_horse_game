import SceneKit
import UIKit

/// Soft HT SoftBagBalmHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBagBalmHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDMBlooms(on: root)
        addFDMStems(on: root)
        addFDMLeaves(on: root)
        addFDMBees(on: root)
        addFDMDew(on: root)
        addFDMGrass(on: root)
        addFDMButterfly(on: root)
        addFDMStone(on: root)
        addFDMSoil(on: root)
        addFDMCloth(on: root)
        addFDMBase(on: root)
        addFDMShadow(on: root)
        polishSoftBagBalmHoofMossCrestMaterials(on: root)
    }

    private static func addFDMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDMBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softBagBalmHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDMStems(on root: SCNNode) {
        if root.childNode(withName: "htFDMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDMStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softBagBalmHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDMLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softBagBalmHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDMBees(on root: SCNNode) {
        if root.childNode(withName: "htFDMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDMBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softBagBalmHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDMDew(on root: SCNNode) {
        if root.childNode(withName: "htFDMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDMDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softBagBalmHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDMGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDMGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softBagBalmHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDMButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softBagBalmHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDMStone(on root: SCNNode) {
        if root.childNode(withName: "htFDMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDMStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softBagBalmHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDMSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDMSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBagBalmHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDMCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDMCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBagBalmHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDMBase(on root: SCNNode) {
        if root.childNode(withName: "htFDMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDMBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBagBalmHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDMShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDMShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softBagBalmHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBagBalmHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
