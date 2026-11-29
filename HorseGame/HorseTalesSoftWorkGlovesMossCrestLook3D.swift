import SceneKit
import UIKit

/// Soft HT SoftWorkGlovesMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWorkGlovesMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCXSBlooms(on: root)
        addCXSStems(on: root)
        addCXSLeaves(on: root)
        addCXSBees(on: root)
        addCXSDew(on: root)
        addCXSGrass(on: root)
        addCXSButterfly(on: root)
        addCXSStone(on: root)
        addCXSSoil(on: root)
        addCXSCloth(on: root)
        addCXSBase(on: root)
        addCXSShadow(on: root)
        polishSoftWorkGlovesMossCrestMaterials(on: root)
    }

    private static func addCXSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCXSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWorkGlovesMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXSStems(on root: SCNNode) {
        if root.childNode(withName: "htCXSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWorkGlovesMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCXSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWorkGlovesMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCXSBees(on root: SCNNode) {
        if root.childNode(withName: "htCXSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWorkGlovesMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXSDew(on root: SCNNode) {
        if root.childNode(withName: "htCXSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWorkGlovesMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCXSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCXSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWorkGlovesMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCXSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCXSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWorkGlovesMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCXSStone(on root: SCNNode) {
        if root.childNode(withName: "htCXSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWorkGlovesMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCXSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCXSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWorkGlovesMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCXSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWorkGlovesMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXSBase(on root: SCNNode) {
        if root.childNode(withName: "htCXSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWorkGlovesMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCXSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCXSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCXSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softWorkGlovesMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWorkGlovesMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
