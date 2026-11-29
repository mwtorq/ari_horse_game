import SceneKit
import UIKit

/// Soft HT SoftSharkToothMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSharkToothMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addXmjBlooms(on: root)
        addXmjStems(on: root)
        addXmjLeaves(on: root)
        addXmjBees(on: root)
        addXmjDew(on: root)
        addXmjGrass(on: root)
        addXmjButterfly(on: root)
        addXmjStone(on: root)
        addXmjSoil(on: root)
        addXmjCloth(on: root)
        addXmjBase(on: root)
        addXmjShadow(on: root)
        polishSoftSharkToothMossCrestMaterials(on: root)
    }

    private static func addXmjBlooms(on root: SCNNode) {
        if root.childNode(withName: "htXmjBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmjBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSharkToothMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXmjStems(on root: SCNNode) {
        if root.childNode(withName: "htXmjStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmjStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSharkToothMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXmjLeaves(on root: SCNNode) {
        if root.childNode(withName: "htXmjLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmjLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSharkToothMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addXmjBees(on root: SCNNode) {
        if root.childNode(withName: "htXmjBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmjBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSharkToothMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXmjDew(on root: SCNNode) {
        if root.childNode(withName: "htXmjDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmjDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSharkToothMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addXmjGrass(on root: SCNNode) {
        if root.childNode(withName: "htXmjGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmjGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSharkToothMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addXmjButterfly(on root: SCNNode) {
        if root.childNode(withName: "htXmjButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmjButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSharkToothMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addXmjStone(on root: SCNNode) {
        if root.childNode(withName: "htXmjStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmjStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSharkToothMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addXmjSoil(on root: SCNNode) {
        if root.childNode(withName: "htXmjSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmjSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSharkToothMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXmjCloth(on root: SCNNode) {
        if root.childNode(withName: "htXmjCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmjCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSharkToothMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXmjBase(on root: SCNNode) {
        if root.childNode(withName: "htXmjBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmjBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSharkToothMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addXmjShadow(on root: SCNNode) {
        if root.childNode(withName: "htXmjShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htXmjShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSharkToothMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSharkToothMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
