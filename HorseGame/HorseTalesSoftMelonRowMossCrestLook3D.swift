import SceneKit
import UIKit

/// Soft HT SoftMelonRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMelonRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAJOBlooms(on: root)
        addAJOStems(on: root)
        addAJOLeaves(on: root)
        addAJOBees(on: root)
        addAJODew(on: root)
        addAJOGrass(on: root)
        addAJOButterfly(on: root)
        addAJOStone(on: root)
        addAJOSoil(on: root)
        addAJOCloth(on: root)
        addAJOBase(on: root)
        addAJOShadow(on: root)
        polishSoftMelonRowMossCrestMaterials(on: root)
    }

    private static func addAJOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAJOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJOBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMelonRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJOStems(on root: SCNNode) {
        if root.childNode(withName: "htAJOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJOStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMelonRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAJOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJOLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMelonRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAJOBees(on root: SCNNode) {
        if root.childNode(withName: "htAJOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJOBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMelonRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJODew(on root: SCNNode) {
        if root.childNode(withName: "htAJODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJODew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMelonRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAJOGrass(on root: SCNNode) {
        if root.childNode(withName: "htAJOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJOGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMelonRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAJOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAJOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJOButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMelonRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAJOStone(on root: SCNNode) {
        if root.childNode(withName: "htAJOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJOStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMelonRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAJOSoil(on root: SCNNode) {
        if root.childNode(withName: "htAJOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJOSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMelonRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJOCloth(on root: SCNNode) {
        if root.childNode(withName: "htAJOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJOCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMelonRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJOBase(on root: SCNNode) {
        if root.childNode(withName: "htAJOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJOBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMelonRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAJOShadow(on root: SCNNode) {
        if root.childNode(withName: "htAJOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAJOShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMelonRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMelonRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
