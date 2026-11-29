import SceneKit
import UIKit

/// Soft HT SoftOatScoopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOatScoopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAUXBlooms(on: root)
        addAUXStems(on: root)
        addAUXLeaves(on: root)
        addAUXBees(on: root)
        addAUXDew(on: root)
        addAUXGrass(on: root)
        addAUXButterfly(on: root)
        addAUXStone(on: root)
        addAUXSoil(on: root)
        addAUXCloth(on: root)
        addAUXBase(on: root)
        addAUXShadow(on: root)
        polishSoftOatScoopMossCrestMaterials(on: root)
    }

    private static func addAUXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAUXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUXBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softOatScoopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUXStems(on root: SCNNode) {
        if root.childNode(withName: "htAUXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUXStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softOatScoopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAUXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUXLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softOatScoopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAUXBees(on root: SCNNode) {
        if root.childNode(withName: "htAUXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUXBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softOatScoopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUXDew(on root: SCNNode) {
        if root.childNode(withName: "htAUXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUXDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softOatScoopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAUXGrass(on root: SCNNode) {
        if root.childNode(withName: "htAUXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUXGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softOatScoopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAUXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAUXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUXButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softOatScoopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAUXStone(on root: SCNNode) {
        if root.childNode(withName: "htAUXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUXStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softOatScoopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAUXSoil(on root: SCNNode) {
        if root.childNode(withName: "htAUXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUXSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOatScoopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUXCloth(on root: SCNNode) {
        if root.childNode(withName: "htAUXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUXCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOatScoopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUXBase(on root: SCNNode) {
        if root.childNode(withName: "htAUXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUXBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOatScoopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAUXShadow(on root: SCNNode) {
        if root.childNode(withName: "htAUXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAUXShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softOatScoopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOatScoopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
