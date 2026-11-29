import SceneKit
import UIKit

/// Soft HT SoftCartTrackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCartTrackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addTweBlooms(on: root)
        addTweStems(on: root)
        addTweLeaves(on: root)
        addTweBees(on: root)
        addTweDew(on: root)
        addTweGrass(on: root)
        addTweButterfly(on: root)
        addTweStone(on: root)
        addTweSoil(on: root)
        addTweCloth(on: root)
        addTweBase(on: root)
        addTweShadow(on: root)
        polishSoftCartTrackMossCrestMaterials(on: root)
    }

    private static func addTweBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTweBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTweBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCartTrackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTweStems(on root: SCNNode) {
        if root.childNode(withName: "htTweStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTweStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCartTrackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTweLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTweLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTweLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCartTrackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTweBees(on root: SCNNode) {
        if root.childNode(withName: "htTweBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTweBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCartTrackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTweDew(on root: SCNNode) {
        if root.childNode(withName: "htTweDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTweDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCartTrackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTweGrass(on root: SCNNode) {
        if root.childNode(withName: "htTweGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTweGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCartTrackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTweButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTweButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTweButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCartTrackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTweStone(on root: SCNNode) {
        if root.childNode(withName: "htTweStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTweStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCartTrackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTweSoil(on root: SCNNode) {
        if root.childNode(withName: "htTweSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTweSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCartTrackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTweCloth(on root: SCNNode) {
        if root.childNode(withName: "htTweCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTweCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCartTrackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTweBase(on root: SCNNode) {
        if root.childNode(withName: "htTweBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTweBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCartTrackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTweShadow(on root: SCNNode) {
        if root.childNode(withName: "htTweShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTweShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCartTrackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCartTrackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
