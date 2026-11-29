import SceneKit
import UIKit

/// Soft HT SoftTaro accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTaroLook3D {

    static func applyAll(on root: SCNNode) {
        addTaoBlooms(on: root)
        addTaoStems(on: root)
        addTaoLeaves(on: root)
        addTaoBees(on: root)
        addTaoDew(on: root)
        addTaoGrass(on: root)
        addTaoButterfly(on: root)
        addTaoStone(on: root)
        addTaoSoil(on: root)
        addTaoCloth(on: root)
        addTaoBase(on: root)
        addTaoShadow(on: root)
        polishSoftTaroMaterials(on: root)
    }

    private static func addTaoBlooms(on root: SCNNode) {
        if root.childNode(withName: "htTaoBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaoBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softTaroBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTaoStems(on root: SCNNode) {
        if root.childNode(withName: "htTaoStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaoStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softTaroStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTaoLeaves(on root: SCNNode) {
        if root.childNode(withName: "htTaoLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaoLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softTaroLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addTaoBees(on root: SCNNode) {
        if root.childNode(withName: "htTaoBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaoBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softTaroBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTaoDew(on root: SCNNode) {
        if root.childNode(withName: "htTaoDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaoDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softTaroDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addTaoGrass(on root: SCNNode) {
        if root.childNode(withName: "htTaoGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaoGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softTaroGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addTaoButterfly(on root: SCNNode) {
        if root.childNode(withName: "htTaoButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaoButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softTaroButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addTaoStone(on root: SCNNode) {
        if root.childNode(withName: "htTaoStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaoStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softTaroStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addTaoSoil(on root: SCNNode) {
        if root.childNode(withName: "htTaoSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaoSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTaroSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTaoCloth(on root: SCNNode) {
        if root.childNode(withName: "htTaoCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaoCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTaroCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTaoBase(on root: SCNNode) {
        if root.childNode(withName: "htTaoBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaoBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTaroBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addTaoShadow(on root: SCNNode) {
        if root.childNode(withName: "htTaoShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htTaoShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softTaroShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTaroMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
