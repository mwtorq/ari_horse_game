import SceneKit
import UIKit

/// Soft HT SoftBitRollerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBitRollerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHZJBlooms(on: root)
        addHZJStems(on: root)
        addHZJLeaves(on: root)
        addHZJBees(on: root)
        addHZJDew(on: root)
        addHZJGrass(on: root)
        addHZJButterfly(on: root)
        addHZJStone(on: root)
        addHZJSoil(on: root)
        addHZJCloth(on: root)
        addHZJBase(on: root)
        addHZJShadow(on: root)
        polishSoftBitRollerMossCrestMaterials(on: root)
    }

    private static func addHZJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHZJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBitRollerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZJStems(on root: SCNNode) {
        if root.childNode(withName: "htHZJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBitRollerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHZJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBitRollerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHZJBees(on root: SCNNode) {
        if root.childNode(withName: "htHZJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBitRollerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZJDew(on root: SCNNode) {
        if root.childNode(withName: "htHZJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBitRollerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHZJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHZJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBitRollerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHZJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHZJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBitRollerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHZJStone(on root: SCNNode) {
        if root.childNode(withName: "htHZJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBitRollerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHZJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHZJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitRollerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHZJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitRollerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZJBase(on root: SCNNode) {
        if root.childNode(withName: "htHZJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitRollerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHZJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHZJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHZJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBitRollerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBitRollerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
