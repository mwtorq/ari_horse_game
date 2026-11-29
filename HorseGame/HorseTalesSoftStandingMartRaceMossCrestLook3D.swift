import SceneKit
import UIKit

/// Soft HT SoftStandingMartRaceMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStandingMartRaceMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMJBlooms(on: root)
        addGMJStems(on: root)
        addGMJLeaves(on: root)
        addGMJBees(on: root)
        addGMJDew(on: root)
        addGMJGrass(on: root)
        addGMJButterfly(on: root)
        addGMJStone(on: root)
        addGMJSoil(on: root)
        addGMJCloth(on: root)
        addGMJBase(on: root)
        addGMJShadow(on: root)
        polishSoftStandingMartRaceMossCrestMaterials(on: root)
    }

    private static func addGMJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStandingMartRaceMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMJStems(on root: SCNNode) {
        if root.childNode(withName: "htGMJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStandingMartRaceMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStandingMartRaceMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMJBees(on root: SCNNode) {
        if root.childNode(withName: "htGMJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStandingMartRaceMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMJDew(on root: SCNNode) {
        if root.childNode(withName: "htGMJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStandingMartRaceMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMJGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStandingMartRaceMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStandingMartRaceMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMJStone(on root: SCNNode) {
        if root.childNode(withName: "htGMJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStandingMartRaceMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMJSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStandingMartRaceMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMJCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStandingMartRaceMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMJBase(on root: SCNNode) {
        if root.childNode(withName: "htGMJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStandingMartRaceMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMJShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStandingMartRaceMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStandingMartRaceMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
