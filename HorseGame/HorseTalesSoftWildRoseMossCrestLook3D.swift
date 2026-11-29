import SceneKit
import UIKit

/// Soft HT SoftWildRoseMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWildRoseMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAOIBlooms(on: root)
        addAOIStems(on: root)
        addAOILeaves(on: root)
        addAOIBees(on: root)
        addAOIDew(on: root)
        addAOIGrass(on: root)
        addAOIButterfly(on: root)
        addAOIStone(on: root)
        addAOISoil(on: root)
        addAOICloth(on: root)
        addAOIBase(on: root)
        addAOIShadow(on: root)
        polishSoftWildRoseMossCrestMaterials(on: root)
    }

    private static func addAOIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAOIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softWildRoseMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOIStems(on root: SCNNode) {
        if root.childNode(withName: "htAOIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softWildRoseMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOILeaves(on root: SCNNode) {
        if root.childNode(withName: "htAOILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softWildRoseMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAOIBees(on root: SCNNode) {
        if root.childNode(withName: "htAOIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softWildRoseMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOIDew(on root: SCNNode) {
        if root.childNode(withName: "htAOIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softWildRoseMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAOIGrass(on root: SCNNode) {
        if root.childNode(withName: "htAOIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softWildRoseMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAOIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAOIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softWildRoseMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAOIStone(on root: SCNNode) {
        if root.childNode(withName: "htAOIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softWildRoseMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAOISoil(on root: SCNNode) {
        if root.childNode(withName: "htAOISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildRoseMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOICloth(on root: SCNNode) {
        if root.childNode(withName: "htAOICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildRoseMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOIBase(on root: SCNNode) {
        if root.childNode(withName: "htAOIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildRoseMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAOIShadow(on root: SCNNode) {
        if root.childNode(withName: "htAOIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAOIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softWildRoseMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWildRoseMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
