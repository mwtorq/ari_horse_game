import SceneKit
import UIKit

/// Soft HT SoftSeatCushionMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSeatCushionMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBWOBlooms(on: root)
        addBWOStems(on: root)
        addBWOLeaves(on: root)
        addBWOBees(on: root)
        addBWODew(on: root)
        addBWOGrass(on: root)
        addBWOButterfly(on: root)
        addBWOStone(on: root)
        addBWOSoil(on: root)
        addBWOCloth(on: root)
        addBWOBase(on: root)
        addBWOShadow(on: root)
        polishSoftSeatCushionMossCrestMaterials(on: root)
    }

    private static func addBWOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBWOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSeatCushionMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWOStems(on root: SCNNode) {
        if root.childNode(withName: "htBWOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSeatCushionMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBWOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSeatCushionMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBWOBees(on root: SCNNode) {
        if root.childNode(withName: "htBWOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSeatCushionMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWODew(on root: SCNNode) {
        if root.childNode(withName: "htBWODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSeatCushionMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBWOGrass(on root: SCNNode) {
        if root.childNode(withName: "htBWOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSeatCushionMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBWOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBWOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSeatCushionMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBWOStone(on root: SCNNode) {
        if root.childNode(withName: "htBWOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSeatCushionMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBWOSoil(on root: SCNNode) {
        if root.childNode(withName: "htBWOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeatCushionMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWOCloth(on root: SCNNode) {
        if root.childNode(withName: "htBWOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeatCushionMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWOBase(on root: SCNNode) {
        if root.childNode(withName: "htBWOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeatCushionMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBWOShadow(on root: SCNNode) {
        if root.childNode(withName: "htBWOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBWOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSeatCushionMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSeatCushionMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
