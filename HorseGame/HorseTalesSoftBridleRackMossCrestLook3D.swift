import SceneKit
import UIKit

/// Soft HT SoftBridleRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJmkBlooms(on: root)
        addJmkStems(on: root)
        addJmkLeaves(on: root)
        addJmkBees(on: root)
        addJmkDew(on: root)
        addJmkGrass(on: root)
        addJmkButterfly(on: root)
        addJmkStone(on: root)
        addJmkSoil(on: root)
        addJmkCloth(on: root)
        addJmkBase(on: root)
        addJmkShadow(on: root)
        polishSoftBridleRackMossCrestMaterials(on: root)
    }

    private static func addJmkBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJmkBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmkBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmkStems(on root: SCNNode) {
        if root.childNode(withName: "htJmkStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmkStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJmkLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJmkLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmkLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJmkBees(on root: SCNNode) {
        if root.childNode(withName: "htJmkBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmkBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmkDew(on root: SCNNode) {
        if root.childNode(withName: "htJmkDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmkDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJmkGrass(on root: SCNNode) {
        if root.childNode(withName: "htJmkGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmkGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJmkButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJmkButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmkButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJmkStone(on root: SCNNode) {
        if root.childNode(withName: "htJmkStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmkStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJmkSoil(on root: SCNNode) {
        if root.childNode(withName: "htJmkSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmkSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmkCloth(on root: SCNNode) {
        if root.childNode(withName: "htJmkCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmkCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmkBase(on root: SCNNode) {
        if root.childNode(withName: "htJmkBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmkBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJmkShadow(on root: SCNNode) {
        if root.childNode(withName: "htJmkShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJmkShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
