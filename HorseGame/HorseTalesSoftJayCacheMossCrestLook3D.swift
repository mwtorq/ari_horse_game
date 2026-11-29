import SceneKit
import UIKit

/// Soft HT SoftJayCacheMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftJayCacheMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addNwqBlooms(on: root)
        addNwqStems(on: root)
        addNwqLeaves(on: root)
        addNwqBees(on: root)
        addNwqDew(on: root)
        addNwqGrass(on: root)
        addNwqButterfly(on: root)
        addNwqStone(on: root)
        addNwqSoil(on: root)
        addNwqCloth(on: root)
        addNwqBase(on: root)
        addNwqShadow(on: root)
        polishSoftJayCacheMossCrestMaterials(on: root)
    }

    private static func addNwqBlooms(on root: SCNNode) {
        if root.childNode(withName: "htNwqBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwqBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softJayCacheMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNwqStems(on root: SCNNode) {
        if root.childNode(withName: "htNwqStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwqStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softJayCacheMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNwqLeaves(on root: SCNNode) {
        if root.childNode(withName: "htNwqLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwqLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softJayCacheMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addNwqBees(on root: SCNNode) {
        if root.childNode(withName: "htNwqBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwqBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softJayCacheMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNwqDew(on root: SCNNode) {
        if root.childNode(withName: "htNwqDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwqDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softJayCacheMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addNwqGrass(on root: SCNNode) {
        if root.childNode(withName: "htNwqGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwqGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softJayCacheMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addNwqButterfly(on root: SCNNode) {
        if root.childNode(withName: "htNwqButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwqButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softJayCacheMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addNwqStone(on root: SCNNode) {
        if root.childNode(withName: "htNwqStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwqStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softJayCacheMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addNwqSoil(on root: SCNNode) {
        if root.childNode(withName: "htNwqSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwqSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJayCacheMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNwqCloth(on root: SCNNode) {
        if root.childNode(withName: "htNwqCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwqCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJayCacheMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNwqBase(on root: SCNNode) {
        if root.childNode(withName: "htNwqBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwqBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJayCacheMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addNwqShadow(on root: SCNNode) {
        if root.childNode(withName: "htNwqShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htNwqShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softJayCacheMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftJayCacheMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
