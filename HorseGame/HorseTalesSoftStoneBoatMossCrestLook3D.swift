import SceneKit
import UIKit

/// Soft HT SoftStoneBoatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStoneBoatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBZWBlooms(on: root)
        addBZWStems(on: root)
        addBZWLeaves(on: root)
        addBZWBees(on: root)
        addBZWDew(on: root)
        addBZWGrass(on: root)
        addBZWButterfly(on: root)
        addBZWStone(on: root)
        addBZWSoil(on: root)
        addBZWCloth(on: root)
        addBZWBase(on: root)
        addBZWShadow(on: root)
        polishSoftStoneBoatMossCrestMaterials(on: root)
    }

    private static func addBZWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBZWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZWBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStoneBoatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZWStems(on root: SCNNode) {
        if root.childNode(withName: "htBZWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZWStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStoneBoatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBZWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZWLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStoneBoatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBZWBees(on root: SCNNode) {
        if root.childNode(withName: "htBZWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZWBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStoneBoatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZWDew(on root: SCNNode) {
        if root.childNode(withName: "htBZWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZWDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStoneBoatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBZWGrass(on root: SCNNode) {
        if root.childNode(withName: "htBZWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZWGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStoneBoatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBZWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBZWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZWButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStoneBoatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBZWStone(on root: SCNNode) {
        if root.childNode(withName: "htBZWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZWStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStoneBoatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBZWSoil(on root: SCNNode) {
        if root.childNode(withName: "htBZWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZWSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStoneBoatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZWCloth(on root: SCNNode) {
        if root.childNode(withName: "htBZWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZWCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStoneBoatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZWBase(on root: SCNNode) {
        if root.childNode(withName: "htBZWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZWBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStoneBoatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBZWShadow(on root: SCNNode) {
        if root.childNode(withName: "htBZWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBZWShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStoneBoatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStoneBoatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
