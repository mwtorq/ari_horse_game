import SceneKit
import UIKit

/// Soft HT SoftViennaReinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftViennaReinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFLSBlooms(on: root)
        addFLSStems(on: root)
        addFLSLeaves(on: root)
        addFLSBees(on: root)
        addFLSDew(on: root)
        addFLSGrass(on: root)
        addFLSButterfly(on: root)
        addFLSStone(on: root)
        addFLSSoil(on: root)
        addFLSCloth(on: root)
        addFLSBase(on: root)
        addFLSShadow(on: root)
        polishSoftViennaReinBarnMossCrestMaterials(on: root)
    }

    private static func addFLSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFLSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softViennaReinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLSStems(on root: SCNNode) {
        if root.childNode(withName: "htFLSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softViennaReinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFLSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softViennaReinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFLSBees(on root: SCNNode) {
        if root.childNode(withName: "htFLSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softViennaReinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLSDew(on root: SCNNode) {
        if root.childNode(withName: "htFLSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softViennaReinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFLSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFLSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softViennaReinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFLSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFLSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softViennaReinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFLSStone(on root: SCNNode) {
        if root.childNode(withName: "htFLSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softViennaReinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFLSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFLSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softViennaReinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFLSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softViennaReinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLSBase(on root: SCNNode) {
        if root.childNode(withName: "htFLSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softViennaReinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFLSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFLSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFLSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softViennaReinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftViennaReinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
