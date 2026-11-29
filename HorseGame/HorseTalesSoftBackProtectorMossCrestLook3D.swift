import SceneKit
import UIKit

/// Soft HT SoftBackProtectorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBackProtectorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGNPBlooms(on: root)
        addGNPStems(on: root)
        addGNPLeaves(on: root)
        addGNPBees(on: root)
        addGNPDew(on: root)
        addGNPGrass(on: root)
        addGNPButterfly(on: root)
        addGNPStone(on: root)
        addGNPSoil(on: root)
        addGNPCloth(on: root)
        addGNPBase(on: root)
        addGNPShadow(on: root)
        polishSoftBackProtectorMossCrestMaterials(on: root)
    }

    private static func addGNPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGNPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBackProtectorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNPStems(on root: SCNNode) {
        if root.childNode(withName: "htGNPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBackProtectorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGNPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBackProtectorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGNPBees(on root: SCNNode) {
        if root.childNode(withName: "htGNPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBackProtectorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNPDew(on root: SCNNode) {
        if root.childNode(withName: "htGNPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBackProtectorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGNPGrass(on root: SCNNode) {
        if root.childNode(withName: "htGNPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBackProtectorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGNPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGNPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBackProtectorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGNPStone(on root: SCNNode) {
        if root.childNode(withName: "htGNPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBackProtectorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGNPSoil(on root: SCNNode) {
        if root.childNode(withName: "htGNPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBackProtectorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNPCloth(on root: SCNNode) {
        if root.childNode(withName: "htGNPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBackProtectorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNPBase(on root: SCNNode) {
        if root.childNode(withName: "htGNPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBackProtectorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGNPShadow(on root: SCNNode) {
        if root.childNode(withName: "htGNPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGNPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBackProtectorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBackProtectorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
