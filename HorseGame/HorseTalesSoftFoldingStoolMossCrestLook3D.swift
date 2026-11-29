import SceneKit
import UIKit

/// Soft HT SoftFoldingStoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFoldingStoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDTOBlooms(on: root)
        addDTOStems(on: root)
        addDTOLeaves(on: root)
        addDTOBees(on: root)
        addDTODew(on: root)
        addDTOGrass(on: root)
        addDTOButterfly(on: root)
        addDTOStone(on: root)
        addDTOSoil(on: root)
        addDTOCloth(on: root)
        addDTOBase(on: root)
        addDTOShadow(on: root)
        polishSoftFoldingStoolMossCrestMaterials(on: root)
    }

    private static func addDTOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDTOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softFoldingStoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTOStems(on root: SCNNode) {
        if root.childNode(withName: "htDTOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softFoldingStoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDTOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softFoldingStoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDTOBees(on root: SCNNode) {
        if root.childNode(withName: "htDTOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softFoldingStoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTODew(on root: SCNNode) {
        if root.childNode(withName: "htDTODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softFoldingStoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDTOGrass(on root: SCNNode) {
        if root.childNode(withName: "htDTOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softFoldingStoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDTOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDTOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softFoldingStoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDTOStone(on root: SCNNode) {
        if root.childNode(withName: "htDTOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softFoldingStoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDTOSoil(on root: SCNNode) {
        if root.childNode(withName: "htDTOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFoldingStoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTOCloth(on root: SCNNode) {
        if root.childNode(withName: "htDTOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFoldingStoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTOBase(on root: SCNNode) {
        if root.childNode(withName: "htDTOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFoldingStoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDTOShadow(on root: SCNNode) {
        if root.childNode(withName: "htDTOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDTOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softFoldingStoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFoldingStoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
