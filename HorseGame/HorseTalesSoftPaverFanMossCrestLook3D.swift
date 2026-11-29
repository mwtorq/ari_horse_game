import SceneKit
import UIKit

/// Soft HT SoftPaverFanMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaverFanMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFswBlooms(on: root)
        addFswStems(on: root)
        addFswLeaves(on: root)
        addFswBees(on: root)
        addFswDew(on: root)
        addFswGrass(on: root)
        addFswButterfly(on: root)
        addFswStone(on: root)
        addFswSoil(on: root)
        addFswCloth(on: root)
        addFswBase(on: root)
        addFswShadow(on: root)
        polishSoftPaverFanMossCrestMaterials(on: root)
    }

    private static func addFswBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFswBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFswBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaverFanMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFswStems(on root: SCNNode) {
        if root.childNode(withName: "htFswStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFswStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaverFanMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFswLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFswLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFswLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaverFanMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFswBees(on root: SCNNode) {
        if root.childNode(withName: "htFswBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFswBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaverFanMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFswDew(on root: SCNNode) {
        if root.childNode(withName: "htFswDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFswDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaverFanMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFswGrass(on root: SCNNode) {
        if root.childNode(withName: "htFswGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFswGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaverFanMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFswButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFswButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFswButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaverFanMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFswStone(on root: SCNNode) {
        if root.childNode(withName: "htFswStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFswStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaverFanMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFswSoil(on root: SCNNode) {
        if root.childNode(withName: "htFswSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFswSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaverFanMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFswCloth(on root: SCNNode) {
        if root.childNode(withName: "htFswCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFswCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaverFanMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFswBase(on root: SCNNode) {
        if root.childNode(withName: "htFswBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFswBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaverFanMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFswShadow(on root: SCNNode) {
        if root.childNode(withName: "htFswShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFswShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaverFanMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaverFanMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
