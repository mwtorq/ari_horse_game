import SceneKit
import UIKit

/// Soft HT SoftThermometerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThermometerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBATBlooms(on: root)
        addBATStems(on: root)
        addBATLeaves(on: root)
        addBATBees(on: root)
        addBATDew(on: root)
        addBATGrass(on: root)
        addBATButterfly(on: root)
        addBATStone(on: root)
        addBATSoil(on: root)
        addBATCloth(on: root)
        addBATBase(on: root)
        addBATShadow(on: root)
        polishSoftThermometerMossCrestMaterials(on: root)
    }

    private static func addBATBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBATBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBATBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softThermometerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBATStems(on root: SCNNode) {
        if root.childNode(withName: "htBATStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBATStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softThermometerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBATLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBATLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBATLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softThermometerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBATBees(on root: SCNNode) {
        if root.childNode(withName: "htBATBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBATBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softThermometerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBATDew(on root: SCNNode) {
        if root.childNode(withName: "htBATDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBATDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softThermometerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBATGrass(on root: SCNNode) {
        if root.childNode(withName: "htBATGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBATGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softThermometerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBATButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBATButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBATButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softThermometerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBATStone(on root: SCNNode) {
        if root.childNode(withName: "htBATStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBATStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softThermometerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBATSoil(on root: SCNNode) {
        if root.childNode(withName: "htBATSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBATSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThermometerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBATCloth(on root: SCNNode) {
        if root.childNode(withName: "htBATCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBATCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThermometerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBATBase(on root: SCNNode) {
        if root.childNode(withName: "htBATBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBATBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThermometerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBATShadow(on root: SCNNode) {
        if root.childNode(withName: "htBATShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBATShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softThermometerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThermometerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
