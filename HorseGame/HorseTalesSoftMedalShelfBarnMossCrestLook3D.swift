import SceneKit
import UIKit

/// Soft HT SoftMedalShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMedalShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIQPBlooms(on: root)
        addIQPStems(on: root)
        addIQPLeaves(on: root)
        addIQPBees(on: root)
        addIQPDew(on: root)
        addIQPGrass(on: root)
        addIQPButterfly(on: root)
        addIQPStone(on: root)
        addIQPSoil(on: root)
        addIQPCloth(on: root)
        addIQPBase(on: root)
        addIQPShadow(on: root)
        polishSoftMedalShelfBarnMossCrestMaterials(on: root)
    }

    private static func addIQPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIQPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMedalShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQPStems(on root: SCNNode) {
        if root.childNode(withName: "htIQPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMedalShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIQPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMedalShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIQPBees(on root: SCNNode) {
        if root.childNode(withName: "htIQPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMedalShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQPDew(on root: SCNNode) {
        if root.childNode(withName: "htIQPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMedalShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIQPGrass(on root: SCNNode) {
        if root.childNode(withName: "htIQPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMedalShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIQPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIQPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMedalShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIQPStone(on root: SCNNode) {
        if root.childNode(withName: "htIQPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMedalShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIQPSoil(on root: SCNNode) {
        if root.childNode(withName: "htIQPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedalShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQPCloth(on root: SCNNode) {
        if root.childNode(withName: "htIQPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedalShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQPBase(on root: SCNNode) {
        if root.childNode(withName: "htIQPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedalShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIQPShadow(on root: SCNNode) {
        if root.childNode(withName: "htIQPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIQPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMedalShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMedalShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
