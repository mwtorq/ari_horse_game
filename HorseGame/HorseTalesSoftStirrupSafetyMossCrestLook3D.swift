import SceneKit
import UIKit

/// Soft HT SoftStirrupSafetyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStirrupSafetyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHWJBlooms(on: root)
        addHWJStems(on: root)
        addHWJLeaves(on: root)
        addHWJBees(on: root)
        addHWJDew(on: root)
        addHWJGrass(on: root)
        addHWJButterfly(on: root)
        addHWJStone(on: root)
        addHWJSoil(on: root)
        addHWJCloth(on: root)
        addHWJBase(on: root)
        addHWJShadow(on: root)
        polishSoftStirrupSafetyMossCrestMaterials(on: root)
    }

    private static func addHWJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHWJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWJBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStirrupSafetyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWJStems(on root: SCNNode) {
        if root.childNode(withName: "htHWJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWJStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStirrupSafetyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHWJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWJLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStirrupSafetyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHWJBees(on root: SCNNode) {
        if root.childNode(withName: "htHWJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWJBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStirrupSafetyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWJDew(on root: SCNNode) {
        if root.childNode(withName: "htHWJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWJDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStirrupSafetyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHWJGrass(on root: SCNNode) {
        if root.childNode(withName: "htHWJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWJGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStirrupSafetyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHWJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHWJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWJButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStirrupSafetyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHWJStone(on root: SCNNode) {
        if root.childNode(withName: "htHWJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWJStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStirrupSafetyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHWJSoil(on root: SCNNode) {
        if root.childNode(withName: "htHWJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWJSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupSafetyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWJCloth(on root: SCNNode) {
        if root.childNode(withName: "htHWJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWJCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupSafetyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWJBase(on root: SCNNode) {
        if root.childNode(withName: "htHWJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWJBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupSafetyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHWJShadow(on root: SCNNode) {
        if root.childNode(withName: "htHWJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHWJShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softStirrupSafetyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStirrupSafetyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
