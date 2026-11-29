import SceneKit
import UIKit

/// Soft HT SoftChiselHotMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiselHotMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addEYSBlooms(on: root)
        addEYSStems(on: root)
        addEYSLeaves(on: root)
        addEYSBees(on: root)
        addEYSDew(on: root)
        addEYSGrass(on: root)
        addEYSButterfly(on: root)
        addEYSStone(on: root)
        addEYSSoil(on: root)
        addEYSCloth(on: root)
        addEYSBase(on: root)
        addEYSShadow(on: root)
        polishSoftChiselHotMossCrestMaterials(on: root)
    }

    private static func addEYSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htEYSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYSBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiselHotMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYSStems(on root: SCNNode) {
        if root.childNode(withName: "htEYSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYSStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiselHotMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htEYSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYSLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiselHotMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addEYSBees(on root: SCNNode) {
        if root.childNode(withName: "htEYSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYSBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiselHotMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYSDew(on root: SCNNode) {
        if root.childNode(withName: "htEYSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYSDew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiselHotMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addEYSGrass(on root: SCNNode) {
        if root.childNode(withName: "htEYSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYSGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiselHotMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addEYSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htEYSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYSButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiselHotMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addEYSStone(on root: SCNNode) {
        if root.childNode(withName: "htEYSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYSStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiselHotMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addEYSSoil(on root: SCNNode) {
        if root.childNode(withName: "htEYSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYSSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChiselHotMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYSCloth(on root: SCNNode) {
        if root.childNode(withName: "htEYSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYSCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChiselHotMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYSBase(on root: SCNNode) {
        if root.childNode(withName: "htEYSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYSBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChiselHotMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addEYSShadow(on root: SCNNode) {
        if root.childNode(withName: "htEYSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htEYSShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softChiselHotMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiselHotMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
