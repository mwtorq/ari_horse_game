import SceneKit
import UIKit

/// Soft HT SoftSoybeanRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSoybeanRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addACEBlooms(on: root)
        addACEStems(on: root)
        addACELeaves(on: root)
        addACEBees(on: root)
        addACEDew(on: root)
        addACEGrass(on: root)
        addACEButterfly(on: root)
        addACEStone(on: root)
        addACESoil(on: root)
        addACECloth(on: root)
        addACEBase(on: root)
        addACEShadow(on: root)
        polishSoftSoybeanRowMossCrestMaterials(on: root)
    }

    private static func addACEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htACEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACEBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSoybeanRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACEStems(on root: SCNNode) {
        if root.childNode(withName: "htACEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACEStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSoybeanRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACELeaves(on root: SCNNode) {
        if root.childNode(withName: "htACELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACELeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSoybeanRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addACEBees(on root: SCNNode) {
        if root.childNode(withName: "htACEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACEBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSoybeanRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACEDew(on root: SCNNode) {
        if root.childNode(withName: "htACEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACEDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSoybeanRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addACEGrass(on root: SCNNode) {
        if root.childNode(withName: "htACEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACEGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSoybeanRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addACEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htACEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACEButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSoybeanRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addACEStone(on root: SCNNode) {
        if root.childNode(withName: "htACEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACEStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSoybeanRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addACESoil(on root: SCNNode) {
        if root.childNode(withName: "htACESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACESoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoybeanRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACECloth(on root: SCNNode) {
        if root.childNode(withName: "htACECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACECloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoybeanRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACEBase(on root: SCNNode) {
        if root.childNode(withName: "htACEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACEBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoybeanRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addACEShadow(on root: SCNNode) {
        if root.childNode(withName: "htACEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htACEShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSoybeanRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSoybeanRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
