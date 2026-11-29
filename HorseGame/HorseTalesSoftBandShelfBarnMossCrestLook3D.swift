import SceneKit
import UIKit

/// Soft HT SoftBandShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBandShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKMPBlooms(on: root)
        addKMPStems(on: root)
        addKMPLeaves(on: root)
        addKMPBees(on: root)
        addKMPDew(on: root)
        addKMPGrass(on: root)
        addKMPButterfly(on: root)
        addKMPStone(on: root)
        addKMPSoil(on: root)
        addKMPCloth(on: root)
        addKMPBase(on: root)
        addKMPShadow(on: root)
        polishSoftBandShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKMPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKMPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBandShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMPStems(on root: SCNNode) {
        if root.childNode(withName: "htKMPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBandShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKMPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBandShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKMPBees(on root: SCNNode) {
        if root.childNode(withName: "htKMPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBandShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMPDew(on root: SCNNode) {
        if root.childNode(withName: "htKMPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBandShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKMPGrass(on root: SCNNode) {
        if root.childNode(withName: "htKMPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBandShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKMPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKMPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBandShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKMPStone(on root: SCNNode) {
        if root.childNode(withName: "htKMPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBandShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKMPSoil(on root: SCNNode) {
        if root.childNode(withName: "htKMPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMPCloth(on root: SCNNode) {
        if root.childNode(withName: "htKMPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMPBase(on root: SCNNode) {
        if root.childNode(withName: "htKMPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKMPShadow(on root: SCNNode) {
        if root.childNode(withName: "htKMPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKMPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBandShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBandShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
