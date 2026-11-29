import SceneKit
import UIKit

/// Soft HT SoftLandscapeFabricMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLandscapeFabricMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDOBBlooms(on: root)
        addDOBStems(on: root)
        addDOBLeaves(on: root)
        addDOBBees(on: root)
        addDOBDew(on: root)
        addDOBGrass(on: root)
        addDOBButterfly(on: root)
        addDOBStone(on: root)
        addDOBSoil(on: root)
        addDOBCloth(on: root)
        addDOBBase(on: root)
        addDOBShadow(on: root)
        polishSoftLandscapeFabricMossCrestMaterials(on: root)
    }

    private static func addDOBBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDOBBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOBBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLandscapeFabricMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOBStems(on root: SCNNode) {
        if root.childNode(withName: "htDOBStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOBStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLandscapeFabricMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOBLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDOBLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOBLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLandscapeFabricMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDOBBees(on root: SCNNode) {
        if root.childNode(withName: "htDOBBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOBBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLandscapeFabricMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOBDew(on root: SCNNode) {
        if root.childNode(withName: "htDOBDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOBDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLandscapeFabricMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDOBGrass(on root: SCNNode) {
        if root.childNode(withName: "htDOBGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOBGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLandscapeFabricMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDOBButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDOBButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOBButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLandscapeFabricMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDOBStone(on root: SCNNode) {
        if root.childNode(withName: "htDOBStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOBStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLandscapeFabricMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDOBSoil(on root: SCNNode) {
        if root.childNode(withName: "htDOBSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOBSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLandscapeFabricMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOBCloth(on root: SCNNode) {
        if root.childNode(withName: "htDOBCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOBCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLandscapeFabricMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOBBase(on root: SCNNode) {
        if root.childNode(withName: "htDOBBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOBBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLandscapeFabricMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDOBShadow(on root: SCNNode) {
        if root.childNode(withName: "htDOBShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDOBShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLandscapeFabricMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLandscapeFabricMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
