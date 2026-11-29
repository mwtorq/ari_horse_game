import SceneKit
import UIKit

/// Soft HT SoftEmblemRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJTSBlooms(on: root)
        addJTSStems(on: root)
        addJTSLeaves(on: root)
        addJTSBees(on: root)
        addJTSDew(on: root)
        addJTSGrass(on: root)
        addJTSButterfly(on: root)
        addJTSStone(on: root)
        addJTSSoil(on: root)
        addJTSCloth(on: root)
        addJTSBase(on: root)
        addJTSShadow(on: root)
        polishSoftEmblemRedBarnMossCrestMaterials(on: root)
    }

    private static func addJTSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJTSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTSStems(on root: SCNNode) {
        if root.childNode(withName: "htJTSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJTSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJTSBees(on root: SCNNode) {
        if root.childNode(withName: "htJTSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTSDew(on root: SCNNode) {
        if root.childNode(withName: "htJTSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJTSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJTSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJTSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJTSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJTSStone(on root: SCNNode) {
        if root.childNode(withName: "htJTSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJTSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJTSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEmblemRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJTSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEmblemRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTSBase(on root: SCNNode) {
        if root.childNode(withName: "htJTSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEmblemRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJTSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJTSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJTSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softEmblemRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
