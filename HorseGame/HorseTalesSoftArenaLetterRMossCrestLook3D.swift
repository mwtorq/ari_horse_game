import SceneKit
import UIKit

/// Soft HT SoftArenaLetterRMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterRMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMZBlooms(on: root)
        addFMZStems(on: root)
        addFMZLeaves(on: root)
        addFMZBees(on: root)
        addFMZDew(on: root)
        addFMZGrass(on: root)
        addFMZButterfly(on: root)
        addFMZStone(on: root)
        addFMZSoil(on: root)
        addFMZCloth(on: root)
        addFMZBase(on: root)
        addFMZShadow(on: root)
        polishSoftArenaLetterRMossCrestMaterials(on: root)
    }

    private static func addFMZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMZBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterRMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMZStems(on root: SCNNode) {
        if root.childNode(withName: "htFMZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMZStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterRMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMZLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterRMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMZBees(on root: SCNNode) {
        if root.childNode(withName: "htFMZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMZBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterRMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMZDew(on root: SCNNode) {
        if root.childNode(withName: "htFMZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMZDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterRMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMZGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterRMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMZButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterRMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMZStone(on root: SCNNode) {
        if root.childNode(withName: "htFMZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMZStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterRMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMZSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArenaLetterRMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMZCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArenaLetterRMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMZBase(on root: SCNNode) {
        if root.childNode(withName: "htFMZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMZBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArenaLetterRMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMZShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softArenaLetterRMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterRMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
