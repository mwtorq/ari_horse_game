import SceneKit
import UIKit

/// Soft HT SoftBridleShelfMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleShelfMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHORBlooms(on: root)
        addHORStems(on: root)
        addHORLeaves(on: root)
        addHORBees(on: root)
        addHORDew(on: root)
        addHORGrass(on: root)
        addHORButterfly(on: root)
        addHORStone(on: root)
        addHORSoil(on: root)
        addHORCloth(on: root)
        addHORBase(on: root)
        addHORShadow(on: root)
        polishSoftBridleShelfMossCrestMaterials(on: root)
    }

    private static func addHORBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHORBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHORBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleShelfMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHORStems(on root: SCNNode) {
        if root.childNode(withName: "htHORStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHORStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleShelfMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHORLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHORLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHORLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleShelfMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHORBees(on root: SCNNode) {
        if root.childNode(withName: "htHORBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHORBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleShelfMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHORDew(on root: SCNNode) {
        if root.childNode(withName: "htHORDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHORDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleShelfMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHORGrass(on root: SCNNode) {
        if root.childNode(withName: "htHORGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHORGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleShelfMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHORButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHORButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHORButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleShelfMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHORStone(on root: SCNNode) {
        if root.childNode(withName: "htHORStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHORStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleShelfMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHORSoil(on root: SCNNode) {
        if root.childNode(withName: "htHORSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHORSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleShelfMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHORCloth(on root: SCNNode) {
        if root.childNode(withName: "htHORCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHORCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleShelfMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHORBase(on root: SCNNode) {
        if root.childNode(withName: "htHORBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHORBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleShelfMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHORShadow(on root: SCNNode) {
        if root.childNode(withName: "htHORShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHORShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBridleShelfMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleShelfMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
