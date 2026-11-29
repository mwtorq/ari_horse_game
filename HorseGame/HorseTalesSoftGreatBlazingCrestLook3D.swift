import SceneKit
import UIKit

/// Soft HT SoftGreatBlazingCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGreatBlazingCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGbcBlooms(on: root)
        addGbcStems(on: root)
        addGbcLeaves(on: root)
        addGbcBees(on: root)
        addGbcDew(on: root)
        addGbcGrass(on: root)
        addGbcButterfly(on: root)
        addGbcStone(on: root)
        addGbcSoil(on: root)
        addGbcCloth(on: root)
        addGbcBase(on: root)
        addGbcShadow(on: root)
        polishSoftGreatBlazingCrestMaterials(on: root)
    }

    private static func addGbcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGbcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbcBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softGreatBlazingCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbcStems(on root: SCNNode) {
        if root.childNode(withName: "htGbcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbcStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softGreatBlazingCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGbcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbcLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softGreatBlazingCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGbcBees(on root: SCNNode) {
        if root.childNode(withName: "htGbcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbcBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softGreatBlazingCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbcDew(on root: SCNNode) {
        if root.childNode(withName: "htGbcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbcDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softGreatBlazingCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGbcGrass(on root: SCNNode) {
        if root.childNode(withName: "htGbcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbcGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softGreatBlazingCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGbcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGbcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbcButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softGreatBlazingCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGbcStone(on root: SCNNode) {
        if root.childNode(withName: "htGbcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbcStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softGreatBlazingCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGbcSoil(on root: SCNNode) {
        if root.childNode(withName: "htGbcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbcSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGreatBlazingCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbcCloth(on root: SCNNode) {
        if root.childNode(withName: "htGbcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbcCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGreatBlazingCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbcBase(on root: SCNNode) {
        if root.childNode(withName: "htGbcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbcBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGreatBlazingCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGbcShadow(on root: SCNNode) {
        if root.childNode(withName: "htGbcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGbcShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softGreatBlazingCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGreatBlazingCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
