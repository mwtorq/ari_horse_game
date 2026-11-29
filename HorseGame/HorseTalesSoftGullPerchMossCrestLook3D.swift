import SceneKit
import UIKit

/// Soft HT SoftGullPerchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGullPerchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZauBlooms(on: root)
        addZauStems(on: root)
        addZauLeaves(on: root)
        addZauBees(on: root)
        addZauDew(on: root)
        addZauGrass(on: root)
        addZauButterfly(on: root)
        addZauStone(on: root)
        addZauSoil(on: root)
        addZauCloth(on: root)
        addZauBase(on: root)
        addZauShadow(on: root)
        polishSoftGullPerchMossCrestMaterials(on: root)
    }

    private static func addZauBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZauBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZauBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softGullPerchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZauStems(on root: SCNNode) {
        if root.childNode(withName: "htZauStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZauStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softGullPerchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZauLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZauLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZauLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softGullPerchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZauBees(on root: SCNNode) {
        if root.childNode(withName: "htZauBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZauBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softGullPerchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZauDew(on root: SCNNode) {
        if root.childNode(withName: "htZauDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZauDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softGullPerchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZauGrass(on root: SCNNode) {
        if root.childNode(withName: "htZauGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZauGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softGullPerchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZauButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZauButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZauButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softGullPerchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZauStone(on root: SCNNode) {
        if root.childNode(withName: "htZauStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZauStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softGullPerchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZauSoil(on root: SCNNode) {
        if root.childNode(withName: "htZauSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZauSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGullPerchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZauCloth(on root: SCNNode) {
        if root.childNode(withName: "htZauCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZauCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGullPerchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZauBase(on root: SCNNode) {
        if root.childNode(withName: "htZauBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZauBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGullPerchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZauShadow(on root: SCNNode) {
        if root.childNode(withName: "htZauShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZauShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softGullPerchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGullPerchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
