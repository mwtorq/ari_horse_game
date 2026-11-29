import SceneKit
import UIKit

/// Soft HT SoftChiselSetMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChiselSetMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCEIBlooms(on: root)
        addCEIStems(on: root)
        addCEILeaves(on: root)
        addCEIBees(on: root)
        addCEIDew(on: root)
        addCEIGrass(on: root)
        addCEIButterfly(on: root)
        addCEIStone(on: root)
        addCEISoil(on: root)
        addCEICloth(on: root)
        addCEIBase(on: root)
        addCEIShadow(on: root)
        polishSoftChiselSetMossCrestMaterials(on: root)
    }

    private static func addCEIBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCEIBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEIBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChiselSetMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEIStems(on root: SCNNode) {
        if root.childNode(withName: "htCEIStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEIStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChiselSetMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEILeaves(on root: SCNNode) {
        if root.childNode(withName: "htCEILeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEILeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChiselSetMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCEIBees(on root: SCNNode) {
        if root.childNode(withName: "htCEIBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEIBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChiselSetMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEIDew(on root: SCNNode) {
        if root.childNode(withName: "htCEIDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEIDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChiselSetMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCEIGrass(on root: SCNNode) {
        if root.childNode(withName: "htCEIGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEIGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChiselSetMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCEIButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCEIButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEIButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChiselSetMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCEIStone(on root: SCNNode) {
        if root.childNode(withName: "htCEIStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEIStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChiselSetMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCEISoil(on root: SCNNode) {
        if root.childNode(withName: "htCEISoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEISoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChiselSetMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEICloth(on root: SCNNode) {
        if root.childNode(withName: "htCEICloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEICloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChiselSetMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEIBase(on root: SCNNode) {
        if root.childNode(withName: "htCEIBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEIBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChiselSetMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCEIShadow(on root: SCNNode) {
        if root.childNode(withName: "htCEIShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCEIShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChiselSetMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChiselSetMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
