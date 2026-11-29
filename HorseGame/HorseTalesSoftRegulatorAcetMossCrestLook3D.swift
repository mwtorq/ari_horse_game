import SceneKit
import UIKit

/// Soft HT SoftRegulatorAcetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRegulatorAcetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEXSBlooms(on: root)
        addEXSStems(on: root)
        addEXSLeaves(on: root)
        addEXSBees(on: root)
        addEXSDew(on: root)
        addEXSGrass(on: root)
        addEXSButterfly(on: root)
        addEXSStone(on: root)
        addEXSSoil(on: root)
        addEXSCloth(on: root)
        addEXSBase(on: root)
        addEXSShadow(on: root)
        polishSoftRegulatorAcetMossCrestMaterials(on: root)
    }

    private static func addEXSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEXSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softRegulatorAcetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXSStems(on root: SCNNode) {
        if root.childNode(withName: "htEXSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softRegulatorAcetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEXSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softRegulatorAcetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEXSBees(on root: SCNNode) {
        if root.childNode(withName: "htEXSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softRegulatorAcetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXSDew(on root: SCNNode) {
        if root.childNode(withName: "htEXSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softRegulatorAcetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEXSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEXSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softRegulatorAcetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEXSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEXSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softRegulatorAcetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEXSStone(on root: SCNNode) {
        if root.childNode(withName: "htEXSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softRegulatorAcetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEXSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEXSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRegulatorAcetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEXSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRegulatorAcetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXSBase(on root: SCNNode) {
        if root.childNode(withName: "htEXSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRegulatorAcetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEXSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEXSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEXSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softRegulatorAcetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRegulatorAcetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
