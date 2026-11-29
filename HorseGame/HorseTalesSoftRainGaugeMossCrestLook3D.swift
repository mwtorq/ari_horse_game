import SceneKit
import UIKit

/// Soft HT SoftRainGaugeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRainGaugeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addRqeBlooms(on: root)
        addRqeStems(on: root)
        addRqeLeaves(on: root)
        addRqeBees(on: root)
        addRqeDew(on: root)
        addRqeGrass(on: root)
        addRqeButterfly(on: root)
        addRqeStone(on: root)
        addRqeSoil(on: root)
        addRqeCloth(on: root)
        addRqeBase(on: root)
        addRqeShadow(on: root)
        polishSoftRainGaugeMossCrestMaterials(on: root)
    }

    private static func addRqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htRqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqeBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softRainGaugeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRqeStems(on root: SCNNode) {
        if root.childNode(withName: "htRqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqeStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softRainGaugeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htRqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqeLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softRainGaugeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addRqeBees(on root: SCNNode) {
        if root.childNode(withName: "htRqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqeBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softRainGaugeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRqeDew(on root: SCNNode) {
        if root.childNode(withName: "htRqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqeDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softRainGaugeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addRqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htRqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqeGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softRainGaugeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addRqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htRqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqeButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softRainGaugeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addRqeStone(on root: SCNNode) {
        if root.childNode(withName: "htRqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqeStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softRainGaugeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addRqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htRqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqeSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRainGaugeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htRqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqeCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRainGaugeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRqeBase(on root: SCNNode) {
        if root.childNode(withName: "htRqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqeBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRainGaugeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addRqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htRqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htRqeShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softRainGaugeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRainGaugeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
