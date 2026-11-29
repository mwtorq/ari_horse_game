import SceneKit
import UIKit

/// Soft HT SoftGirthSpongeMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftGirthSpongeMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHVSBlooms(on: root)
        addHVSStems(on: root)
        addHVSLeaves(on: root)
        addHVSBees(on: root)
        addHVSDew(on: root)
        addHVSGrass(on: root)
        addHVSButterfly(on: root)
        addHVSStone(on: root)
        addHVSSoil(on: root)
        addHVSCloth(on: root)
        addHVSBase(on: root)
        addHVSShadow(on: root)
        polishSoftGirthSpongeMossCrestMaterials(on: root)
    }

    private static func addHVSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHVSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softGirthSpongeMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVSStems(on root: SCNNode) {
        if root.childNode(withName: "htHVSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softGirthSpongeMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHVSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softGirthSpongeMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHVSBees(on root: SCNNode) {
        if root.childNode(withName: "htHVSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softGirthSpongeMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVSDew(on root: SCNNode) {
        if root.childNode(withName: "htHVSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softGirthSpongeMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHVSGrass(on root: SCNNode) {
        if root.childNode(withName: "htHVSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softGirthSpongeMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHVSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHVSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softGirthSpongeMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHVSStone(on root: SCNNode) {
        if root.childNode(withName: "htHVSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softGirthSpongeMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHVSSoil(on root: SCNNode) {
        if root.childNode(withName: "htHVSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthSpongeMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVSCloth(on root: SCNNode) {
        if root.childNode(withName: "htHVSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthSpongeMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVSBase(on root: SCNNode) {
        if root.childNode(withName: "htHVSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthSpongeMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHVSShadow(on root: SCNNode) {
        if root.childNode(withName: "htHVSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHVSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softGirthSpongeMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftGirthSpongeMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
