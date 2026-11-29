import SceneKit
import UIKit

/// Soft HT SoftOvenThermometerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOvenThermometerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDYJBlooms(on: root)
        addDYJStems(on: root)
        addDYJLeaves(on: root)
        addDYJBees(on: root)
        addDYJDew(on: root)
        addDYJGrass(on: root)
        addDYJButterfly(on: root)
        addDYJStone(on: root)
        addDYJSoil(on: root)
        addDYJCloth(on: root)
        addDYJBase(on: root)
        addDYJShadow(on: root)
        polishSoftOvenThermometerMossCrestMaterials(on: root)
    }

    private static func addDYJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDYJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOvenThermometerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYJStems(on root: SCNNode) {
        if root.childNode(withName: "htDYJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOvenThermometerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDYJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOvenThermometerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDYJBees(on root: SCNNode) {
        if root.childNode(withName: "htDYJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOvenThermometerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYJDew(on root: SCNNode) {
        if root.childNode(withName: "htDYJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOvenThermometerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDYJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDYJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOvenThermometerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDYJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDYJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOvenThermometerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDYJStone(on root: SCNNode) {
        if root.childNode(withName: "htDYJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOvenThermometerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDYJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDYJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOvenThermometerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDYJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOvenThermometerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYJBase(on root: SCNNode) {
        if root.childNode(withName: "htDYJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOvenThermometerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDYJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDYJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDYJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOvenThermometerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOvenThermometerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
