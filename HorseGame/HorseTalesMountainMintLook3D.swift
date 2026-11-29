import SceneKit
import UIKit

/// Soft HT MountainMint accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesMountainMintLook3D {

    static func applyAll(on root: SCNNode) {
        addMmtBlooms(on: root)
        addMmtStems(on: root)
        addMmtLeaves(on: root)
        addMmtBees(on: root)
        addMmtDew(on: root)
        addMmtGrass(on: root)
        addMmtButterfly(on: root)
        addMmtStone(on: root)
        addMmtSoil(on: root)
        addMmtCloth(on: root)
        addMmtBase(on: root)
        addMmtShadow(on: root)
        polishMountainMintMaterials(on: root)
    }

    private static func addMmtBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMmtBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmtBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.mountainMintBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.18, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmtStems(on root: SCNNode) {
        if root.childNode(withName: "htMmtStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmtStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.mountainMintStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.09, p.z + 0.55 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmtLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMmtLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmtLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.mountainMintLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.21, p.z + 0.5)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMmtBees(on root: SCNNode) {
        if root.childNode(withName: "htMmtBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmtBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.mountainMintBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.28, p.z + 0.65)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmtDew(on root: SCNNode) {
        if root.childNode(withName: "htMmtDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmtDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.mountainMintDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.1, p.z + 0.6)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMmtGrass(on root: SCNNode) {
        if root.childNode(withName: "htMmtGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmtGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.mountainMintGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.2, p.z + 0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMmtButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMmtButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmtButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.mountainMintButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.34, p.z + 0.7)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMmtStone(on root: SCNNode) {
        if root.childNode(withName: "htMmtStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmtStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.mountainMintStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.7)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMmtSoil(on root: SCNNode) {
        if root.childNode(withName: "htMmtSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmtSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let so = GeometryKit3D.mountainMintSoil()
        so.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.6)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addMmtCloth(on root: SCNNode) {
        if root.childNode(withName: "htMmtCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmtCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let c = GeometryKit3D.mountainMintCloth()
        c.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.6)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addMmtBase(on root: SCNNode) {
        if root.childNode(withName: "htMmtBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmtBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let b = GeometryKit3D.mountainMintBase()
        b.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.6)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addMmtShadow(on root: SCNNode) {
        if root.childNode(withName: "htMmtShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMmtShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let sh = GeometryKit3D.mountainMintShadow()
        sh.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.6)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishMountainMintMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
