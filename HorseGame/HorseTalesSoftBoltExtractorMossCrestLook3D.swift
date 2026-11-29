import SceneKit
import UIKit

/// Soft HT SoftBoltExtractorMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBoltExtractorMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEEXBlooms(on: root)
        addEEXStems(on: root)
        addEEXLeaves(on: root)
        addEEXBees(on: root)
        addEEXDew(on: root)
        addEEXGrass(on: root)
        addEEXButterfly(on: root)
        addEEXStone(on: root)
        addEEXSoil(on: root)
        addEEXCloth(on: root)
        addEEXBase(on: root)
        addEEXShadow(on: root)
        polishSoftBoltExtractorMossCrestMaterials(on: root)
    }

    private static func addEEXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEEXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBoltExtractorMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEXStems(on root: SCNNode) {
        if root.childNode(withName: "htEEXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBoltExtractorMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEEXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBoltExtractorMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEEXBees(on root: SCNNode) {
        if root.childNode(withName: "htEEXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBoltExtractorMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEXDew(on root: SCNNode) {
        if root.childNode(withName: "htEEXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBoltExtractorMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEEXGrass(on root: SCNNode) {
        if root.childNode(withName: "htEEXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBoltExtractorMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEEXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEEXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBoltExtractorMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEEXStone(on root: SCNNode) {
        if root.childNode(withName: "htEEXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBoltExtractorMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEEXSoil(on root: SCNNode) {
        if root.childNode(withName: "htEEXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoltExtractorMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEXCloth(on root: SCNNode) {
        if root.childNode(withName: "htEEXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoltExtractorMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEXBase(on root: SCNNode) {
        if root.childNode(withName: "htEEXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoltExtractorMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEEXShadow(on root: SCNNode) {
        if root.childNode(withName: "htEEXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEEXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBoltExtractorMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBoltExtractorMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
