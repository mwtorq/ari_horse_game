import SceneKit
import UIKit

/// Soft HT SoftHoofBlackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHoofBlackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCPBlooms(on: root)
        addBCPStems(on: root)
        addBCPLeaves(on: root)
        addBCPBees(on: root)
        addBCPDew(on: root)
        addBCPGrass(on: root)
        addBCPButterfly(on: root)
        addBCPStone(on: root)
        addBCPSoil(on: root)
        addBCPCloth(on: root)
        addBCPBase(on: root)
        addBCPShadow(on: root)
        polishSoftHoofBlackMossCrestMaterials(on: root)
    }

    private static func addBCPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHoofBlackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCPStems(on root: SCNNode) {
        if root.childNode(withName: "htBCPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHoofBlackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHoofBlackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCPBees(on root: SCNNode) {
        if root.childNode(withName: "htBCPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHoofBlackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCPDew(on root: SCNNode) {
        if root.childNode(withName: "htBCPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHoofBlackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCPGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHoofBlackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHoofBlackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCPStone(on root: SCNNode) {
        if root.childNode(withName: "htBCPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHoofBlackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCPSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoofBlackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCPCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoofBlackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCPBase(on root: SCNNode) {
        if root.childNode(withName: "htBCPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoofBlackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCPShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHoofBlackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHoofBlackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
