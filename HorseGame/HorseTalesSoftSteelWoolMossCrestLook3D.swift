import SceneKit
import UIKit

/// Soft HT SoftSteelWoolMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSteelWoolMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCTSBlooms(on: root)
        addCTSStems(on: root)
        addCTSLeaves(on: root)
        addCTSBees(on: root)
        addCTSDew(on: root)
        addCTSGrass(on: root)
        addCTSButterfly(on: root)
        addCTSStone(on: root)
        addCTSSoil(on: root)
        addCTSCloth(on: root)
        addCTSBase(on: root)
        addCTSShadow(on: root)
        polishSoftSteelWoolMossCrestMaterials(on: root)
    }

    private static func addCTSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCTSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSteelWoolMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTSStems(on root: SCNNode) {
        if root.childNode(withName: "htCTSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSteelWoolMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCTSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSteelWoolMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCTSBees(on root: SCNNode) {
        if root.childNode(withName: "htCTSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSteelWoolMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTSDew(on root: SCNNode) {
        if root.childNode(withName: "htCTSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSteelWoolMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCTSGrass(on root: SCNNode) {
        if root.childNode(withName: "htCTSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSteelWoolMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCTSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCTSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSteelWoolMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCTSStone(on root: SCNNode) {
        if root.childNode(withName: "htCTSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSteelWoolMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCTSSoil(on root: SCNNode) {
        if root.childNode(withName: "htCTSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSteelWoolMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTSCloth(on root: SCNNode) {
        if root.childNode(withName: "htCTSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSteelWoolMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTSBase(on root: SCNNode) {
        if root.childNode(withName: "htCTSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSteelWoolMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCTSShadow(on root: SCNNode) {
        if root.childNode(withName: "htCTSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCTSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSteelWoolMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSteelWoolMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
