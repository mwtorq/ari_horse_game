import SceneKit
import UIKit

/// Soft HT SoftKiteTailMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftKiteTailMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRbiBlooms(on: root)
        addRbiStems(on: root)
        addRbiLeaves(on: root)
        addRbiBees(on: root)
        addRbiDew(on: root)
        addRbiGrass(on: root)
        addRbiButterfly(on: root)
        addRbiStone(on: root)
        addRbiSoil(on: root)
        addRbiCloth(on: root)
        addRbiBase(on: root)
        addRbiShadow(on: root)
        polishSoftKiteTailMossCrestMaterials(on: root)
    }

    private static func addRbiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRbiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softKiteTailMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbiStems(on root: SCNNode) {
        if root.childNode(withName: "htRbiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softKiteTailMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRbiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRbiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softKiteTailMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRbiBees(on root: SCNNode) {
        if root.childNode(withName: "htRbiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softKiteTailMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbiDew(on root: SCNNode) {
        if root.childNode(withName: "htRbiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softKiteTailMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRbiGrass(on root: SCNNode) {
        if root.childNode(withName: "htRbiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softKiteTailMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRbiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRbiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softKiteTailMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRbiStone(on root: SCNNode) {
        if root.childNode(withName: "htRbiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softKiteTailMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRbiSoil(on root: SCNNode) {
        if root.childNode(withName: "htRbiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKiteTailMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbiCloth(on root: SCNNode) {
        if root.childNode(withName: "htRbiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKiteTailMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbiBase(on root: SCNNode) {
        if root.childNode(withName: "htRbiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKiteTailMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRbiShadow(on root: SCNNode) {
        if root.childNode(withName: "htRbiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRbiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softKiteTailMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftKiteTailMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
