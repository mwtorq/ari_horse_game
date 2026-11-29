import SceneKit
import UIKit

/// Soft HT SoftDiamondFileMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDiamondFileMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCUCBlooms(on: root)
        addCUCStems(on: root)
        addCUCLeaves(on: root)
        addCUCBees(on: root)
        addCUCDew(on: root)
        addCUCGrass(on: root)
        addCUCButterfly(on: root)
        addCUCStone(on: root)
        addCUCSoil(on: root)
        addCUCCloth(on: root)
        addCUCBase(on: root)
        addCUCShadow(on: root)
        polishSoftDiamondFileMossCrestMaterials(on: root)
    }

    private static func addCUCBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCUCBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUCBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDiamondFileMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUCStems(on root: SCNNode) {
        if root.childNode(withName: "htCUCStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUCStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDiamondFileMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUCLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCUCLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUCLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDiamondFileMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCUCBees(on root: SCNNode) {
        if root.childNode(withName: "htCUCBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUCBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDiamondFileMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUCDew(on root: SCNNode) {
        if root.childNode(withName: "htCUCDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUCDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDiamondFileMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCUCGrass(on root: SCNNode) {
        if root.childNode(withName: "htCUCGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUCGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDiamondFileMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCUCButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCUCButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUCButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDiamondFileMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCUCStone(on root: SCNNode) {
        if root.childNode(withName: "htCUCStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUCStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDiamondFileMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCUCSoil(on root: SCNNode) {
        if root.childNode(withName: "htCUCSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUCSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiamondFileMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUCCloth(on root: SCNNode) {
        if root.childNode(withName: "htCUCCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUCCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiamondFileMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUCBase(on root: SCNNode) {
        if root.childNode(withName: "htCUCBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUCBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiamondFileMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCUCShadow(on root: SCNNode) {
        if root.childNode(withName: "htCUCShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCUCShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDiamondFileMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDiamondFileMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
