import SceneKit
import UIKit

/// Soft HT SoftHayloftNetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftHayloftNetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGTJBlooms(on: root)
        addGTJStems(on: root)
        addGTJLeaves(on: root)
        addGTJBees(on: root)
        addGTJDew(on: root)
        addGTJGrass(on: root)
        addGTJButterfly(on: root)
        addGTJStone(on: root)
        addGTJSoil(on: root)
        addGTJCloth(on: root)
        addGTJBase(on: root)
        addGTJShadow(on: root)
        polishSoftHayloftNetMossCrestMaterials(on: root)
    }

    private static func addGTJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGTJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softHayloftNetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTJStems(on root: SCNNode) {
        if root.childNode(withName: "htGTJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softHayloftNetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGTJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softHayloftNetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGTJBees(on root: SCNNode) {
        if root.childNode(withName: "htGTJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softHayloftNetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTJDew(on root: SCNNode) {
        if root.childNode(withName: "htGTJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softHayloftNetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGTJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGTJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softHayloftNetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGTJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGTJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softHayloftNetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGTJStone(on root: SCNNode) {
        if root.childNode(withName: "htGTJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softHayloftNetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGTJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGTJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHayloftNetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGTJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHayloftNetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTJBase(on root: SCNNode) {
        if root.childNode(withName: "htGTJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHayloftNetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGTJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGTJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGTJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softHayloftNetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftHayloftNetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
