import SceneKit
import UIKit

/// Soft HT SoftCompassBoxMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCompassBoxMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGtqBlooms(on: root)
        addGtqStems(on: root)
        addGtqLeaves(on: root)
        addGtqBees(on: root)
        addGtqDew(on: root)
        addGtqGrass(on: root)
        addGtqButterfly(on: root)
        addGtqStone(on: root)
        addGtqSoil(on: root)
        addGtqCloth(on: root)
        addGtqBase(on: root)
        addGtqShadow(on: root)
        polishSoftCompassBoxMossCrestMaterials(on: root)
    }

    private static func addGtqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGtqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCompassBoxMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGtqStems(on root: SCNNode) {
        if root.childNode(withName: "htGtqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCompassBoxMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGtqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGtqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCompassBoxMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGtqBees(on root: SCNNode) {
        if root.childNode(withName: "htGtqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCompassBoxMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGtqDew(on root: SCNNode) {
        if root.childNode(withName: "htGtqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCompassBoxMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGtqGrass(on root: SCNNode) {
        if root.childNode(withName: "htGtqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCompassBoxMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGtqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGtqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCompassBoxMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGtqStone(on root: SCNNode) {
        if root.childNode(withName: "htGtqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCompassBoxMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGtqSoil(on root: SCNNode) {
        if root.childNode(withName: "htGtqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompassBoxMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGtqCloth(on root: SCNNode) {
        if root.childNode(withName: "htGtqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompassBoxMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGtqBase(on root: SCNNode) {
        if root.childNode(withName: "htGtqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompassBoxMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGtqShadow(on root: SCNNode) {
        if root.childNode(withName: "htGtqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGtqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCompassBoxMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCompassBoxMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
