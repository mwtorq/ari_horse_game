import SceneKit
import UIKit

/// Soft HT SoftCliffMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCliffMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addClpBlooms(on: root)
        addClpStems(on: root)
        addClpLeaves(on: root)
        addClpBees(on: root)
        addClpDew(on: root)
        addClpGrass(on: root)
        addClpButterfly(on: root)
        addClpStone(on: root)
        addClpSoil(on: root)
        addClpCloth(on: root)
        addClpBase(on: root)
        addClpShadow(on: root)
        polishSoftCliffMossCrestMaterials(on: root)
    }

    private static func addClpBlooms(on root: SCNNode) {
        if root.childNode(withName: "htClpBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClpBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCliffMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClpStems(on root: SCNNode) {
        if root.childNode(withName: "htClpStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClpStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCliffMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClpLeaves(on root: SCNNode) {
        if root.childNode(withName: "htClpLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClpLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCliffMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addClpBees(on root: SCNNode) {
        if root.childNode(withName: "htClpBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClpBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCliffMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClpDew(on root: SCNNode) {
        if root.childNode(withName: "htClpDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClpDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCliffMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addClpGrass(on root: SCNNode) {
        if root.childNode(withName: "htClpGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClpGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCliffMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addClpButterfly(on root: SCNNode) {
        if root.childNode(withName: "htClpButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClpButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCliffMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addClpStone(on root: SCNNode) {
        if root.childNode(withName: "htClpStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClpStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCliffMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addClpSoil(on root: SCNNode) {
        if root.childNode(withName: "htClpSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClpSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCliffMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClpCloth(on root: SCNNode) {
        if root.childNode(withName: "htClpCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClpCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCliffMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClpBase(on root: SCNNode) {
        if root.childNode(withName: "htClpBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClpBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCliffMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addClpShadow(on root: SCNNode) {
        if root.childNode(withName: "htClpShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htClpShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCliffMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCliffMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
