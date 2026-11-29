import SceneKit
import UIKit

/// Soft HT SoftObsidianMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftObsidianMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCpuBlooms(on: root)
        addCpuStems(on: root)
        addCpuLeaves(on: root)
        addCpuBees(on: root)
        addCpuDew(on: root)
        addCpuGrass(on: root)
        addCpuButterfly(on: root)
        addCpuStone(on: root)
        addCpuSoil(on: root)
        addCpuCloth(on: root)
        addCpuBase(on: root)
        addCpuShadow(on: root)
        polishSoftObsidianMossCrestMaterials(on: root)
    }

    private static func addCpuBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCpuBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpuBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softObsidianMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpuStems(on root: SCNNode) {
        if root.childNode(withName: "htCpuStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpuStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softObsidianMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpuLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCpuLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpuLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softObsidianMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCpuBees(on root: SCNNode) {
        if root.childNode(withName: "htCpuBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpuBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softObsidianMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpuDew(on root: SCNNode) {
        if root.childNode(withName: "htCpuDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpuDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softObsidianMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCpuGrass(on root: SCNNode) {
        if root.childNode(withName: "htCpuGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpuGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softObsidianMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCpuButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCpuButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpuButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softObsidianMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCpuStone(on root: SCNNode) {
        if root.childNode(withName: "htCpuStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpuStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softObsidianMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCpuSoil(on root: SCNNode) {
        if root.childNode(withName: "htCpuSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpuSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softObsidianMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpuCloth(on root: SCNNode) {
        if root.childNode(withName: "htCpuCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpuCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softObsidianMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpuBase(on root: SCNNode) {
        if root.childNode(withName: "htCpuBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpuBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softObsidianMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCpuShadow(on root: SCNNode) {
        if root.childNode(withName: "htCpuShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCpuShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softObsidianMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftObsidianMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
