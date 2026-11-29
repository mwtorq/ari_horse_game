import SceneKit
import UIKit

/// Soft HT SoftBarebackPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarebackPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAXTBlooms(on: root)
        addAXTStems(on: root)
        addAXTLeaves(on: root)
        addAXTBees(on: root)
        addAXTDew(on: root)
        addAXTGrass(on: root)
        addAXTButterfly(on: root)
        addAXTStone(on: root)
        addAXTSoil(on: root)
        addAXTCloth(on: root)
        addAXTBase(on: root)
        addAXTShadow(on: root)
        polishSoftBarebackPadMossCrestMaterials(on: root)
    }

    private static func addAXTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAXTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXTBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarebackPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXTStems(on root: SCNNode) {
        if root.childNode(withName: "htAXTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXTStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarebackPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAXTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXTLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarebackPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAXTBees(on root: SCNNode) {
        if root.childNode(withName: "htAXTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXTBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarebackPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXTDew(on root: SCNNode) {
        if root.childNode(withName: "htAXTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXTDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarebackPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAXTGrass(on root: SCNNode) {
        if root.childNode(withName: "htAXTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXTGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarebackPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAXTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAXTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXTButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarebackPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAXTStone(on root: SCNNode) {
        if root.childNode(withName: "htAXTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXTStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarebackPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAXTSoil(on root: SCNNode) {
        if root.childNode(withName: "htAXTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXTSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarebackPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXTCloth(on root: SCNNode) {
        if root.childNode(withName: "htAXTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXTCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarebackPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXTBase(on root: SCNNode) {
        if root.childNode(withName: "htAXTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXTBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarebackPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAXTShadow(on root: SCNNode) {
        if root.childNode(withName: "htAXTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAXTShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softBarebackPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarebackPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
