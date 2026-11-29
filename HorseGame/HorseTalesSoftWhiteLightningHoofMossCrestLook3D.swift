import SceneKit
import UIKit

/// Soft HT SoftWhiteLightningHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWhiteLightningHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFATBlooms(on: root)
        addFATStems(on: root)
        addFATLeaves(on: root)
        addFATBees(on: root)
        addFATDew(on: root)
        addFATGrass(on: root)
        addFATButterfly(on: root)
        addFATStone(on: root)
        addFATSoil(on: root)
        addFATCloth(on: root)
        addFATBase(on: root)
        addFATShadow(on: root)
        polishSoftWhiteLightningHoofMossCrestMaterials(on: root)
    }

    private static func addFATBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFATBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFATBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softWhiteLightningHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFATStems(on root: SCNNode) {
        if root.childNode(withName: "htFATStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFATStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softWhiteLightningHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFATLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFATLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFATLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softWhiteLightningHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFATBees(on root: SCNNode) {
        if root.childNode(withName: "htFATBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFATBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softWhiteLightningHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFATDew(on root: SCNNode) {
        if root.childNode(withName: "htFATDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFATDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softWhiteLightningHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFATGrass(on root: SCNNode) {
        if root.childNode(withName: "htFATGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFATGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softWhiteLightningHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFATButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFATButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFATButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softWhiteLightningHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFATStone(on root: SCNNode) {
        if root.childNode(withName: "htFATStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFATStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softWhiteLightningHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFATSoil(on root: SCNNode) {
        if root.childNode(withName: "htFATSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFATSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWhiteLightningHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFATCloth(on root: SCNNode) {
        if root.childNode(withName: "htFATCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFATCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWhiteLightningHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFATBase(on root: SCNNode) {
        if root.childNode(withName: "htFATBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFATBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWhiteLightningHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFATShadow(on root: SCNNode) {
        if root.childNode(withName: "htFATShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFATShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softWhiteLightningHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWhiteLightningHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
