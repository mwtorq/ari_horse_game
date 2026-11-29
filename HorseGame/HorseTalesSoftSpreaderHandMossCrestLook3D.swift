import SceneKit
import UIKit

/// Soft HT SoftSpreaderHandMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpreaderHandMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDMSBlooms(on: root)
        addDMSStems(on: root)
        addDMSLeaves(on: root)
        addDMSBees(on: root)
        addDMSDew(on: root)
        addDMSGrass(on: root)
        addDMSButterfly(on: root)
        addDMSStone(on: root)
        addDMSSoil(on: root)
        addDMSCloth(on: root)
        addDMSBase(on: root)
        addDMSShadow(on: root)
        polishSoftSpreaderHandMossCrestMaterials(on: root)
    }

    private static func addDMSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDMSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMSBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpreaderHandMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMSStems(on root: SCNNode) {
        if root.childNode(withName: "htDMSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMSStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpreaderHandMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDMSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMSLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpreaderHandMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDMSBees(on root: SCNNode) {
        if root.childNode(withName: "htDMSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMSBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpreaderHandMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMSDew(on root: SCNNode) {
        if root.childNode(withName: "htDMSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMSDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpreaderHandMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDMSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDMSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMSGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpreaderHandMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDMSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDMSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMSButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpreaderHandMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDMSStone(on root: SCNNode) {
        if root.childNode(withName: "htDMSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMSStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpreaderHandMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDMSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDMSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMSSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpreaderHandMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDMSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMSCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpreaderHandMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMSBase(on root: SCNNode) {
        if root.childNode(withName: "htDMSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMSBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpreaderHandMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDMSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDMSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDMSShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpreaderHandMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpreaderHandMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
