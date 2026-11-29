import SceneKit
import UIKit

/// Soft HT SoftBridleOilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBridleOilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHOJBlooms(on: root)
        addHOJStems(on: root)
        addHOJLeaves(on: root)
        addHOJBees(on: root)
        addHOJDew(on: root)
        addHOJGrass(on: root)
        addHOJButterfly(on: root)
        addHOJStone(on: root)
        addHOJSoil(on: root)
        addHOJCloth(on: root)
        addHOJBase(on: root)
        addHOJShadow(on: root)
        polishSoftBridleOilMossCrestMaterials(on: root)
    }

    private static func addHOJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHOJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBridleOilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOJStems(on root: SCNNode) {
        if root.childNode(withName: "htHOJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBridleOilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHOJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBridleOilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHOJBees(on root: SCNNode) {
        if root.childNode(withName: "htHOJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBridleOilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOJDew(on root: SCNNode) {
        if root.childNode(withName: "htHOJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBridleOilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHOJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHOJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBridleOilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHOJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHOJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBridleOilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHOJStone(on root: SCNNode) {
        if root.childNode(withName: "htHOJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBridleOilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHOJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHOJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBridleOilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHOJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBridleOilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOJBase(on root: SCNNode) {
        if root.childNode(withName: "htHOJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBridleOilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHOJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHOJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHOJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBridleOilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBridleOilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
