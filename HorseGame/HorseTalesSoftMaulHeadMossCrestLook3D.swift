import SceneKit
import UIKit

/// Soft HT SoftMaulHeadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMaulHeadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDKOBlooms(on: root)
        addDKOStems(on: root)
        addDKOLeaves(on: root)
        addDKOBees(on: root)
        addDKODew(on: root)
        addDKOGrass(on: root)
        addDKOButterfly(on: root)
        addDKOStone(on: root)
        addDKOSoil(on: root)
        addDKOCloth(on: root)
        addDKOBase(on: root)
        addDKOShadow(on: root)
        polishSoftMaulHeadMossCrestMaterials(on: root)
    }

    private static func addDKOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDKOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMaulHeadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKOStems(on root: SCNNode) {
        if root.childNode(withName: "htDKOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMaulHeadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDKOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMaulHeadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDKOBees(on root: SCNNode) {
        if root.childNode(withName: "htDKOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMaulHeadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKODew(on root: SCNNode) {
        if root.childNode(withName: "htDKODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMaulHeadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDKOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDKOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMaulHeadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDKOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDKOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMaulHeadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDKOStone(on root: SCNNode) {
        if root.childNode(withName: "htDKOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMaulHeadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDKOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDKOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMaulHeadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDKOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMaulHeadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKOBase(on root: SCNNode) {
        if root.childNode(withName: "htDKOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMaulHeadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDKOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDKOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDKOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMaulHeadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMaulHeadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
