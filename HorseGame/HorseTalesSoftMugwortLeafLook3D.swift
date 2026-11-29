import SceneKit
import UIKit

/// Soft HT SoftMugwortLeaf accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMugwortLeafLook3D {

    static func applyAll(on root: SCNNode) {
        addMwtBlooms(on: root)
        addMwtStems(on: root)
        addMwtLeaves(on: root)
        addMwtBees(on: root)
        addMwtDew(on: root)
        addMwtGrass(on: root)
        addMwtButterfly(on: root)
        addMwtStone(on: root)
        addMwtSoil(on: root)
        addMwtCloth(on: root)
        addMwtBase(on: root)
        addMwtShadow(on: root)
        polishSoftMugwortLeafMaterials(on: root)
    }

    private static func addMwtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMwtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwtBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMugwortLeafBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwtStems(on root: SCNNode) {
        if root.childNode(withName: "htMwtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwtStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMugwortLeafStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.56 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMwtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwtLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMugwortLeafLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.51)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMwtBees(on root: SCNNode) {
        if root.childNode(withName: "htMwtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwtBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMugwortLeafBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.66)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwtDew(on root: SCNNode) {
        if root.childNode(withName: "htMwtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwtDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMugwortLeafDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.61)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMwtGrass(on root: SCNNode) {
        if root.childNode(withName: "htMwtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwtGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMugwortLeafGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.46)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMwtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMwtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwtButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMugwortLeafButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.71)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMwtStone(on root: SCNNode) {
        if root.childNode(withName: "htMwtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwtStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMugwortLeafStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.71)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMwtSoil(on root: SCNNode) {
        if root.childNode(withName: "htMwtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwtSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMugwortLeafSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwtCloth(on root: SCNNode) {
        if root.childNode(withName: "htMwtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwtCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMugwortLeafCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwtBase(on root: SCNNode) {
        if root.childNode(withName: "htMwtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwtBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMugwortLeafBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMwtShadow(on root: SCNNode) {
        if root.childNode(withName: "htMwtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMwtShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMugwortLeafShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.61)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMugwortLeafMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
