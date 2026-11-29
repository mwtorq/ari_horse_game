import SceneKit
import UIKit

/// Soft HT SoftEggCupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEggCupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDWJBlooms(on: root)
        addDWJStems(on: root)
        addDWJLeaves(on: root)
        addDWJBees(on: root)
        addDWJDew(on: root)
        addDWJGrass(on: root)
        addDWJButterfly(on: root)
        addDWJStone(on: root)
        addDWJSoil(on: root)
        addDWJCloth(on: root)
        addDWJBase(on: root)
        addDWJShadow(on: root)
        polishSoftEggCupMossCrestMaterials(on: root)
    }

    private static func addDWJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDWJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWJBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softEggCupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWJStems(on root: SCNNode) {
        if root.childNode(withName: "htDWJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWJStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softEggCupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDWJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWJLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softEggCupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDWJBees(on root: SCNNode) {
        if root.childNode(withName: "htDWJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWJBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softEggCupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWJDew(on root: SCNNode) {
        if root.childNode(withName: "htDWJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWJDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softEggCupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDWJGrass(on root: SCNNode) {
        if root.childNode(withName: "htDWJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWJGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softEggCupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDWJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDWJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWJButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softEggCupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDWJStone(on root: SCNNode) {
        if root.childNode(withName: "htDWJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWJStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softEggCupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDWJSoil(on root: SCNNode) {
        if root.childNode(withName: "htDWJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWJSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEggCupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWJCloth(on root: SCNNode) {
        if root.childNode(withName: "htDWJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWJCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEggCupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWJBase(on root: SCNNode) {
        if root.childNode(withName: "htDWJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWJBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEggCupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDWJShadow(on root: SCNNode) {
        if root.childNode(withName: "htDWJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDWJShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softEggCupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEggCupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
