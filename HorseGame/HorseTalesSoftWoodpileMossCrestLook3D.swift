import SceneKit
import UIKit

/// Soft HT SoftWoodpileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWoodpileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addZqeBlooms(on: root)
        addZqeStems(on: root)
        addZqeLeaves(on: root)
        addZqeBees(on: root)
        addZqeDew(on: root)
        addZqeGrass(on: root)
        addZqeButterfly(on: root)
        addZqeStone(on: root)
        addZqeSoil(on: root)
        addZqeCloth(on: root)
        addZqeBase(on: root)
        addZqeShadow(on: root)
        polishSoftWoodpileMossCrestMaterials(on: root)
    }

    private static func addZqeBlooms(on root: SCNNode) {
        if root.childNode(withName: "htZqeBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqeBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWoodpileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZqeStems(on root: SCNNode) {
        if root.childNode(withName: "htZqeStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqeStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWoodpileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZqeLeaves(on root: SCNNode) {
        if root.childNode(withName: "htZqeLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqeLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWoodpileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addZqeBees(on root: SCNNode) {
        if root.childNode(withName: "htZqeBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqeBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWoodpileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZqeDew(on root: SCNNode) {
        if root.childNode(withName: "htZqeDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqeDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWoodpileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addZqeGrass(on root: SCNNode) {
        if root.childNode(withName: "htZqeGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqeGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWoodpileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addZqeButterfly(on root: SCNNode) {
        if root.childNode(withName: "htZqeButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqeButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWoodpileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addZqeStone(on root: SCNNode) {
        if root.childNode(withName: "htZqeStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqeStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWoodpileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addZqeSoil(on root: SCNNode) {
        if root.childNode(withName: "htZqeSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqeSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodpileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZqeCloth(on root: SCNNode) {
        if root.childNode(withName: "htZqeCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqeCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodpileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZqeBase(on root: SCNNode) {
        if root.childNode(withName: "htZqeBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqeBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodpileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addZqeShadow(on root: SCNNode) {
        if root.childNode(withName: "htZqeShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htZqeShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWoodpileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWoodpileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
