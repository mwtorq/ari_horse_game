import SceneKit
import UIKit

/// Soft HT SoftPadRaceGelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPadRaceGelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGMSBlooms(on: root)
        addGMSStems(on: root)
        addGMSLeaves(on: root)
        addGMSBees(on: root)
        addGMSDew(on: root)
        addGMSGrass(on: root)
        addGMSButterfly(on: root)
        addGMSStone(on: root)
        addGMSSoil(on: root)
        addGMSCloth(on: root)
        addGMSBase(on: root)
        addGMSShadow(on: root)
        polishSoftPadRaceGelMossCrestMaterials(on: root)
    }

    private static func addGMSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGMSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMSBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softPadRaceGelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMSStems(on root: SCNNode) {
        if root.childNode(withName: "htGMSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMSStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softPadRaceGelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGMSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMSLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softPadRaceGelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGMSBees(on root: SCNNode) {
        if root.childNode(withName: "htGMSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMSBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softPadRaceGelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMSDew(on root: SCNNode) {
        if root.childNode(withName: "htGMSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMSDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softPadRaceGelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGMSGrass(on root: SCNNode) {
        if root.childNode(withName: "htGMSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMSGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softPadRaceGelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGMSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGMSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMSButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softPadRaceGelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGMSStone(on root: SCNNode) {
        if root.childNode(withName: "htGMSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMSStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softPadRaceGelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGMSSoil(on root: SCNNode) {
        if root.childNode(withName: "htGMSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMSSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPadRaceGelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMSCloth(on root: SCNNode) {
        if root.childNode(withName: "htGMSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMSCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPadRaceGelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMSBase(on root: SCNNode) {
        if root.childNode(withName: "htGMSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMSBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPadRaceGelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGMSShadow(on root: SCNNode) {
        if root.childNode(withName: "htGMSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGMSShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softPadRaceGelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPadRaceGelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
