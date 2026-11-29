import SceneKit
import UIKit

/// Soft HT SoftMeadowsweetLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMeadowsweetLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addMwsBlooms(on: root)
        addMwsStems(on: root)
        addMwsLeaves(on: root)
        addMwsBees(on: root)
        addMwsDew(on: root)
        addMwsGrass(on: root)
        addMwsButterfly(on: root)
        addMwsStone(on: root)
        addMwsSoil(on: root)
        addMwsCloth(on: root)
        addMwsBase(on: root)
        addMwsShadow(on: root)
        polishSoftMeadowsweetLeafMaterials(on: root)
    }

    private static func addMwsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMwsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMeadowsweetLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwsStems(on root: SCNNode) {
        if root.childNode(withName: "htMwsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMeadowsweetLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.59 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMwsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMeadowsweetLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.54)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMwsBees(on root: SCNNode) {
        if root.childNode(withName: "htMwsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMeadowsweetLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.69)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwsDew(on root: SCNNode) {
        if root.childNode(withName: "htMwsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMeadowsweetLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.64)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMwsGrass(on root: SCNNode) {
        if root.childNode(withName: "htMwsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMeadowsweetLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.49)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMwsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMwsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMeadowsweetLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.74)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwsStone(on root: SCNNode) {
        if root.childNode(withName: "htMwsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMeadowsweetLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.74)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwsSoil(on root: SCNNode) {
        if root.childNode(withName: "htMwsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowsweetLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwsCloth(on root: SCNNode) {
        if root.childNode(withName: "htMwsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowsweetLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwsBase(on root: SCNNode) {
        if root.childNode(withName: "htMwsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowsweetLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwsShadow(on root: SCNNode) {
        if root.childNode(withName: "htMwsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMeadowsweetLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.64)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMeadowsweetLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
