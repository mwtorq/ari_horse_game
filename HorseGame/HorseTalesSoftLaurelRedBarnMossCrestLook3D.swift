import SceneKit
import UIKit

/// Soft HT SoftLaurelRedBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLaurelRedBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJDSBlooms(on: root)
        addJDSStems(on: root)
        addJDSLeaves(on: root)
        addJDSBees(on: root)
        addJDSDew(on: root)
        addJDSGrass(on: root)
        addJDSButterfly(on: root)
        addJDSStone(on: root)
        addJDSSoil(on: root)
        addJDSCloth(on: root)
        addJDSBase(on: root)
        addJDSShadow(on: root)
        polishSoftLaurelRedBarnMossCrestMaterials(on: root)
    }

    private static func addJDSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJDSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDSBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softLaurelRedBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDSStems(on root: SCNNode) {
        if root.childNode(withName: "htJDSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDSStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softLaurelRedBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJDSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDSLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softLaurelRedBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJDSBees(on root: SCNNode) {
        if root.childNode(withName: "htJDSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDSBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softLaurelRedBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDSDew(on root: SCNNode) {
        if root.childNode(withName: "htJDSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDSDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softLaurelRedBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJDSGrass(on root: SCNNode) {
        if root.childNode(withName: "htJDSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDSGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softLaurelRedBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJDSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJDSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDSButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softLaurelRedBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJDSStone(on root: SCNNode) {
        if root.childNode(withName: "htJDSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDSStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softLaurelRedBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJDSSoil(on root: SCNNode) {
        if root.childNode(withName: "htJDSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDSSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaurelRedBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDSCloth(on root: SCNNode) {
        if root.childNode(withName: "htJDSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDSCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaurelRedBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDSBase(on root: SCNNode) {
        if root.childNode(withName: "htJDSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDSBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaurelRedBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJDSShadow(on root: SCNNode) {
        if root.childNode(withName: "htJDSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJDSShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softLaurelRedBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLaurelRedBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
