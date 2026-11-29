import SceneKit
import UIKit

/// Soft HT SoftFeedTubCampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFeedTubCampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFVPBlooms(on: root)
        addFVPStems(on: root)
        addFVPLeaves(on: root)
        addFVPBees(on: root)
        addFVPDew(on: root)
        addFVPGrass(on: root)
        addFVPButterfly(on: root)
        addFVPStone(on: root)
        addFVPSoil(on: root)
        addFVPCloth(on: root)
        addFVPBase(on: root)
        addFVPShadow(on: root)
        polishSoftFeedTubCampMossCrestMaterials(on: root)
    }

    private static func addFVPBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFVPBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVPBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softFeedTubCampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVPStems(on root: SCNNode) {
        if root.childNode(withName: "htFVPStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVPStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softFeedTubCampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVPLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFVPLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVPLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softFeedTubCampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFVPBees(on root: SCNNode) {
        if root.childNode(withName: "htFVPBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVPBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softFeedTubCampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVPDew(on root: SCNNode) {
        if root.childNode(withName: "htFVPDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVPDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softFeedTubCampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFVPGrass(on root: SCNNode) {
        if root.childNode(withName: "htFVPGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVPGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softFeedTubCampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFVPButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFVPButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVPButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softFeedTubCampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFVPStone(on root: SCNNode) {
        if root.childNode(withName: "htFVPStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVPStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softFeedTubCampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFVPSoil(on root: SCNNode) {
        if root.childNode(withName: "htFVPSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVPSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedTubCampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVPCloth(on root: SCNNode) {
        if root.childNode(withName: "htFVPCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVPCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedTubCampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVPBase(on root: SCNNode) {
        if root.childNode(withName: "htFVPBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVPBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedTubCampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFVPShadow(on root: SCNNode) {
        if root.childNode(withName: "htFVPShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFVPShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softFeedTubCampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFeedTubCampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
