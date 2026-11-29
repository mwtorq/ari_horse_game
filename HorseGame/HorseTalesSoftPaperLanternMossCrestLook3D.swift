import SceneKit
import UIKit

/// Soft HT SoftPaperLanternMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPaperLanternMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBngBlooms(on: root)
        addBngStems(on: root)
        addBngLeaves(on: root)
        addBngBees(on: root)
        addBngDew(on: root)
        addBngGrass(on: root)
        addBngButterfly(on: root)
        addBngStone(on: root)
        addBngSoil(on: root)
        addBngCloth(on: root)
        addBngBase(on: root)
        addBngShadow(on: root)
        polishSoftPaperLanternMossCrestMaterials(on: root)
    }

    private static func addBngBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBngBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBngBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPaperLanternMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBngStems(on root: SCNNode) {
        if root.childNode(withName: "htBngStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBngStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPaperLanternMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBngLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBngLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBngLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPaperLanternMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBngBees(on root: SCNNode) {
        if root.childNode(withName: "htBngBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBngBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPaperLanternMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBngDew(on root: SCNNode) {
        if root.childNode(withName: "htBngDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBngDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPaperLanternMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBngGrass(on root: SCNNode) {
        if root.childNode(withName: "htBngGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBngGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPaperLanternMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBngButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBngButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBngButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPaperLanternMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBngStone(on root: SCNNode) {
        if root.childNode(withName: "htBngStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBngStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPaperLanternMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBngSoil(on root: SCNNode) {
        if root.childNode(withName: "htBngSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBngSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaperLanternMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBngCloth(on root: SCNNode) {
        if root.childNode(withName: "htBngCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBngCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaperLanternMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBngBase(on root: SCNNode) {
        if root.childNode(withName: "htBngBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBngBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaperLanternMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBngShadow(on root: SCNNode) {
        if root.childNode(withName: "htBngShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBngShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPaperLanternMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPaperLanternMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
