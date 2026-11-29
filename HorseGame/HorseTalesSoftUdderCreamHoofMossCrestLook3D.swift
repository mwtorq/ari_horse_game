import SceneKit
import UIKit

/// Soft HT SoftUdderCreamHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUdderCreamHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDNBlooms(on: root)
        addFDNStems(on: root)
        addFDNLeaves(on: root)
        addFDNBees(on: root)
        addFDNDew(on: root)
        addFDNGrass(on: root)
        addFDNButterfly(on: root)
        addFDNStone(on: root)
        addFDNSoil(on: root)
        addFDNCloth(on: root)
        addFDNBase(on: root)
        addFDNShadow(on: root)
        polishSoftUdderCreamHoofMossCrestMaterials(on: root)
    }

    private static func addFDNBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDNBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDNBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softUdderCreamHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDNStems(on root: SCNNode) {
        if root.childNode(withName: "htFDNStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDNStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softUdderCreamHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDNLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDNLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDNLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softUdderCreamHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDNBees(on root: SCNNode) {
        if root.childNode(withName: "htFDNBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDNBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softUdderCreamHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDNDew(on root: SCNNode) {
        if root.childNode(withName: "htFDNDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDNDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softUdderCreamHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDNGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDNGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDNGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softUdderCreamHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDNButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDNButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDNButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softUdderCreamHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDNStone(on root: SCNNode) {
        if root.childNode(withName: "htFDNStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDNStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softUdderCreamHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDNSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDNSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDNSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUdderCreamHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDNCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDNCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDNCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUdderCreamHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDNBase(on root: SCNNode) {
        if root.childNode(withName: "htFDNBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDNBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUdderCreamHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDNShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDNShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDNShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softUdderCreamHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUdderCreamHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
