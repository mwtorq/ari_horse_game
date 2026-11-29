import SceneKit
import UIKit

/// Soft HT SoftPrimroseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPrimroseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCteBlooms(on: root)
        addCteStems(on: root)
        addCteLeaves(on: root)
        addCteBees(on: root)
        addCteDew(on: root)
        addCteGrass(on: root)
        addCteButterfly(on: root)
        addCteStone(on: root)
        addCteSoil(on: root)
        addCteCloth(on: root)
        addCteBase(on: root)
        addCteShadow(on: root)
        polishSoftPrimroseMossCrestMaterials(on: root)
    }

    private static func addCteBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCteBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCteBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softPrimroseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCteStems(on root: SCNNode) {
        if root.childNode(withName: "htCteStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCteStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softPrimroseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCteLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCteLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCteLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softPrimroseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCteBees(on root: SCNNode) {
        if root.childNode(withName: "htCteBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCteBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softPrimroseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCteDew(on root: SCNNode) {
        if root.childNode(withName: "htCteDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCteDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softPrimroseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCteGrass(on root: SCNNode) {
        if root.childNode(withName: "htCteGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCteGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softPrimroseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCteButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCteButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCteButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softPrimroseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCteStone(on root: SCNNode) {
        if root.childNode(withName: "htCteStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCteStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softPrimroseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCteSoil(on root: SCNNode) {
        if root.childNode(withName: "htCteSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCteSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrimroseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCteCloth(on root: SCNNode) {
        if root.childNode(withName: "htCteCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCteCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrimroseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCteBase(on root: SCNNode) {
        if root.childNode(withName: "htCteBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCteBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrimroseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCteShadow(on root: SCNNode) {
        if root.childNode(withName: "htCteShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCteShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softPrimroseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPrimroseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
