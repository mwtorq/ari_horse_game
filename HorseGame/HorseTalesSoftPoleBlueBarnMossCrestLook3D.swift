import SceneKit
import UIKit

/// Soft HT SoftPoleBlueBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPoleBlueBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFNJBlooms(on: root)
        addFNJStems(on: root)
        addFNJLeaves(on: root)
        addFNJBees(on: root)
        addFNJDew(on: root)
        addFNJGrass(on: root)
        addFNJButterfly(on: root)
        addFNJStone(on: root)
        addFNJSoil(on: root)
        addFNJCloth(on: root)
        addFNJBase(on: root)
        addFNJShadow(on: root)
        polishSoftPoleBlueBarnMossCrestMaterials(on: root)
    }

    private static func addFNJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFNJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPoleBlueBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNJStems(on root: SCNNode) {
        if root.childNode(withName: "htFNJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPoleBlueBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFNJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPoleBlueBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFNJBees(on root: SCNNode) {
        if root.childNode(withName: "htFNJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPoleBlueBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNJDew(on root: SCNNode) {
        if root.childNode(withName: "htFNJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPoleBlueBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFNJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFNJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPoleBlueBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFNJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFNJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPoleBlueBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFNJStone(on root: SCNNode) {
        if root.childNode(withName: "htFNJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPoleBlueBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFNJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFNJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPoleBlueBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFNJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPoleBlueBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNJBase(on root: SCNNode) {
        if root.childNode(withName: "htFNJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPoleBlueBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFNJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFNJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFNJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPoleBlueBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPoleBlueBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
