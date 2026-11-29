import SceneKit
import UIKit

/// Soft HT SoftStarPointMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStarPointMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJQTBlooms(on: root)
        addJQTStems(on: root)
        addJQTLeaves(on: root)
        addJQTBees(on: root)
        addJQTDew(on: root)
        addJQTGrass(on: root)
        addJQTButterfly(on: root)
        addJQTStone(on: root)
        addJQTSoil(on: root)
        addJQTCloth(on: root)
        addJQTBase(on: root)
        addJQTShadow(on: root)
        polishSoftStarPointMossCrestMaterials(on: root)
    }

    private static func addJQTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJQTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQTBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softStarPointMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQTStems(on root: SCNNode) {
        if root.childNode(withName: "htJQTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQTStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softStarPointMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJQTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQTLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softStarPointMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJQTBees(on root: SCNNode) {
        if root.childNode(withName: "htJQTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQTBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softStarPointMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQTDew(on root: SCNNode) {
        if root.childNode(withName: "htJQTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQTDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softStarPointMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJQTGrass(on root: SCNNode) {
        if root.childNode(withName: "htJQTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQTGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softStarPointMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJQTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJQTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQTButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softStarPointMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJQTStone(on root: SCNNode) {
        if root.childNode(withName: "htJQTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQTStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softStarPointMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJQTSoil(on root: SCNNode) {
        if root.childNode(withName: "htJQTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQTSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarPointMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQTCloth(on root: SCNNode) {
        if root.childNode(withName: "htJQTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQTCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarPointMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQTBase(on root: SCNNode) {
        if root.childNode(withName: "htJQTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQTBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarPointMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJQTShadow(on root: SCNNode) {
        if root.childNode(withName: "htJQTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJQTShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softStarPointMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStarPointMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
