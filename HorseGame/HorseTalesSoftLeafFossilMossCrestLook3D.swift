import SceneKit
import UIKit

/// Soft HT SoftLeafFossilMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLeafFossilMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addPeiBlooms(on: root)
        addPeiStems(on: root)
        addPeiLeaves(on: root)
        addPeiBees(on: root)
        addPeiDew(on: root)
        addPeiGrass(on: root)
        addPeiButterfly(on: root)
        addPeiStone(on: root)
        addPeiSoil(on: root)
        addPeiCloth(on: root)
        addPeiBase(on: root)
        addPeiShadow(on: root)
        polishSoftLeafFossilMossCrestMaterials(on: root)
    }

    private static func addPeiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htPeiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeiBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softLeafFossilMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeiStems(on root: SCNNode) {
        if root.childNode(withName: "htPeiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeiStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softLeafFossilMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPeiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htPeiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeiLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softLeafFossilMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addPeiBees(on root: SCNNode) {
        if root.childNode(withName: "htPeiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeiBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softLeafFossilMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeiDew(on root: SCNNode) {
        if root.childNode(withName: "htPeiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeiDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softLeafFossilMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addPeiGrass(on root: SCNNode) {
        if root.childNode(withName: "htPeiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeiGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softLeafFossilMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addPeiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htPeiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeiButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softLeafFossilMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addPeiStone(on root: SCNNode) {
        if root.childNode(withName: "htPeiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeiStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softLeafFossilMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addPeiSoil(on root: SCNNode) {
        if root.childNode(withName: "htPeiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeiSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeafFossilMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPeiCloth(on root: SCNNode) {
        if root.childNode(withName: "htPeiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeiCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeafFossilMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPeiBase(on root: SCNNode) {
        if root.childNode(withName: "htPeiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeiBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeafFossilMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addPeiShadow(on root: SCNNode) {
        if root.childNode(withName: "htPeiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htPeiShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softLeafFossilMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLeafFossilMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
