import SceneKit
import UIKit

/// Soft HT SoftArenaLetterCMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaLetterCMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMSBlooms(on: root)
        addFMSStems(on: root)
        addFMSLeaves(on: root)
        addFMSBees(on: root)
        addFMSDew(on: root)
        addFMSGrass(on: root)
        addFMSButterfly(on: root)
        addFMSStone(on: root)
        addFMSSoil(on: root)
        addFMSCloth(on: root)
        addFMSBase(on: root)
        addFMSShadow(on: root)
        polishSoftArenaLetterCMossCrestMaterials(on: root)
    }

    private static func addFMSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMSBlooms"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaLetterCMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMSStems(on root: SCNNode) {
        if root.childNode(withName: "htFMSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMSStems"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaLetterCMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMSLeaves"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaLetterCMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMSBees(on root: SCNNode) {
        if root.childNode(withName: "htFMSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMSBees"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaLetterCMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMSDew(on root: SCNNode) {
        if root.childNode(withName: "htFMSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMSDew"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaLetterCMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMSGrass"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaLetterCMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMSButterfly"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaLetterCMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMSStone(on root: SCNNode) {
        if root.childNode(withName: "htFMSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMSStone"
        let p = WorldCoords3D.place(.gardenPlots)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaLetterCMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMSSoil"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaLetterCMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMSCloth"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaLetterCMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMSBase(on root: SCNNode) {
        if root.childNode(withName: "htFMSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMSBase"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaLetterCMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMSShadow"
        let p = WorldCoords3D.place(.gardenPlots)
        let n = GeometryKit3D.softArenaLetterCMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaLetterCMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
