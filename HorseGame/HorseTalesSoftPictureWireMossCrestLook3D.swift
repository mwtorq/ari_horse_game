import SceneKit
import UIKit

/// Soft HT SoftPictureWireMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPictureWireMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDZZBlooms(on: root)
        addDZZStems(on: root)
        addDZZLeaves(on: root)
        addDZZBees(on: root)
        addDZZDew(on: root)
        addDZZGrass(on: root)
        addDZZButterfly(on: root)
        addDZZStone(on: root)
        addDZZSoil(on: root)
        addDZZCloth(on: root)
        addDZZBase(on: root)
        addDZZShadow(on: root)
        polishSoftPictureWireMossCrestMaterials(on: root)
    }

    private static func addDZZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDZZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPictureWireMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZZStems(on root: SCNNode) {
        if root.childNode(withName: "htDZZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPictureWireMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDZZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPictureWireMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDZZBees(on root: SCNNode) {
        if root.childNode(withName: "htDZZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPictureWireMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZZDew(on root: SCNNode) {
        if root.childNode(withName: "htDZZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPictureWireMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDZZGrass(on root: SCNNode) {
        if root.childNode(withName: "htDZZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPictureWireMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDZZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDZZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPictureWireMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDZZStone(on root: SCNNode) {
        if root.childNode(withName: "htDZZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPictureWireMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDZZSoil(on root: SCNNode) {
        if root.childNode(withName: "htDZZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPictureWireMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZZCloth(on root: SCNNode) {
        if root.childNode(withName: "htDZZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPictureWireMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZZBase(on root: SCNNode) {
        if root.childNode(withName: "htDZZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPictureWireMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDZZShadow(on root: SCNNode) {
        if root.childNode(withName: "htDZZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDZZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPictureWireMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPictureWireMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
