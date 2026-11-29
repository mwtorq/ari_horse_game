import SceneKit
import UIKit

/// Soft HT SoftSavoryRowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSavoryRowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addAHCBlooms(on: root)
        addAHCStems(on: root)
        addAHCLeaves(on: root)
        addAHCBees(on: root)
        addAHCDew(on: root)
        addAHCGrass(on: root)
        addAHCButterfly(on: root)
        addAHCStone(on: root)
        addAHCSoil(on: root)
        addAHCCloth(on: root)
        addAHCBase(on: root)
        addAHCShadow(on: root)
        polishSoftSavoryRowMossCrestMaterials(on: root)
    }

    private static func addAHCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htAHCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHCBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSavoryRowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHCStems(on root: SCNNode) {
        if root.childNode(withName: "htAHCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHCStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSavoryRowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htAHCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHCLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSavoryRowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addAHCBees(on root: SCNNode) {
        if root.childNode(withName: "htAHCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHCBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSavoryRowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHCDew(on root: SCNNode) {
        if root.childNode(withName: "htAHCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHCDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSavoryRowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addAHCGrass(on root: SCNNode) {
        if root.childNode(withName: "htAHCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHCGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSavoryRowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addAHCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htAHCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHCButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSavoryRowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addAHCStone(on root: SCNNode) {
        if root.childNode(withName: "htAHCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHCStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSavoryRowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addAHCSoil(on root: SCNNode) {
        if root.childNode(withName: "htAHCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHCSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSavoryRowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHCCloth(on root: SCNNode) {
        if root.childNode(withName: "htAHCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHCCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSavoryRowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHCBase(on root: SCNNode) {
        if root.childNode(withName: "htAHCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHCBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSavoryRowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addAHCShadow(on root: SCNNode) {
        if root.childNode(withName: "htAHCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htAHCShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSavoryRowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSavoryRowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
