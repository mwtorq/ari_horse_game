import SceneKit
import UIKit

/// Soft HT SoftAcornCapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAcornCapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCckBlooms(on: root)
        addCckStems(on: root)
        addCckLeaves(on: root)
        addCckBees(on: root)
        addCckDew(on: root)
        addCckGrass(on: root)
        addCckButterfly(on: root)
        addCckStone(on: root)
        addCckSoil(on: root)
        addCckCloth(on: root)
        addCckBase(on: root)
        addCckShadow(on: root)
        polishSoftAcornCapMossCrestMaterials(on: root)
    }

    private static func addCckBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCckBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCckBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAcornCapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCckStems(on root: SCNNode) {
        if root.childNode(withName: "htCckStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCckStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAcornCapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCckLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCckLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCckLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAcornCapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCckBees(on root: SCNNode) {
        if root.childNode(withName: "htCckBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCckBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAcornCapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCckDew(on root: SCNNode) {
        if root.childNode(withName: "htCckDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCckDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAcornCapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCckGrass(on root: SCNNode) {
        if root.childNode(withName: "htCckGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCckGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAcornCapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCckButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCckButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCckButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAcornCapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCckStone(on root: SCNNode) {
        if root.childNode(withName: "htCckStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCckStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAcornCapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCckSoil(on root: SCNNode) {
        if root.childNode(withName: "htCckSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCckSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAcornCapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCckCloth(on root: SCNNode) {
        if root.childNode(withName: "htCckCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCckCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAcornCapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCckBase(on root: SCNNode) {
        if root.childNode(withName: "htCckBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCckBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAcornCapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCckShadow(on root: SCNNode) {
        if root.childNode(withName: "htCckShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCckShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAcornCapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAcornCapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
