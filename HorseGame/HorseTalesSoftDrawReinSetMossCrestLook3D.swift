import SceneKit
import UIKit

/// Soft HT SoftDrawReinSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDrawReinSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBVIBlooms(on: root)
        addBVIStems(on: root)
        addBVILeaves(on: root)
        addBVIBees(on: root)
        addBVIDew(on: root)
        addBVIGrass(on: root)
        addBVIButterfly(on: root)
        addBVIStone(on: root)
        addBVISoil(on: root)
        addBVICloth(on: root)
        addBVIBase(on: root)
        addBVIShadow(on: root)
        polishSoftDrawReinSetMossCrestMaterials(on: root)
    }

    private static func addBVIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBVIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVIBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softDrawReinSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVIStems(on root: SCNNode) {
        if root.childNode(withName: "htBVIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVIStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softDrawReinSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVILeaves(on root: SCNNode) {
        if root.childNode(withName: "htBVILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVILeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softDrawReinSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBVIBees(on root: SCNNode) {
        if root.childNode(withName: "htBVIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVIBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softDrawReinSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVIDew(on root: SCNNode) {
        if root.childNode(withName: "htBVIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVIDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softDrawReinSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBVIGrass(on root: SCNNode) {
        if root.childNode(withName: "htBVIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVIGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softDrawReinSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBVIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBVIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVIButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softDrawReinSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBVIStone(on root: SCNNode) {
        if root.childNode(withName: "htBVIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVIStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softDrawReinSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBVISoil(on root: SCNNode) {
        if root.childNode(withName: "htBVISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVISoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDrawReinSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVICloth(on root: SCNNode) {
        if root.childNode(withName: "htBVICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVICloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDrawReinSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVIBase(on root: SCNNode) {
        if root.childNode(withName: "htBVIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVIBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDrawReinSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBVIShadow(on root: SCNNode) {
        if root.childNode(withName: "htBVIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBVIShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softDrawReinSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDrawReinSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
