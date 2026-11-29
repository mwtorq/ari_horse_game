import SceneKit
import UIKit

/// Soft HT SoftGateHingeBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGateHingeBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFXSBlooms(on: root)
        addFXSStems(on: root)
        addFXSLeaves(on: root)
        addFXSBees(on: root)
        addFXSDew(on: root)
        addFXSGrass(on: root)
        addFXSButterfly(on: root)
        addFXSStone(on: root)
        addFXSSoil(on: root)
        addFXSCloth(on: root)
        addFXSBase(on: root)
        addFXSShadow(on: root)
        polishSoftGateHingeBarnMossCrestMaterials(on: root)
    }

    private static func addFXSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFXSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softGateHingeBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXSStems(on root: SCNNode) {
        if root.childNode(withName: "htFXSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softGateHingeBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFXSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softGateHingeBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFXSBees(on root: SCNNode) {
        if root.childNode(withName: "htFXSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softGateHingeBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXSDew(on root: SCNNode) {
        if root.childNode(withName: "htFXSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softGateHingeBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFXSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFXSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softGateHingeBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFXSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFXSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softGateHingeBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFXSStone(on root: SCNNode) {
        if root.childNode(withName: "htFXSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softGateHingeBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFXSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFXSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGateHingeBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFXSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGateHingeBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXSBase(on root: SCNNode) {
        if root.childNode(withName: "htFXSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGateHingeBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFXSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFXSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFXSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softGateHingeBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGateHingeBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
