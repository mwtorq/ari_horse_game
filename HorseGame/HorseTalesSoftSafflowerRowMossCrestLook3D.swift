import SceneKit
import UIKit

/// Soft HT SoftSafflowerRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSafflowerRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAFOBlooms(on: root)
        addAFOStems(on: root)
        addAFOLeaves(on: root)
        addAFOBees(on: root)
        addAFODew(on: root)
        addAFOGrass(on: root)
        addAFOButterfly(on: root)
        addAFOStone(on: root)
        addAFOSoil(on: root)
        addAFOCloth(on: root)
        addAFOBase(on: root)
        addAFOShadow(on: root)
        polishSoftSafflowerRowMossCrestMaterials(on: root)
    }

    private static func addAFOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAFOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSafflowerRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFOStems(on root: SCNNode) {
        if root.childNode(withName: "htAFOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSafflowerRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAFOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSafflowerRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAFOBees(on root: SCNNode) {
        if root.childNode(withName: "htAFOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSafflowerRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFODew(on root: SCNNode) {
        if root.childNode(withName: "htAFODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSafflowerRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAFOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAFOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSafflowerRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAFOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAFOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSafflowerRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAFOStone(on root: SCNNode) {
        if root.childNode(withName: "htAFOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSafflowerRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAFOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAFOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSafflowerRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAFOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSafflowerRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFOBase(on root: SCNNode) {
        if root.childNode(withName: "htAFOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSafflowerRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAFOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAFOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAFOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSafflowerRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSafflowerRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
