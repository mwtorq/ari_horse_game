import SceneKit
import UIKit

/// Soft HT SoftBarleyRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarleyRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addADSBlooms(on: root)
        addADSStems(on: root)
        addADSLeaves(on: root)
        addADSBees(on: root)
        addADSDew(on: root)
        addADSGrass(on: root)
        addADSButterfly(on: root)
        addADSStone(on: root)
        addADSSoil(on: root)
        addADSCloth(on: root)
        addADSBase(on: root)
        addADSShadow(on: root)
        polishSoftBarleyRowMossCrestMaterials(on: root)
    }

    private static func addADSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htADSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarleyRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADSStems(on root: SCNNode) {
        if root.childNode(withName: "htADSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarleyRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htADSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarleyRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addADSBees(on root: SCNNode) {
        if root.childNode(withName: "htADSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarleyRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADSDew(on root: SCNNode) {
        if root.childNode(withName: "htADSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarleyRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addADSGrass(on root: SCNNode) {
        if root.childNode(withName: "htADSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarleyRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addADSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htADSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarleyRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addADSStone(on root: SCNNode) {
        if root.childNode(withName: "htADSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarleyRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addADSSoil(on root: SCNNode) {
        if root.childNode(withName: "htADSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarleyRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADSCloth(on root: SCNNode) {
        if root.childNode(withName: "htADSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarleyRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADSBase(on root: SCNNode) {
        if root.childNode(withName: "htADSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarleyRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addADSShadow(on root: SCNNode) {
        if root.childNode(withName: "htADSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htADSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBarleyRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarleyRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
