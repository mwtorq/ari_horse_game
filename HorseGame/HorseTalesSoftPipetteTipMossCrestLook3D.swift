import SceneKit
import UIKit

/// Soft HT SoftPipetteTipMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPipetteTipMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCLLBlooms(on: root)
        addCLLStems(on: root)
        addCLLLeaves(on: root)
        addCLLBees(on: root)
        addCLLDew(on: root)
        addCLLGrass(on: root)
        addCLLButterfly(on: root)
        addCLLStone(on: root)
        addCLLSoil(on: root)
        addCLLCloth(on: root)
        addCLLBase(on: root)
        addCLLShadow(on: root)
        polishSoftPipetteTipMossCrestMaterials(on: root)
    }

    private static func addCLLBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCLLBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLLBlooms"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let b = GeometryKit3D.softPipetteTipMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLLStems(on root: SCNNode) {
        if root.childNode(withName: "htCLLStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLLStems"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<8 {
            let st = GeometryKit3D.softPipetteTipMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLLLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCLLLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLLLeaves"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let l = GeometryKit3D.softPipetteTipMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCLLBees(on root: SCNNode) {
        if root.childNode(withName: "htCLLBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLLBees"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let b = GeometryKit3D.softPipetteTipMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLLDew(on root: SCNNode) {
        if root.childNode(withName: "htCLLDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLLDew"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<4 {
            let d = GeometryKit3D.softPipetteTipMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCLLGrass(on root: SCNNode) {
        if root.childNode(withName: "htCLLGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLLGrass"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<5 {
            let g = GeometryKit3D.softPipetteTipMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCLLButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCLLButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLLButterfly"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<2 {
            let b = GeometryKit3D.softPipetteTipMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCLLStone(on root: SCNNode) {
        if root.childNode(withName: "htCLLStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLLStone"
        let p = WorldCoords3D.place(.pasture)
        for i in 0..<3 {
            let st = GeometryKit3D.softPipetteTipMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCLLSoil(on root: SCNNode) {
        if root.childNode(withName: "htCLLSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLLSoil"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPipetteTipMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLLCloth(on root: SCNNode) {
        if root.childNode(withName: "htCLLCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLLCloth"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPipetteTipMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLLBase(on root: SCNNode) {
        if root.childNode(withName: "htCLLBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLLBase"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPipetteTipMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCLLShadow(on root: SCNNode) {
        if root.childNode(withName: "htCLLShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCLLShadow"
        let p = WorldCoords3D.place(.pasture)
        let n = GeometryKit3D.softPipetteTipMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPipetteTipMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
