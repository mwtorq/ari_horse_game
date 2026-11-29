import SceneKit
import UIKit

/// Soft HT SoftCrestedWheatCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCrestedWheatCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCwcBlooms(on: root)
        addCwcStems(on: root)
        addCwcLeaves(on: root)
        addCwcBees(on: root)
        addCwcDew(on: root)
        addCwcGrass(on: root)
        addCwcButterfly(on: root)
        addCwcStone(on: root)
        addCwcSoil(on: root)
        addCwcCloth(on: root)
        addCwcBase(on: root)
        addCwcShadow(on: root)
        polishSoftCrestedWheatCrestMaterials(on: root)
    }

    private static func addCwcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCwcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwcBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softCrestedWheatCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwcStems(on root: SCNNode) {
        if root.childNode(withName: "htCwcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwcStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softCrestedWheatCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCwcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwcLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softCrestedWheatCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCwcBees(on root: SCNNode) {
        if root.childNode(withName: "htCwcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwcBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softCrestedWheatCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwcDew(on root: SCNNode) {
        if root.childNode(withName: "htCwcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwcDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softCrestedWheatCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCwcGrass(on root: SCNNode) {
        if root.childNode(withName: "htCwcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwcGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softCrestedWheatCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCwcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCwcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwcButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softCrestedWheatCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCwcStone(on root: SCNNode) {
        if root.childNode(withName: "htCwcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwcStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softCrestedWheatCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCwcSoil(on root: SCNNode) {
        if root.childNode(withName: "htCwcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwcSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestedWheatCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwcCloth(on root: SCNNode) {
        if root.childNode(withName: "htCwcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwcCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestedWheatCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwcBase(on root: SCNNode) {
        if root.childNode(withName: "htCwcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwcBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestedWheatCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCwcShadow(on root: SCNNode) {
        if root.childNode(withName: "htCwcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCwcShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softCrestedWheatCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCrestedWheatCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
